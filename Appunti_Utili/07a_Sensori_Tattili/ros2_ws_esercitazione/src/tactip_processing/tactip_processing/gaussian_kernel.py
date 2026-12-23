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

        # Parameters:
        #    camera.mm2pxl:               conversion millimeter to pixel in fingertip's plane (Default 15.0)
        #    markers_density:
        #       rate:    Node frequency default (50 Hz)
        #       gaussian_kernel.h:    Gaussian Kernel std. dev [px] (Default ??)
        #       gaussian_kernel.verbose:    Gaussian Kernel std. dev [px] (Default False)
        #
        #       shape:       dimensione dell'immagine su cui sono espressi i marker (width, height), deve coincidere con /image_processed
        #           width  (Default 640)
        #           height (Default 360)
        #       resolution:           Resolution of pixels for Density estimation (Default 1)
        #                               i.e. d(u,v) = density[u//resolution,v//resolution]
        #       threshold:            Marker Density threshold for contact detection (Default ??)
        #       heatmap:    Plot prameters
        #           max (Default 0.3)           |delta| che satura il colore
        #           density_min (Default 0.3)   densità -> blu pieno
        #           density_max (Default 0.7)   densità -> rosso pieno
        "[...]"

        p = lambda name: self.get_parameter(name).value  # noqa: E731
        rate = p('markers_density.rate')
        self.mm2pxl = p('tactip.mm2pxl')
        self.h = p('markers_density.gaussian_kernel.h')
        self.verbose = p('markers_density.gaussian_kernel.verbose')
        self.rshape = (p('markers_density.shape.width'), p('markers_density.shape.height'))
        self.resolution = p('markers_density.resolution')
        self.threshold = p('markers_density.threshold')
        self.heatmap_max = p('markers_density.heatmap.max')
        self.heatmap_density_range = (p('markers_density.heatmap.density_min'),
                                      p('markers_density.heatmap.density_max'))

        # Variables
        self.markers_stamp = None     # Current Markers Positions timestamp
        self.markers = None           # Markers Positions numpy Array
        self.density = None           # Estimated Marker Density, i.e. d(u,v)
        self.density_at_rest = None   # Estimated Marker Density with no contact, i.e. d0(u,v)
        self.PoC = None               # Estimated Point of Contact in camera frame, i.e. PoC = (u,v)


        self.rest_from_video = False  # True if d0 comes from /markers_at_rest
        self.times = []               # Elapsed time array (None to avoid log)

        # Subscriber to TacTip markers
        self.tactip_subscriber = self.create_subscription(
            PolygonStamped, '/markers', self.markers_callback, 10)
        # Subscriber to markers at rest (latched: arriva anche se pubblicato prima dell'avvio)
        latched = QoSProfile(depth=1, durability=DurabilityPolicy.TRANSIENT_LOCAL)
        self.rest_subscriber = self.create_subscription(
            PolygonStamped, '/markers_at_rest', self.markers_at_rest_callback, latched)
        # Publishers
        self.density_heatmap_publisher  = "[...]" # '/density_heatmap' (Image)
        self.delta_heatmap_publisher    = "[...]" # '/delta_density_heatmap' (Image)
        self.PoC_publisher              = "[...]" # '/contact/poc' (PointStamped)

        # Timer
        self.loop_timer = self.create_timer("[....]")

        self.get_logger().info('Hi from TacTip Gaussian Density Estimator')

    def destroy_node(self):
        super().destroy_node()

    ##################
    # CALLBACKs
    ##################

    def markers_callback(self, markers_msg):
        """
        markers_callback:
            Store markers position.

        # utils. polygonmsg_to_numpy: msg -> numpy
        """
        "[...]" = polygonmsg_to_numpy("[...]")
        self.markers_stamp = markers_msg.header.stamp


    def markers_at_rest_callback(self, markers_msg):
        """
        markers_at_rest_callback:
            Compute density at rest from markers detected on the first video frame.
        """
        "[...]"
        if markers.shape[0] == 0:
            self.get_logger().warn('Empty markers at rest received, ignored')
            return
        "[...]"
        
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
        k = cv2.getGaussianKernel("[...]")
        kernel = "[...]"

        # Evaluate Convolution
        "[...]" = cv2.filter2D( "[...]", ddepth=cv2.CV_32F)

        # Normalize on a scale factor (M*mm2pixel^2)
        "[...]"

        if verbose:
            self.get_logger().info(
                f'Density estimation elapsed time: {(time.perf_counter() - t_start) * 1e3:.2f} ms')

        return "[...]"

    def contactRegion(self, density, density_at_rest, threshold=0.33):
        """
        contactRegion:
            Estimate contact regions.
            return a numpy array where  contact_region_mask[u,v] = True if in a contact region
        """
        # Density variation
        "[...]"
        # Set true where density is decreased more than a threshold
        return "[...]"

    def pointOfContact(self, density, density_at_rest, resolution=1):
        """
        pointOfContact:
            Estimate Centroid of Contact (pixel with maximum density decrease).
            return a tuple (u,v) of the Point of Contact in camera frame {C}
        """
        DeltaZm = "[...]"
        "[...]" = np.unravel_index(np.argmax(DeltaZm), DeltaZm.shape)
        return "[...]"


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
        msg = "[...]"
        msg.header.stamp = "[...]"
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

        # 1) ParseMarkers
        markers = "[...]"
        stamp = "[...]"
        self.markers = None
        if markers.shape[0] == 0:
            return

        # 2) Density Estimation
        self.density = self.gaussianKernelDensityEstimation("[...]")
        if self.density_at_rest is None:
            self.density_at_rest = self.density.copy()

        # 3) Contact regions
        R_mask = "[...]"

        # 4) Point of Contact
        if np.any("[...]"):
            # estimate PoC
            "[...]"

            self.get_logger().info(
                f'Contact detected at Pixels (u, v, def) = ({self.PoC[0]}, {self.PoC[1]}, ',
                throttle_duration_sec=0.5)

            self.publishPoint(self.PoC_publisher, (self.PoC[0], self.PoC[1], 0.0), stamp)

        else:
            self.PoC = None

        # 5) Broadcast heatmaps (righe = v, colonne = u)
        # density: [density_min, density_max] -> blu - bianco - rosso (bianco a metà scala)
        dmin, dmax = self.heatmap_density_range
        mid, half = (dmin + dmax) / 2, (dmax - dmin) / 2
        density_heatmap = self.divergingHeatmap("[...]" - mid, half)
        self.density_heatmap_publisher.publish(cv2_to_imgmsg(density_heatmap, stamp, encoding='bgr8'))
        # variation d0 - d: rosso = densità diminuita (contatto), blu = aumentata
        delta_heatmap = self.divergingHeatmap("[...]", self.heatmap_max)
        if self.PoC is not None:
            cv2.drawMarker(delta_heatmap, "[...]", (0, 0, 0), cv2.MARKER_CROSS, 20, 2)
        "[...]" = cv2_to_imgmsg("[...]", encoding='bgr8')
        self.delta_heatmap_publisher.publish("[...]")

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
