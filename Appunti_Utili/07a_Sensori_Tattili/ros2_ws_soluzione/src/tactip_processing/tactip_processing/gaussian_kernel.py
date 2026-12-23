# Nodo che legge la posizione dei marker da /markers e stima la densità dei marker
# con un Gaussian Kernel. Dalla variazione di densità rispetto alla condizione a riposo
# stima regione di contatto, punto di contatto (PoC) e deformazione del polpastrello.
# Porting ROS2 di its/scripts/tactip_gaussian_kernel.py (senza messaggi custom).
#
# Densità a riposo d0: calcolata dai marker su /markers_at_rest (primo frame del video,
# pubblicati da image_processing). Se non arrivano, si usa il primo set di /markers.
#
# Topic pubblicati:
#   /density_heatmap        sensor_msgs/Image bgr8  heatmap della densità d(u,v): blu = bassa, bianco = media, rosso = alta
#   /delta_density_heatmap  sensor_msgs/Image bgr8  heatmap di d0 - d: rosso = densità diminuita (+ PoC)
#   /contact/poc          geometry_msgs/PointStamped  (x = u, y = v) in pixel, solo se c'è contatto
#   /contact/poc_body     geometry_msgs/PointStamped  PoC (x,y,z) in body frame [mm]
#   /contact/deformation  std_msgs/Float32            deformazione stimata [mm]
import time

import cv2
import numpy as np
import rclpy
from geometry_msgs.msg import PointStamped, PolygonStamped
from rclpy.executors import ExternalShutdownException
from rclpy.node import Node
from rclpy.qos import DurabilityPolicy, QoSProfile
from sensor_msgs.msg import Image
from std_msgs.msg import Float32
from std_srvs.srv import Empty

from tactip_processing.utils import cv2_to_imgmsg, polygonmsg_to_numpy

##################
# CLASS DEF
##################


class TacTipGaussianKernel(Node):
    def __init__(self):
        """ Constructor """
        super().__init__('tactip_gaussian_kernel')

        # Parameters
        # fx, fy:               intrinsic camera param focal length
        # cx, cy:               intrinsic camera param optical center
        # dist_coeff:           intrinsic camera param distortion parameter array
        # depth:                fingertip's plane distance from camera [mm]
        # mm2pxl:               conversion millimeter to pixel in fingertip's plane
        #
        # gaussian_kernel.h:    Gaussian Kernel std. dev [px] (Ori: 15, Fingertip: 30)
        #
        # shape:                dimensione dell'immagine su cui sono espressi i marker (width, height)
        #                       deve coincidere con /image_processed
        # resolution:           Resolution of pixels for Density estimation
        #                       i.e. d(u,v) = density[u//resolution,v//resolution]
        # threshold:            Marker Density threshold for contact detection
        # fit.type:             Type of curve used in deformation estimation
        # fit.a, fit.b:         Fitting curve parameters
        # verbose:              Print routine elapsed time
        self.declare_parameter('tactip.camera.fx', 1.0)
        self.declare_parameter('tactip.camera.fy', 1.0)
        self.declare_parameter('tactip.camera.cx', 320.0)
        self.declare_parameter('tactip.camera.cy', 180.0)
        self.declare_parameter('tactip.camera.dist_coeff', [0.0, 0.0, 0.0, 0.0, 0.0])
        self.declare_parameter('tactip.camera.depth', 22.0)
        self.declare_parameter('tactip.mm2pxl', 15.0)
        self.declare_parameter('markers_density.rate', 50.0)
        self.declare_parameter('markers_density.gaussian_kernel.h', 15)
        self.declare_parameter('markers_density.gaussian_kernel.verbose', False)
        self.declare_parameter('markers_density.shape.width', 640)
        self.declare_parameter('markers_density.shape.height', 360)
        self.declare_parameter('markers_density.resolution', 1)
        self.declare_parameter('markers_density.threshold', 0.1)   # ITS originale: 0.33
        self.declare_parameter('markers_density.heatmap.max', 0.3)   # |delta| che satura il colore
        self.declare_parameter('markers_density.heatmap.density_min', 0.3)   # densità -> blu pieno
        self.declare_parameter('markers_density.heatmap.density_max', 0.7)   # densità -> rosso pieno
        self.declare_parameter('markers_density.fit.type', 'quadratic')
        self.declare_parameter('markers_density.fit.a', -0.2112)
        self.declare_parameter('markers_density.fit.b', 4.1014)

        p = lambda name: self.get_parameter(name).value  # noqa: E731
        self.fx = p('tactip.camera.fx')
        self.fy = p('tactip.camera.fy')
        self.cx = p('tactip.camera.cx')
        self.cy = p('tactip.camera.cy')
        self.dist_coeff = p('tactip.camera.dist_coeff')
        self.depth = p('tactip.camera.depth')
        self.mm2pxl = p('tactip.mm2pxl')
        rate = p('markers_density.rate')
        self.h = p('markers_density.gaussian_kernel.h')
        self.verbose = p('markers_density.gaussian_kernel.verbose')
        self.rshape = (p('markers_density.shape.width'), p('markers_density.shape.height'))
        self.resolution = p('markers_density.resolution')
        self.threshold = p('markers_density.threshold')
        self.heatmap_max = p('markers_density.heatmap.max')
        self.heatmap_density_range = (p('markers_density.heatmap.density_min'),
                                      p('markers_density.heatmap.density_max'))
        self.fit_type = p('markers_density.fit.type')
        self.fit_params = [p('markers_density.fit.a'), p('markers_density.fit.b')]

        # Variables
        self.markers_stamp = None     # Current Markers Positions timestamp
        self.markers = None           # Markers Positions numpy Array
        self.density = None           # Estimated Marker Density, i.e. d(u,v)
        self.density_at_rest = None   # Estimated Marker Density with no contact, i.e. d0(u,v)
        self.rest_from_video = False  # True if d0 comes from /markers_at_rest
        self.PoC = None               # Estimated Point of Contact in camera frame, i.e. PoC = (u,v)
        self.deformation = None       # Estimated tip deformation [mm]
        self.times = []               # Elapsed time array (None to avoid log)

        # Services
        self.calibrate = self.create_service(Empty, 'calibrate_at_rest', self.handle_calibrate)
        # Subscriber to TacTip markers
        self.tactip_subscriber = self.create_subscription(
            PolygonStamped, '/markers', self.markers_callback, 10)
        # Subscriber to markers at rest (latched: arriva anche se pubblicato prima dell'avvio)
        latched = QoSProfile(depth=1, durability=DurabilityPolicy.TRANSIENT_LOCAL)
        self.rest_subscriber = self.create_subscription(
            PolygonStamped, '/markers_at_rest', self.markers_at_rest_callback, latched)
        # Publishers
        self.density_heatmap_publisher = self.create_publisher(Image, '/density_heatmap', 10)
        self.delta_heatmap_publisher = self.create_publisher(Image, '/delta_density_heatmap', 10)
        self.PoC_publisher = self.create_publisher(PointStamped, '/contact/poc', 10)
        self.PoC_body_publisher = self.create_publisher(PointStamped, '/contact/poc_body', 10)
        self.deformation_publisher = self.create_publisher(Float32, '/contact/deformation', 10)

        # Timer (al posto del thread di ROS1)
        self.loop_timer = self.create_timer(1.0 / rate, self.thread_loop)

        self.get_logger().info('Hi from TacTip Gaussian Density Estimator')

    def destroy_node(self):
        if self.times:
            # print e non logger: a questo punto il contesto ROS può essere già chiuso
            print(f'Gaussian Elapsed time: {np.mean(self.times):.2f} (± {np.std(self.times):.2f}) ms')
        super().destroy_node()

    ##################
    # CALLBACKs
    ##################

    def handle_calibrate(self, request, response):
        """
        handle_calibrate:
            Store density at rest condition (current density).
        """
        self.get_logger().info('Calibrating density at rest...')
        if self.density is None:
            self.get_logger().warn('No density available yet, calibration skipped')
            return response
        self.density_at_rest = self.density.copy()
        self.get_logger().info('New density at rest setted')
        return response

    def markers_callback(self, markers_msg):
        """
        markers_callback:
            Store markers position.
        """
        self.markers = polygonmsg_to_numpy(markers_msg)
        self.markers_stamp = markers_msg.header.stamp

    def markers_at_rest_callback(self, markers_msg):
        """
        markers_at_rest_callback:
            Compute density at rest from markers detected on the first video frame.
        """
        markers = polygonmsg_to_numpy(markers_msg)
        if markers.shape[0] == 0:
            self.get_logger().warn('Empty markers at rest received, ignored')
            return
        self.density_at_rest = self.gaussianKernelDensityEstimation(
            markers, h=self.h, shape=self.rshape, resolution=self.resolution)
        self.rest_from_video = True
        self.get_logger().info(f'Density at rest computed from {markers.shape[0]} markers (first video frame)')

    ##################
    # UTILs
    ##################

    def gaussianKernelDensityEstimation(self, markers, h=15, shape=(640, 360), resolution=1, verbose=False):
        """
        gaussianKernelDensityEstimation:
            Estimate density all over image's pixels.
            It uses a Gaussian Kernel convolution approximation to speed up the execution.
            return a numpy array where density[u,v] = density of pixel (u*resolution,v*resolution)
        """
        t_start = time.perf_counter()
        w, hgt = shape
        # Create Markers position as image (marker fuori immagine vengono scartati)
        u = np.round(markers[:, 0]).astype(int)
        v = np.round(markers[:, 1]).astype(int)
        inside = (u >= 0) & (u < w) & (v >= 0) & (v < hgt)
        TacTip_area = np.zeros((hgt, w), dtype=np.float32)
        np.add.at(TacTip_area, (v[inside], u[inside]), 1.0 / markers.shape[0])

        # Create Gaussian Kernel for convolution
        k = cv2.getGaussianKernel(6 * h + 1, h)
        kernel = k @ k.T
        kernel /= kernel.sum()

        # Evaluate Convolution
        density_img = cv2.filter2D(src=TacTip_area, ddepth=cv2.CV_32F, kernel=kernel)

        # Normalize on a scale factor (M*mm2pixel^2)
        scale_factor = markers.shape[0] * self.mm2pxl * self.mm2pxl
        density = scale_factor * density_img.T    # density[u, v]

        if verbose:
            self.get_logger().info(
                f'Density estimation elapsed time: {(time.perf_counter() - t_start) * 1e3:.2f} ms')

        return density[0:w:resolution, 0:hgt:resolution]

    def contactRegion(self, density, density_at_rest, threshold=0.33):
        """
        contactRegion:
            Estimate contact regions.
            return a numpy array where  contact_region_mask[u,v] = True if in a contact region
        """
        # Density variation
        DeltaZm = density_at_rest - density
        # Set true where density is decreased more than a threshold
        return DeltaZm > threshold

    def pointOfContact(self, density, density_at_rest, resolution=1):
        """
        pointOfContact:
            Estimate Centroid of Contact (pixel with maximum density decrease).
            return a tuple (u,v) of the Point of Contact in camera frame {C}
        """
        DeltaZm = density_at_rest - density
        u, v = np.unravel_index(np.argmax(DeltaZm), DeltaZm.shape)
        return (int(u) * resolution, int(v) * resolution)

    def density_integration(self, density, density_at_rest, R, resolution=1):
        """
        density_integration:
            Evaluate density variation by integration over region of contact.
            return integral as float
        """
        DeltaZm = density_at_rest - density
        return np.nansum(DeltaZm[R]) / (self.mm2pxl * self.mm2pxl) * resolution

    def density2deformation(self, integral, params, type='quadratic'):
        """
        density2deformation:
            Estimate tip deformation by density integral value. The desired fit type can be parsed
            as parameter type.
                linear:         y = a + b*x
                quadratic:      y = a*x + b*x^2 (Default)
                power:          y = a*x^b
                logarithmic:    y = a*ln(b*x)
            return deformation as float
        """
        if type == 'linear':
            return params[0] + params[1] * integral
        elif type == 'power':
            return params[0] * np.power(integral, params[1])
        elif type == 'logarithmic':
            return params[0] * np.log(integral * params[1])
        return params[0] * integral + params[1] * integral * integral

    def camera2body(self, PoC_C, deformation):
        """
        camera2body:
            Converts Centroid of Contact position (u,v) in Camera frame {C} into 3D
            coordinates (x,y,z) in Sensor Body frame {B}.
            return a tuple (x,y,z) of the Point of Contact in body frame
        """
        u, v = PoC_C
        z = self.depth - deformation
        x = (u - self.cx) / self.fx * z
        y = (v - self.cy) / self.fy * z
        PoC_B = (-y, x, z - self.depth + 20)    # <----- per z differenza piani -18 circa
        #                                         x,z invertiti perche immagine specchiata?
        #                                         o perchè tactip messo ruotato
        return PoC_B

    def divergingHeatmap(self, values, vmax=0.3):
        """
        divergingHeatmap:
            Diverging colormap (blue - white - red), fixed scale [-vmax, vmax].
                red:    values > 0
                blue:   values < 0
                white:  0
            return a BGR uint8 image
        """
        d = np.clip(values / vmax, -1.0, 1.0)
        pos = np.clip(d, 0, 1)    # positive -> red
        neg = np.clip(-d, 0, 1)   # negative -> blue
        b = 255 * (1 - pos)
        g = 255 * (1 - pos - neg)
        r = 255 * (1 - neg)
        # contiguo in memoria, altrimenti OpenCV non ci può disegnare sopra
        return np.ascontiguousarray(np.dstack([b, g, r]), dtype=np.uint8)

    def publishPoint(self, publisher, xyz, stamp):
        msg = PointStamped()
        msg.header.stamp = stamp
        msg.header.frame_id = 'camera'
        msg.point.x, msg.point.y, msg.point.z = (float(c) for c in xyz)
        publisher.publish(msg)

    ##################
    # LOOP FUNCTION
    ##################

    def thread_loop(self):
        if self.markers is None:
            return
        t_start = time.perf_counter()

        # 1) Markers
        markers = self.markers
        stamp = self.markers_stamp
        self.markers = None
        if markers.shape[0] == 0:
            return

        # 2) Density Estimation
        self.density = self.gaussianKernelDensityEstimation(
            markers, h=self.h, shape=self.rshape, resolution=self.resolution, verbose=self.verbose)
        if self.density_at_rest is None:
            self.density_at_rest = self.density.copy()

        # 3) Contact regions
        R_mask = self.contactRegion(self.density, self.density_at_rest, self.threshold)

        # 4) Point of Contact
        if np.any(R_mask):
            # estimate deformation
            integral = self.density_integration(self.density, self.density_at_rest, R_mask, self.resolution)
            self.deformation = self.density2deformation(integral, self.fit_params, self.fit_type)

            # estimate PoC
            self.PoC = self.pointOfContact(self.density, self.density_at_rest, self.resolution)
            PoC_B = self.camera2body(self.PoC, self.deformation)

            self.get_logger().info(
                f'Contact detected at Pixels (u, v, def) = ({self.PoC[0]}, {self.PoC[1]}, '
                f'{self.deformation:.2f}) -> (x, y, z) = '
                f'({PoC_B[0]:.2f}, {PoC_B[1]:.2f}, {PoC_B[2]:.2f})',
                throttle_duration_sec=0.5)

            self.publishPoint(self.PoC_publisher, (self.PoC[0], self.PoC[1], 0.0), stamp)
        else:
            self.PoC = None
            self.deformation = 0.0
            PoC_B = (0.0, 0.0, self.depth)

        # broadcast initial guess (PoC in body frame + deformation)
        self.publishPoint(self.PoC_body_publisher, PoC_B, stamp)
        self.deformation_publisher.publish(Float32(data=float(self.deformation)))

        # 5) Broadcast heatmaps (righe = v, colonne = u)
        # density: [density_min, density_max] -> blu - bianco - rosso (bianco a metà scala)
        dmin, dmax = self.heatmap_density_range
        mid, half = (dmin + dmax) / 2, (dmax - dmin) / 2
        density_heatmap = self.divergingHeatmap(self.density.T - mid, half)
        self.density_heatmap_publisher.publish(cv2_to_imgmsg(density_heatmap, stamp, encoding='bgr8'))
        # variation d0 - d: rosso = densità diminuita (contatto), blu = aumentata
        delta_heatmap = self.divergingHeatmap((self.density_at_rest - self.density).T, self.heatmap_max)
        if self.PoC is not None:
            cv2.drawMarker(delta_heatmap, self.PoC, (0, 0, 0), cv2.MARKER_CROSS, 20, 2)
        self.delta_heatmap_publisher.publish(cv2_to_imgmsg(delta_heatmap, stamp, encoding='bgr8'))

        if self.times is not None:
            self.times.append((time.perf_counter() - t_start) * 1e3)


##################
# MAIN
##################

def main(args=None):
    rclpy.init(args=args)
    node = TacTipGaussianKernel()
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
