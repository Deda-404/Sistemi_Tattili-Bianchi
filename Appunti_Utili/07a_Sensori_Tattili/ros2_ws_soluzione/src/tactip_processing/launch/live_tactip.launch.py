# Lancia la pipeline TacTip con il SENSORE REALE (camera USB) al posto del video:
#   1) cam2image (image_tools) legge la camera e pubblica i frame su /camera
#   2) image_processing individua i marker -> gaussian_kernel stima la densità a riposo
#      dal primo frame ricevuto (oppure dopo `ros2 service call /calibrate_at_rest ...`)
#   3) divergence (Lucas-Kanade e Horn-Schunck) legge /image_processed e pubblica le mappe
#      di divergenza del flusso ottico (hs:=false per il solo Lucas-Kanade)
#
# Uso:
#   ros2 launch tactip_processing live_tactip.launch.py device_id:=2
#   opzioni: width:=640  height:=480  frequency:=30.0  delay:=2.0  viewer:=true  hs:=true
#            rest_video_path:="/percorso/video.mp4"  (marker a riposo da un video, opzionale)
#
# device_id è l'indice della camera USB in Windows (0 = webcam integrata, poi 1, 2, ...).
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, TimerAction
from launch.conditions import IfCondition
from launch.substitutions import LaunchConfiguration, PythonExpression
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue


def generate_launch_description():
    device_id = LaunchConfiguration('device_id')
    width = LaunchConfiguration('width')
    height = LaunchConfiguration('height')
    frequency = LaunchConfiguration('frequency')
    rest_video_path = LaunchConfiguration('rest_video_path')
    delay = LaunchConfiguration('delay')
    viewer = LaunchConfiguration('viewer')
    hs = LaunchConfiguration('hs')

    return LaunchDescription([
        DeclareLaunchArgument('device_id', default_value='2',
                              description='Indice della camera USB (Windows: 0, 1, 2, ...)'),
        DeclareLaunchArgument('width', default_value='640'),
        DeclareLaunchArgument('height', default_value='480'),
        DeclareLaunchArgument('frequency', default_value='30.0', description='Frame al secondo'),
        DeclareLaunchArgument('rest_video_path', default_value='',
                              description='Video da cui ricavare i marker a riposo (vuoto = nessuno)'),
        DeclareLaunchArgument('delay', default_value='2.0',
                              description='Secondi di attesa prima di avviare la camera'),
        DeclareLaunchArgument('viewer', default_value='true',
                              description='Apre le finestre OpenCV (camera, heatmap e divergenza)'),
        DeclareLaunchArgument('hs', default_value='true',
                              description='Calcola anche la divergenza con Horn-Schunck (confronto)'),

        Node(package='tactip_processing', executable='image_processing', output='screen',
             parameters=[{'rest_video_path': rest_video_path}]),
        Node(package='tactip_processing', executable='gaussian_kernel', output='screen'),

        # Divergenza del flusso ottico, tre metodi (un nodo per metodo):
        #   lk       Lucas-Kanade su corner Shi-Tomasi, sull'immagine filtrata (/image_processed)
        #   hs       Horn-Schunck (denso): è più lento (~70 ms/frame), processo separato per non frenare gli altri
        #   markers  Lucas-Kanade sui marker rilevati con Hough (/markers, da image_processing)
        Node(package='tactip_processing', executable='divergence', output='screen',
             parameters=[{'method': 'lk'}]),
        Node(package='tactip_processing', executable='divergence', name='divergence_hs',
             output='screen', parameters=[{'method': 'hs'}], condition=IfCondition(hs)),
        Node(package='tactip_processing', executable='divergence', name='divergence_markers',
             output='screen', parameters=[{'method': 'markers'}]),

        Node(package='tactip_processing', executable='image_viewer', name='viewer_camera',
             parameters=[{'topic': '/camera'}], condition=IfCondition(viewer)),
        Node(package='tactip_processing', executable='image_viewer', name='viewer_divergence_lk',
             parameters=[{'topic': '/divergence_map'}], condition=IfCondition(viewer)),
        Node(package='tactip_processing', executable='image_viewer', name='viewer_divergence_markers',
             parameters=[{'topic': '/divergence_map_markers'}], condition=IfCondition(viewer)),
        Node(package='tactip_processing', executable='image_viewer', name='viewer_divergence_hs',
             parameters=[{'topic': '/divergence_map_hs'}],
             condition=IfCondition(PythonExpression(["'", viewer, "' == 'true' and '", hs, "' == 'true'"]))),
        Node(package='tactip_processing', executable='image_viewer', name='viewer_density_heatmap',
             parameters=[{'topic': '/density_heatmap'}], condition=IfCondition(viewer)),
        Node(package='tactip_processing', executable='image_viewer', name='viewer_delta_density_heatmap',
             parameters=[{'topic': '/delta_density_heatmap'}], condition=IfCondition(viewer)),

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
