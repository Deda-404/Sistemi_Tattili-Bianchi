# Lancia tutta la pipeline TacTip con avvio sincronizzato:
#   1) image_processing rileva i marker sul primo frame del video (a riposo) e li pubblica
#      su /markers_at_rest -> gaussian_kernel li usa per la densità a riposo
#   2) dopo `delay` secondi parte video_manager e inizia lo stream su /camera
#   3) divergence (Lucas-Kanade e Horn-Schunck) legge /image_processed e pubblica le mappe
#      di divergenza del flusso ottico (hs:=false per il solo Lucas-Kanade)
#
# Uso:
#   ros2 launch tactip_processing tactip.launch.py video_path:="/percorso/video.mp4"
#   opzioni: scale:=0.5  loop:=true  delay:=2.0  viewer:=true  hs:=true
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, TimerAction
from launch.conditions import IfCondition
from launch.substitutions import LaunchConfiguration, PythonExpression
from launch_ros.actions import Node


def generate_launch_description():
    video_path = LaunchConfiguration('video_path')
    scale = LaunchConfiguration('scale')
    loop = LaunchConfiguration('loop')
    delay = LaunchConfiguration('delay')
    viewer = LaunchConfiguration('viewer')
    hs = LaunchConfiguration('hs')

    return LaunchDescription([
        DeclareLaunchArgument('video_path', description='Percorso del video .mp4'),
        DeclareLaunchArgument('scale', default_value='0.5'),
        DeclareLaunchArgument('loop', default_value='true'),
        DeclareLaunchArgument('delay', default_value='2.0',
                              description='Secondi di attesa prima di avviare il video'),
        DeclareLaunchArgument('viewer', default_value='true',
                              description='Apre le finestre OpenCV (heatmap di densità e divergenza)'),
        DeclareLaunchArgument('hs', default_value='true',
                              description='Calcola anche la divergenza con Horn-Schunck (confronto)'),

        Node(package='tactip_processing', executable='image_processing', output='screen',
             parameters=[{'rest_video_path': video_path}]),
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
        Node(package='tactip_processing', executable='image_viewer', name='camera',
             parameters=[{'topic': '/camera'}], condition=IfCondition(viewer)),

        TimerAction(period=delay, actions=[
            Node(package='tactip_processing', executable='video_manager', output='screen',
                 parameters=[{'video_path': video_path, 'scale': scale, 'loop': loop}]),
        ]),
    ])
