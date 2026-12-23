# Lancia la pipeline TacTip con il VIDEO registrato:
#   1) video_manager legge il video e pubblica i frame su /camera
#   2) image_viewer mostra /camera in una finestra OpenCV
#
# Uso:
#   ros2 launch tactip_processing tactip.launch.py video_path:="data/video_prova.mp4"
#   opzioni: scale:=0.5  loop:=true  delay:=2.0  viewer:=true
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, TimerAction
from launch.conditions import IfCondition
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node


def generate_launch_description():
    video_path = LaunchConfiguration('video_path')
    scale = LaunchConfiguration('scale')
    loop = LaunchConfiguration('loop')
    delay = LaunchConfiguration('delay')
    viewer = LaunchConfiguration('viewer')

    return LaunchDescription([
        DeclareLaunchArgument('video_path', description='Percorso del video .mp4'),
        DeclareLaunchArgument('scale', default_value='0.5'),
        DeclareLaunchArgument('loop', default_value='true'),
        DeclareLaunchArgument('delay', default_value='2.0',
                              description='Secondi di attesa prima di avviare il video'),
        DeclareLaunchArgument('viewer', default_value='true',
                              description='Apre le finestre OpenCV'),

        Node(package='tactip_processing', executable='image_viewer', name='viewer_camera',
             parameters=[{'topic': '/camera'}], condition=IfCondition(viewer)),
        # "[...]" 
        # aggiungi ciascun nodo con i suoi argomenti perché venga lanciato

        # Il video parte dopo `delay` secondi, quando gli altri nodi sono pronti
        TimerAction(period=delay, actions=[
            Node(package='tactip_processing', executable='video_manager', output='screen',
                 parameters=[{'video_path': video_path, 'scale': scale, 'loop': loop}]),
        ]),
    ])
