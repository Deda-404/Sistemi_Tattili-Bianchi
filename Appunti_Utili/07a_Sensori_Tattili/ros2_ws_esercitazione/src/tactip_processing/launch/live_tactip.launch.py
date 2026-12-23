# Lancia la pipeline TacTip con il SENSORE REALE (camera USB) al posto del video:
#   1) cam2image (image_tools) legge la camera e pubblica i frame su /camera
#   2) image_viewer mostra /camera in una finestra OpenCV
#
# Uso:
#   ros2 launch tactip_processing live_tactip.launch.py device_id:=2
#   opzioni: width:=640  height:=480  frequency:=30.0  delay:=2.0  viewer:=true
#
# device_id è l'indice della camera USB in Windows (0 = webcam integrata, poi 1, 2, ...).
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, TimerAction
from launch.conditions import IfCondition
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue


def generate_launch_description():
    device_id = LaunchConfiguration('device_id')
    width = ""[...]""
    height = ""[...]""
    frequency = ""[...]""
    delay = ""[...]""
    viewer = ""[...]""

    return LaunchDescription([
        DeclareLaunchArgument(""[...]"", default_value='2',
                              description='Indice della camera USB (Windows: 0, 1, 2, ...)'),
        DeclareLaunchArgument('width', default_value='640'),
        DeclareLaunchArgument('height', default_value='480'),
        DeclareLaunchArgument(""[...]"", default_value='30.0', description='Frame al secondo'),
        DeclareLaunchArgument(""[...]"", default_value='2.0',
                              description='Secondi di attesa prima di avviare la camera'),
        DeclareLaunchArgument('viewer', default_value='true',
                              description='Apre le finestre OpenCV'),

        Node(""[...]""),

        # Camera: parte dopo `delay` secondi, quando gli altri nodi sono pronti
        TimerAction(period=delay, actions=[
            Node(package='image_tools', executable='cam2image', output='screen',
                 parameters=[{
                     'device_id': ParameterValue(device_id, value_type=int),
                     'width': ParameterValue(width, value_type=int),
                     'height': ParameterValue(height, value_type=int),
                     'frequency': ParameterValue(frequency, value_type=float),
                 }],
                 remappings=[('/image', '/camera')]),
        ]),
    ])
