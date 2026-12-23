# Nodo che calcola la divergenza del flusso ottico dell'immagine filtrata da image_processing
#
# La divergenza del campo di flusso ottico F = (u, v) tra due frame consecutivi
# (dell'immagine filtrata da image_processing, non del video grezzo) è
#       div F = du/dx + dv/dy          [1/frame]
# con segno: rosso = espansione (div > 0), blu = compressione (div < 0).
#
# Tre metodi (parametro `method`: 'lk' | 'hs' | 'markers', oppure più metodi separati da
# virgola, oppure 'all'), con le funzioni dei moduli horn_schunck.py, lucas_kanade.py e
# draw_utils.py:
#   hs       Horn-Schunck, flusso denso: hs.compute_flow + hs.compute_divergence
#            (differenze centrate), mappa con du.draw_divergence_map.
#   lk       Lucas-Kanade, flusso sparse sui corner Shi-Tomasi (lk.detect_corners, poi
#            lk.compute_flow) calcolati su /image_processed
#            (convertita con to_gray). Il flusso è noto solo nei punti, quindi
#            du/dx + dv/dy si stima con lk.compute_divergence, un modello affine ai
#            minimi quadrati sui punti vicini:
#            u ≈ a0 + a1·dx + a2·dy,  v ≈ b0 + b1·dx + b2·dy,  div = a1 + b2.
#            Mappa con du.draw_sparse_divergence.
#   markers  Lucas-Kanade sui marker: le feature sono i marker rilevati con la trasformata
#            di Hough e inseguiti da image_processing (con LK piramidale) sull'immagine
#            elaborata. Il flusso di ogni marker è lo spostamento tra due messaggi
#            consecutivi di /markers; poi stessa lk.compute_divergence e stessa mappa del
#            metodo lk. image_processing non viene modificato: basta il topic /markers.
#
# Topic:
#   /image_processed       sensor_msgs/Image rgb8      (in)  [lk, hs] immagine filtrata
#   /markers               geometry_msgs/PolygonStamped (in) [markers] posizione dei marker
#   /divergence_map        sensor_msgs/Image bgr8      (out) [lk] divergenza locale nei punti tracciati
#   /divergence            std_msgs/Float32            (out) [lk] divergenza media (con segno) [1/frame]
#   /divergence_map_hs     sensor_msgs/Image bgr8      (out) [hs] divergenza densa
#   /divergence_hs         std_msgs/Float32            (out) [hs] divergenza media (con segno) [1/frame]
#   /divergence_map_markers sensor_msgs/Image bgr8     (out) [markers] divergenza locale sui marker
#   /divergence_markers    std_msgs/Float32            (out) [markers] divergenza media (con segno) [1/frame]
#
# Nota: la media con segno del campo denso HS è ~0 per costruzione (il flusso si annulla
# ai bordi, teorema della divergenza): per HS è la mappa a portare l'informazione.
import cv2
import numpy as np
import rclpy
from geometry_msgs.msg import PolygonStamped
from rclpy.executors import ExternalShutdownException
from rclpy.node import Node
from sensor_msgs.msg import Image
from std_msgs.msg import Float32

from tactip_processing import draw_utils as du
from tactip_processing import horn_schunck as hs
from tactip_processing import lucas_kanade as lk
from tactip_processing.utils import cv2_to_imgmsg, imgmsg_to_cv2, polygonmsg_to_numpy

METHODS = ('lk', 'hs', 'markers')


##################
# FUNZIONI
##################

def to_gray(image):
    """
    Immagine filtrata (rgb8/mono8) -> grayscale uint8 adatto al flusso ottico.

    image_processing disegna i marker come dischi con colori casuali su sfondo nero
    (dentro il sensore) e bianco (fuori dal cerchio). La conversione in grigio darebbe
    ai dischi luminosità molto diverse (quelli scuri verrebbero scartati dal rilevatore
    di corner) e il bordo nero/bianco del cerchio verrebbe scambiato per un corner.
    Si binarizza quindi: pixel colorato (né nero né bianco) -> 255, tutto il resto -> 0;
    poi si sfoca leggermente per avere gradienti lisci.
    """
    if image.ndim == 2:
        mask = image > 20
    else:
        mask = (image.max(axis=2) > 20) & (image.min(axis=2) < 240)
    binary = np.where(mask, 255, 0).astype(np.uint8)
    return cv2.GaussianBlur(binary, (5, 5), 0)


##################
# CLASS DEF
##################

class Divergence(Node):

    def __init__(self):
        super().__init__('divergence')

        # Parameters
        # 'lk' | 'hs' | 'markers', più metodi separati da virgola (es. 'lk,hs') oppure 'all'
        self.declare_parameter('method', 'lk')
        # Lucas-Kanade (default: quelli di lucas_kanade.DEFAULT_PARAMS)
        self.declare_parameter('lk.max_corners', lk.DEFAULT_PARAMS['max_corners'])
        self.declare_parameter('lk.quality_level', lk.DEFAULT_PARAMS['quality_level'])
        self.declare_parameter('lk.min_distance', lk.DEFAULT_PARAMS['min_distance'])
        self.declare_parameter('lk.block_size', lk.DEFAULT_PARAMS['block_size'])
        self.declare_parameter('lk.win_size', lk.DEFAULT_PARAMS['win_size'])
        self.declare_parameter('lk.iterations', lk.DEFAULT_PARAMS['iterations'])
        self.declare_parameter('lk.radius', 60.0)               # vicinato del fit affine [pixel]
        self.declare_parameter('lk.min_neighbors', 5)
        self.declare_parameter('lk.map_range', 0.05)            # |div| che satura il colore [1/frame]
        # Horn-Schunck (default: quelli di horn_schunck.DEFAULT_PARAMS)
        self.declare_parameter('hs.alpha', hs.DEFAULT_PARAMS['alpha'])
        self.declare_parameter('hs.iterations', hs.DEFAULT_PARAMS['iterations'])
        self.declare_parameter('hs.scale', 0.5)                 # riduzione di scala prima del solver
        self.declare_parameter('hs.map_range', 0.1)             # |div| che satura il colore [1/frame]
        # Marker (usa lk.radius, lk.min_neighbors e lk.map_range del fit affine)
        self.declare_parameter('markers.max_jump', 8.0)         # spostamento mediano oltre cui i marker sono stati ri-rilevati [pixel]
        self.declare_parameter('markers.map_shape', [360, 640])  # (altezza, larghezza) di /image_processed

        p = lambda name: self.get_parameter(name).value  # noqa: E731
        method = str(p('method')).replace(' ', '')
        self.methods = set(METHODS) if method == 'all' else set(method.split(','))
        unknown = self.methods - set(METHODS)
        if unknown:
            raise ValueError(f"Metodo/i sconosciuto/i {sorted(unknown)}: usa {METHODS}, più metodi separati da virgola o 'all'")
        self.lk_params = {
            'max_corners': p('lk.max_corners'),
            'quality_level': p('lk.quality_level'),
            'min_distance': p('lk.min_distance'),
            'block_size': p('lk.block_size'),
            'win_size': p('lk.win_size'),
            'iterations': p('lk.iterations'),
        }
        self.lk_radius = float(p('lk.radius'))
        self.lk_min_neighbors = p('lk.min_neighbors')
        self.lk_map_range = float(p('lk.map_range'))
        self.hs_alpha = float(p('hs.alpha'))
        self.hs_iterations = p('hs.iterations')
        self.hs_scale = float(p('hs.scale'))
        self.hs_map_range = float(p('hs.map_range'))
        self.markers_max_jump = float(p('markers.max_jump'))
        self.markers_map_shape = tuple(int(s) for s in p('markers.map_shape'))

        # Variables
        self.old_gray = None          # frame filtrato precedente (uint8)
        self.u_prev = None            # flusso HS del frame precedente (warm start, come in main.py)
        self.v_prev = None
        self.old_markers = None       # marker del messaggio /markers precedente (N,2)

        # Subscribers / Publishers (solo per i metodi attivi)
        if self.methods & {'lk', 'hs'}:
            self.create_subscription(Image, '/image_processed', self.image_callback, 10)
        if 'markers' in self.methods:
            self.create_subscription(PolygonStamped, '/markers', self.markers_callback, 10)
        if 'lk' in self.methods:
            self.lk_div_publisher = self.create_publisher(Float32, '/divergence', 10)
            self.lk_map_publisher = self.create_publisher(Image, '/divergence_map', 10)
        if 'hs' in self.methods:
            self.hs_div_publisher = self.create_publisher(Float32, '/divergence_hs', 10)
            self.hs_map_publisher = self.create_publisher(Image, '/divergence_map_hs', 10)
        if 'markers' in self.methods:
            self.mk_div_publisher = self.create_publisher(Float32, '/divergence_markers', 10)
            self.mk_map_publisher = self.create_publisher(Image, '/divergence_map_markers', 10)

        self.get_logger().info(f'Hi from divergence node (methods: {sorted(self.methods)})')

    ##################
    # CALLBACK
    ##################

    def image_callback(self, msg):
        gray = to_gray(imgmsg_to_cv2(msg))
        if self.old_gray is not None:
            if 'lk' in self.methods:
                self.process_lk(self.old_gray, gray, msg.header.stamp)
            if 'hs' in self.methods:
                self.process_hs(self.old_gray, gray, msg.header.stamp)
        self.old_gray = gray

    def markers_callback(self, msg):
        """ Lucas-Kanade sui marker: flusso = spostamento tra due messaggi /markers consecutivi. """
        markers = polygonmsg_to_numpy(msg).astype(np.float64)
        old, self.old_markers = self.old_markers, markers
        if old is None or len(markers) != len(old) or len(markers) < self.lk_min_neighbors:
            return

        # image_processing ri-rileva i marker ogni `reset_period` secondi e l'ordine dei
        # marker cambia: in quel caso lo "spostamento" tra i due messaggi non ha senso.
        # Una ri-rilevazione si riconosce da uno spostamento mediano molto grande.
        disp = markers - old
        if np.median(np.hypot(disp[:, 0], disp[:, 1])) > self.markers_max_jump:
            self.get_logger().info('Marker ri-rilevati da image_processing: salto questo frame',
                                   throttle_duration_sec=1.0)
            return

        # Divergenza locale du/dx + dv/dy (stesso fit affine del metodo lk)
        div = lk.compute_divergence(old, disp[:, 0], disp[:, 1],
                                    self.lk_radius, self.lk_min_neighbors)
        valid = ~np.isnan(div)
        if not valid.any():
            return
        mean_div = float(div[valid].mean())

        # Pubblicazione
        self.mk_div_publisher.publish(Float32(data=mean_div))
        div_vis = du.draw_sparse_divergence(div[valid], old[valid], self.markers_map_shape,
                                            div_range=self.lk_map_range)
        du.overlay_text(div_vis, ['Divergenza locale (LK sui marker)',
                                  'rosso=espansione  blu=compressione',
                                  f'marker: {int(valid.sum())}   media: {mean_div:+.4f} 1/frame'])
        self.mk_map_publisher.publish(cv2_to_imgmsg(div_vis, msg.header.stamp, encoding='bgr8'))

    def process_lk(self, old_gray, gray, stamp):
        """ Lucas-Kanade sparse + divergenza locale -> /divergence, /divergence_map. """
        # 1) Feature da tracciare: corner Shi-Tomasi sul frame precedente
        p0 = lk.detect_corners(old_gray, self.lk_params)
        if p0 is None or len(p0) < self.lk_min_neighbors:
            self.get_logger().warn('Troppi pochi corner da tracciare', throttle_duration_sec=1.0)
            return

        # 2) Flusso ottico sparse tra frame consecutivi
        good_new, good_old, u_list, v_list = lk.compute_flow(old_gray, gray, p0, self.lk_params)
        if len(good_new) < self.lk_min_neighbors:
            self.get_logger().warn('Tracking fallito su troppi punti', throttle_duration_sec=1.0)
            return

        # 3) Divergenza locale du/dx + dv/dy
        div = lk.compute_divergence(good_old, np.array(u_list), np.array(v_list),
                                    self.lk_radius, self.lk_min_neighbors)
        valid = ~np.isnan(div)
        if not valid.any():
            return
        mean_div = float(div[valid].mean())

        # 4) Pubblicazione
        self.lk_div_publisher.publish(Float32(data=mean_div))
        div_vis = du.draw_sparse_divergence(div[valid], good_old[valid], gray.shape,
                                            div_range=self.lk_map_range)
        du.overlay_text(div_vis, ['Divergenza locale (Lucas-Kanade)',
                                  'rosso=espansione  blu=compressione',
                                  f'punti: {int(valid.sum())}   media: {mean_div:+.4f} 1/frame'])
        self.lk_map_publisher.publish(cv2_to_imgmsg(div_vis, stamp, encoding='bgr8'))

    def process_hs(self, old_gray, gray, stamp):
        """ Horn-Schunck denso + divergenza -> /divergence_hs, /divergence_map_hs. """
        # 1) Frame in float [0,1], ridotti di scala (il costo del solver cresce con i pixel;
        #    du/dx + dv/dy non dipende dalla scala: u, v e dx scalano allo stesso modo)
        s = self.hs_scale
        f1 = cv2.resize(old_gray, None, fx=s, fy=s, interpolation=cv2.INTER_AREA) / 255.0
        f2 = cv2.resize(gray, None, fx=s, fy=s, interpolation=cv2.INTER_AREA) / 255.0
        if self.u_prev is None or self.u_prev.shape != f1.shape:
            self.u_prev = np.zeros_like(f1)
            self.v_prev = np.zeros_like(f1)

        # 2) Flusso denso (warm start dal frame precedente) e divergenza
        u, v = hs.compute_flow(f1, f2, alpha=self.hs_alpha, iterations=self.hs_iterations,
                               u_init=self.u_prev, v_init=self.v_prev)
        div = hs.compute_divergence(u, v)
        self.u_prev, self.v_prev = u, v

        # 3) Pubblicazione (mappa riportata alla risoluzione originale)
        mean_div = float(div.mean())
        self.hs_div_publisher.publish(Float32(data=mean_div))
        div_vis = du.draw_divergence_map(div, div_range=self.hs_map_range)
        div_vis = cv2.resize(div_vis, (gray.shape[1], gray.shape[0]), interpolation=cv2.INTER_LINEAR)
        du.overlay_text(div_vis, ['Divergenza (Horn-Schunck)',
                                  'rosso=espansione  blu=compressione',
                                  f'min: {div.min():.3f}   max: {div.max():.3f}'])
        self.hs_map_publisher.publish(cv2_to_imgmsg(div_vis, stamp, encoding='bgr8'))


##################
# MAIN
##################

def main(args=None):
    rclpy.init(args=args)
    node = Divergence()
    try:
        rclpy.spin(node)
    except (KeyboardInterrupt, ExternalShutdownException):
        pass
    except Exception:
        if rclpy.ok():
            raise
    finally:
        node.destroy_node()
        if rclpy.ok():
            rclpy.shutdown()


if __name__ == '__main__':
    main()
