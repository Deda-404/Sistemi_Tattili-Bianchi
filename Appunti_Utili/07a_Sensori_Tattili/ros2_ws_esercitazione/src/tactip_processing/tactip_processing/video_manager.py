# Nodo che legge i frame da un video .mp4 e li pubblica sul topic /camera
import cv2
import rclpy
from rclpy.executors import ExternalShutdownException
from rclpy.node import Node
from sensor_msgs.msg import Image

from tactip_processing.utils import cv2_to_imgmsg


class VideoManager(Node):
    def __init__(self):
        super().__init__('video_manager')

        # Parametri
        self.declare_parameter('video_path', '')
        self.declare_parameter('topic', '/camera')
        self.declare_parameter('fps', 0.0)      # 0 = usa gli fps del video
        self.declare_parameter('loop', True)    # ricomincia a fine video
        self.declare_parameter('scale', 1.0)    # ridimensiona i frame (es. 0.5)

        video_path = self.get_parameter('video_path').value
        topic = self.get_parameter('topic').value
        self.loop = self.get_parameter('loop').value
        self.scale = self.get_parameter('scale').value

        self.cap = cv2.VideoCapture(video_path)
        if not self.cap.isOpened():
            raise RuntimeError(f'Impossibile aprire il video: "{video_path}"')

        fps = self.get_parameter('fps').value
        if fps <= 0.0:
            fps = self.cap.get(cv2.CAP_PROP_FPS) or 30.0

        self.pub = self.create_publisher(Image, topic, 10)
        self.timer = self.create_timer(1.0 / fps, self.timer_callback)
        self.frame_count = 0

        self.get_logger().info(
            f'Video "{video_path}" aperto, pubblico su {topic} a {fps:.1f} fps')

    def timer_callback(self):
        ok, frame = self.cap.read()
        if not ok:
            if self.loop:
                self.cap.set(cv2.CAP_PROP_POS_FRAMES, 0)
                ok, frame = self.cap.read()
            if not ok:
                self.get_logger().info('Fine del video')
                self.timer.cancel()
                return

        if self.scale != 1.0:
            frame = cv2.resize(frame, None, fx=self.scale, fy=self.scale)

        msg = cv2_to_imgmsg(frame, self.get_clock().now().to_msg())
        self.pub.publish(msg)
        self.frame_count += 1

    def destroy_node(self):
        self.cap.release()
        super().destroy_node()


def main(args=None):
    rclpy.init(args=args)
    node = VideoManager()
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
