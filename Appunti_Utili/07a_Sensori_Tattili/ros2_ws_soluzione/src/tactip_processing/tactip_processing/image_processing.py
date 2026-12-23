# Nodo che legge da /camera ed applica una serie di step per processare l'immagine.
# Il risultato è pubblicato sul topic /image_processed. La posizione
# degli N marker è pubblicata sul topic /markers (geometry_msgs/PolygonStamped:
# points[i].x = u, points[i].y = v del marker i-esimo, z = 0).
# Se rest_video_path è impostato, i marker del primo frame del video (a riposo) sono
# pubblicati una volta su /markers_at_rest (stesso tipo, QoS transient_local).
# Porting ROS2 di its/scripts/tactip_markers_tracker.py
import time

import cv2
import numpy as np
import rclpy
from geometry_msgs.msg import Point32, PolygonStamped
from rclpy.executors import ExternalShutdownException
from rclpy.node import Node
from rclpy.qos import DurabilityPolicy, QoSProfile
from sensor_msgs.msg import Image
from std_srvs.srv import Empty

from tactip_processing.utils import cv2_to_imgmsg, imgmsg_to_cv2

##################
# CLASS DEF
##################


class TacTipMarkersTracker(Node):
    def __init__(self):
        """ Constructor """
        super().__init__('tactip_markers_tracker')

        # Parameters
        # tactip.markers:            numero atteso di marker (TacTip: 127, DigiTac: 110). 0 = usa il primo rilevamento
        # image_processing.shape:    risoluzione a cui viene ridimensionata l'immagine
        #                            (height = 0 -> calcolata dalla width mantenendo le proporzioni)
        # image_processing.method:   'deep' (LAB + gamma + Otsu) oppure 'simple' (blur + grayscale)
        # image_processing.mask:     maschera circolare, in frazioni dell'immagine (indipendente dalla risoluzione):
        #                            center = [u/width, v/height], radius = r/height
        # circle_recog:              parametri Hough Gradient in px (min_radius, max_radius, param1, param2, min_distance)
        # rate:                      frequenza del loop di elaborazione [Hz]
        # reset_period:              ogni quanti secondi ri-rilevare i marker da zero (0 = mai)
        # rest_video_path:           video da cui prendere il primo frame (a riposo); i marker rilevati
        #                            sono pubblicati una volta su /markers_at_rest ('' = disabilitato)
        self.declare_parameter('tactip.markers', 0)
        self.declare_parameter('image_processing.shape.width', 640)
        self.declare_parameter('image_processing.shape.height', 0)
        self.declare_parameter('image_processing.method', 'deep')
        self.declare_parameter('image_processing.mask.center', [0.484, 0.5])
        self.declare_parameter('image_processing.mask.radius', 0.39)
        self.declare_parameter('image_processing.blur_kernel_size', 5)
        self.declare_parameter('image_processing.circle_recog.min_radius', 1)
        self.declare_parameter('image_processing.circle_recog.max_radius', 5)
        self.declare_parameter('image_processing.circle_recog.param1', 250)
        self.declare_parameter('image_processing.circle_recog.param2', 4)
        self.declare_parameter('image_processing.circle_recog.min_distance', 12)
        self.declare_parameter('rate', 24.0)
        self.declare_parameter('reset_period', 10.0)
        self.declare_parameter('rest_video_path', '')

        p = lambda name: self.get_parameter(name).value  # noqa: E731
        self.M = p('tactip.markers') or None
        self.rshape = (p('image_processing.shape.width'), p('image_processing.shape.height'))
        self.method = p('image_processing.method')
        self.mask_center = tuple(float(v) for v in p('image_processing.mask.center'))
        self.mask_radius = float(p('image_processing.mask.radius'))
        self.blur_kernel_size = p('image_processing.blur_kernel_size')
        self.markers_detection_params = (
            p('image_processing.circle_recog.min_radius'),
            p('image_processing.circle_recog.max_radius'),
            p('image_processing.circle_recog.param1'),
            p('image_processing.circle_recog.param2'),
            p('image_processing.circle_recog.min_distance'))
        rate = p('rate')
        reset_period = p('reset_period')

        # Variables
        self.markers = None                          # Markers Positions as numpy array (N,2)
        self.colors = 255 * np.random.rand(200, 3)   # Markers centroid visualize color
        self.image = None                            # Current Raw TacTip Image (RGB)
        self.old_image = None                        # Last processed TacTip Image (used in Optic Flow)
        self.image_stamp = None                      # Current Raw TacTip Image timestamp
        self.last_stamp = None                       # Timestamp of last processed image
        self.times = []                              # Elapsed time array (None to avoid log)
        self.reset_marker = False

        # Subscriber to TacTip image data
        self.tactip_subscriber = self.create_subscription(
            Image, '/camera', self.tactip_callback, 10)
        # Publisher to Markers tracker
        self.data_publisher = self.create_publisher(PolygonStamped, '/markers', 10)
        self.processed_image_publisher = self.create_publisher(Image, '/image_processed', 10)
        # Markers at rest: pubblicati una volta, "latched" (chi si iscrive dopo li riceve comunque)
        latched = QoSProfile(depth=1, durability=DurabilityPolicy.TRANSIENT_LOCAL)
        self.rest_publisher = self.create_publisher(PolygonStamped, '/markers_at_rest', latched)

        # Services
        self.calibrate = self.create_service(
            Empty, 'markers_tracker/reset_markers', self.handle_calibrate)

        # Timers (al posto dei thread di ROS1)
        self.period = 1.0 / rate
        self.loop_timer = self.create_timer(self.period, self.thread_loop)
        if reset_period > 0:
            self.reset_timer = self.create_timer(reset_period, self.thread_reset_loop)

        self.get_logger().info('Hi from TacTip markers tracker')

        rest_video_path = p('rest_video_path')
        if rest_video_path:
            self.publishMarkersAtRest(rest_video_path)

    def destroy_node(self):
        if self.times:
            # print e non logger: a questo punto il contesto ROS può essere già chiuso
            print(f'Tracking Elapsed time: {np.mean(self.times):.2f} (± {np.std(self.times):.2f}) ms')
        super().destroy_node()

    ##################
    # CALLBACKs
    ##################

    def handle_calibrate(self, request, response):
        """
        handle_calibrate:
            Reset markers centroid position array to start a new detection.
        """
        self.markers = None
        self.get_logger().info('Markers reset requested')
        return response

    def tactip_callback(self, image_msg):
        """
        tactip_callback:
            Store raw TacTip image (as RGB).
        """
        img = imgmsg_to_cv2(image_msg)
        if image_msg.encoding == 'bgr8':
            img = cv2.cvtColor(img, cv2.COLOR_BGR2RGB)
        elif image_msg.encoding == 'mono8':
            img = cv2.cvtColor(img, cv2.COLOR_GRAY2RGB)
        self.image = img
        self.image_stamp = image_msg.header.stamp

    ##################
    # UTILs
    ##################

    def resize(self, src):
        """ Resize to self.rshape; if height is 0 keep the aspect ratio of src. """
        w, h = self.rshape
        if h <= 0:
            h = round(w * src.shape[0] / src.shape[1])
        return cv2.resize(src, (w, h))

    def circleMask(self, shape):
        """ Returns a mask: 255 inside the TacTip circle, 0 outside. """
        h, w = shape[:2]
        center = (round(self.mask_center[0] * w), round(self.mask_center[1] * h))
        mask = np.zeros((h, w), dtype=np.uint8)
        return cv2.circle(mask, center, round(self.mask_radius * h), 255, -1)

    def imageProcessing(self, src):
        """
        imageProcessing:
            Elaborates raw image to enhance vision algorithms (resize, blur, grayscale, mask).
            It works on DigiTac.
            return elaborated image
        """
        processed_frame = self.resize(src)
        processed_frame = cv2.medianBlur(processed_frame, self.blur_kernel_size)
        processed_frame = cv2.cvtColor(processed_frame, cv2.COLOR_RGB2GRAY)
        processed_frame = cv2.bitwise_and(processed_frame, self.circleMask(processed_frame.shape))
        return processed_frame

    def deepImageProcessing(self, src):
        """
        deepImageProcessing:
            Elaborates raw image to enhance vision algorithms by converting into LAB scale, sharpening,
            applying the otsu thresholding and masking out outer zone. It works on TacTip.
            return elaborated image
        """
        processed_frame = self.resize(src)

        # convert into LAB scale
        processed_frame = cv2.cvtColor(processed_frame, cv2.COLOR_RGB2LAB)

        # sharpening (gamma correction)
        gamma = 0.4
        lookUpTable = np.clip(((np.arange(256) / 255.0) ** gamma) * 255.0, 0, 255).astype(np.uint8)
        processed_frame = cv2.LUT(processed_frame, lookUpTable)
        processed_frame = cv2.medianBlur(processed_frame, self.blur_kernel_size)
        processed_frame = cv2.cvtColor(processed_frame, cv2.COLOR_LAB2RGB)

        # apply otsu thresholding
        _, thresh_otsu = cv2.threshold(cv2.cvtColor(processed_frame, cv2.COLOR_RGB2GRAY),
                                       60,   # thresh value (ignorato con OTSU)
                                       255,  # Max value
                                       cv2.THRESH_BINARY + cv2.THRESH_OTSU)

        # apply circular mask (fuori dal cerchio -> bianco)
        pp_img = cv2.bitwise_or(thresh_otsu, cv2.bitwise_not(self.circleMask(thresh_otsu.shape)))

        return pp_img

    def markerDetection(self, src, params):
        """
        markerDetection:
            Detects TacTip Markers' centroids in a frame (Hough circles).
            returns a numpy array where markers[i,0] = u-coordinate of i-th marker
                                        markers[i,1] = v-coordinate of i-th marker
        """
        min_radius, max_radius, param1, param2, min_distance = params
        circles = cv2.HoughCircles(src, cv2.HOUGH_GRADIENT, 1, min_distance,
                                   param1=param1, param2=param2,
                                   minRadius=min_radius, maxRadius=max_radius)
        if circles is None:
            return np.empty((0, 2), dtype=np.float32)
        return circles[0, :, 0:2].astype(np.float32)

    def markerDetectionManual(self, src, params):
        """
        markerDetectionManual:
            Detects TacTip Markers' centroids routine with manual mode. It first uses automatic methods.
            Then it opens a window to select/remove points.
                > left click:    Add centroid point
                > right click:   Remove nearest centroid
                > q:             Quit manual selection window
            NB: blocca il nodo finché la finestra è aperta (come in ROS1).
        """
        markers = self.markerDetection(src, params)

        def manual_select_points_callback(event, x, y, flags, param):
            nonlocal markers
            if event == cv2.EVENT_LBUTTONDOWN:
                markers = np.vstack((markers, np.array([x, y], dtype=np.float32)))
                print('Adding markers')
            if event == cv2.EVENT_RBUTTONDOWN and markers.shape[0] > 0:
                distances = np.sum((markers - np.array([x, y])) ** 2, axis=1)
                idx = distances.argmin()
                markers = np.delete(markers, idx, axis=0)
                print('Removing marker at index ' + str(idx))

        cv2.imshow('Select Markers', src)
        cv2.setMouseCallback('Select Markers', manual_select_points_callback)
        cv2.waitKey(1)

        text = "left click: add marker \nright click: remove marker \n'q': exit"
        font_scale = 0.75
        font = cv2.FONT_ITALIC
        text_size, _ = cv2.getTextSize(text, font, font_scale, 1)
        line_height = text_size[1] + 5

        while True:
            markers_img_rgb = cv2.cvtColor(src, cv2.COLOR_GRAY2RGB)
            for i, line in enumerate(text.split('\n')):
                cv2.putText(markers_img_rgb, line, (20, 20 + i * line_height),
                            font, font_scale, (255, 0, 0), 1, cv2.LINE_AA)
            for i in range(markers.shape[0]):
                cv2.circle(markers_img_rgb, (int(markers[i, 0]), int(markers[i, 1])), 5,
                           self.color(i), -1)
            cv2.imshow('Select Markers', markers_img_rgb)
            if cv2.waitKey(10) & 0xFF == ord('q'):
                cv2.destroyWindow('Select Markers')
                break
        return markers

    def markersTracking(self, old_gray_frame, gray_frame, old_markers):
        """
        markersTracking:
            Track TacTip Markers' centroids by using Sparse Optic Flow (Lucas-Kanade) on last markers
            known position between two consecutive frames.
            returns a numpy array where markers[i,0] = u-coordinate of i-th marker
                                        markers[i,1] = v-coordinate of i-th marker
        """
        if old_markers.shape[0] == 0:
            return old_markers

        criteria = (cv2.TERM_CRITERIA_EPS | cv2.TERM_CRITERIA_COUNT,  # Termination method
                    10,                                              # max count
                    0.03)                                            # epsilon

        parameter_lucas_kanade = dict(winSize=(15, 15),
                                      maxLevel=2,
                                      criteria=criteria)

        new_points, status, errors = cv2.calcOpticalFlowPyrLK(old_gray_frame, gray_frame,
                                                              old_markers.astype(np.float32), None,
                                                              **parameter_lucas_kanade)

        return new_points.reshape(-1, 2)

    def color(self, i):
        return tuple(float(c) for c in self.colors[i % len(self.colors)])

    def publishProcessedImage(self, processed_image, stamp):
        msg = cv2_to_imgmsg(processed_image, stamp, encoding='rgb8')
        self.processed_image_publisher.publish(msg)

    def markersToMsg(self, markers, stamp):
        """ numpy (N,2) -> geometry_msgs/PolygonStamped (x = u, y = v) """
        msg = PolygonStamped()
        msg.header.stamp = stamp
        msg.header.frame_id = 'camera'
        msg.polygon.points = [Point32(x=float(u), y=float(v), z=0.0) for u, v in markers]
        return msg

    def processImage(self, src):
        """ Apply the selected image processing method. """
        if self.method == 'simple':
            return self.imageProcessing(src)
        return self.deepImageProcessing(src)

    def publishMarkersAtRest(self, video_path):
        """
        publishMarkersAtRest:
            Detect markers on the first frame of a video (sensor at rest) and publish them
            once on /markers_at_rest (latched).
        """
        cap = cv2.VideoCapture(video_path)
        ok, frame = cap.read()
        cap.release()
        if not ok:
            self.get_logger().error(f'Cannot read first frame of "{video_path}"')
            return
        processed_image = self.processImage(cv2.cvtColor(frame, cv2.COLOR_BGR2RGB))
        markers = self.markerDetection(processed_image, self.markers_detection_params)
        self.rest_publisher.publish(self.markersToMsg(markers, self.get_clock().now().to_msg()))
        self.get_logger().info(f'Markers at rest: {markers.shape[0]} detected on first frame of video')

    ##################
    # LOOP FUNCTION
    ##################

    def thread_loop(self):
        # elabora solo se è arrivata una nuova immagine
        if self.image is None or self.image_stamp == self.last_stamp:
            return
        t_start = time.perf_counter()

        # 1) read raw images
        raw_image = self.image
        raw_image_stamp = self.image_stamp
        self.last_stamp = raw_image_stamp

        # 2) Processing images
        processed_image = self.processImage(raw_image)

        # 3) Markers detection / tracking
        if self.reset_marker or self.markers is None:
            # self.markers = self.markerDetectionManual(processed_image, self.markers_detection_params)
            self.markers = self.markerDetection(processed_image, self.markers_detection_params)
            self.old_image = processed_image.copy()
            self.reset_marker = False
            return
        else:
            self.markers = self.markersTracking(self.old_image, processed_image, self.markers)

        M = self.markers.shape[0]
        if self.M is None:
            self.M = M

        processed_image_rgb = cv2.cvtColor(processed_image, cv2.COLOR_GRAY2RGB)
        if M == 0:
            self.get_logger().warn('No Markers Detected', throttle_duration_sec=1.0)
            self.publishProcessedImage(processed_image_rgb, raw_image_stamp)
            return
        if M != self.M:
            self.get_logger().warn(f'Detected {M}/{self.M} markers', throttle_duration_sec=1.0)

        self.old_image = processed_image.copy()

        # 4) Broadcast detected markers centroid and processed image
        for i in range(M):
            u, v = self.markers[i]
            cv2.circle(processed_image_rgb, (int(u), int(v)), 5, self.color(i), -1)

        self.data_publisher.publish(self.markersToMsg(self.markers, raw_image_stamp))
        self.publishProcessedImage(processed_image_rgb, raw_image_stamp)

        elapsed = (time.perf_counter() - t_start) * 1e3
        if elapsed > self.period * 1e3:
            self.get_logger().warn(
                f'Image processing is slower than node rate, elapsed time: {elapsed:.2f} ms',
                throttle_duration_sec=1.0)
        if self.times is not None:
            self.times.append(elapsed)

    def thread_reset_loop(self):
        self.reset_marker = True
        self.get_logger().info('Resetting markers position')


##################
# MAIN
##################

def main(args=None):
    rclpy.init(args=args)
    node = TacTipMarkersTracker()
    try:
        rclpy.spin(node)
    except (KeyboardInterrupt, ExternalShutdownException):
        pass
    except Exception:
        # errori durante lo shutdown (es. publish con contesto già chiuso)
        if rclpy.ok():
            raise
    finally:
        node.destroy_node()
        if rclpy.ok():
            rclpy.shutdown()


if __name__ == '__main__':
    main()

