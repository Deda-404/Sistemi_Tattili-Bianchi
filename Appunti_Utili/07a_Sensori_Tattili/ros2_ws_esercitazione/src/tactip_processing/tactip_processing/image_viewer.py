# Visualizzatore minimale di un topic immagine, basato su OpenCV.
# Uso: ros2 run tactip_processing image_viewer --ros-args -p topic:=/density_heatmap
import cv2
import rclpy
from rclpy.executors import ExternalShutdownException
from rclpy.node import Node
from sensor_msgs.msg import Image
from tactip_processing.utils import imgmsg_to_cv2


class ImageViewer(Node):
    def __init__(self):
        super().__init__('image_viewer')
        self.declare_parameter('topic', '/camera')
        self.topic = self.get_parameter('topic').value
        self.frame = None
        self.create_subscription(Image, self.topic, self.on_image, 10)
        self.create_timer(0.03, self.show)   # ~30 Hz, imshow deve stare nel thread principale

    def on_image(self, msg):
        try:
            frame = imgmsg_to_cv2(msg)
        except KeyError:
            self.get_logger().warn(f'Encoding non supportato: {msg.encoding}', once=True)
            return
        self.frame = frame

    def show(self):
        if self.frame is not None:
            cv2.imshow(self.topic, self.frame)
        if cv2.waitKey(1) == 27:   # ESC chiude
            raise KeyboardInterrupt


def main(args=None):
    rclpy.init(args=args)
    node = ImageViewer()
    try:
        rclpy.spin(node)
    except (KeyboardInterrupt, ExternalShutdownException):
        pass
    finally:
        cv2.destroyAllWindows()
        node.destroy_node()
        if rclpy.ok():
            rclpy.shutdown()


if __name__ == '__main__':
    main()
