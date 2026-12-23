from glob import glob

from setuptools import find_packages, setup

package_name = 'tactip_processing'

setup(
    name=package_name,
    version='0.0.1',
    packages=find_packages(exclude=['test']),
    data_files=[
        ('share/ament_index/resource_index/packages', ['resource/' + package_name]),
        ('share/' + package_name, ['package.xml']),
        ('share/' + package_name + '/launch', glob('launch/*.launch.py')),
    ],
    install_requires=['setuptools'],
    zip_safe=True,
    maintainer='leo',
    maintainer_email='todo@todo.todo',
    description='Esercitazione ROS2 per il processing dei dati del TacTip',
    license='TODO',
    entry_points={
        'console_scripts': [
            'video_manager = tactip_processing.video_manager:main',
            'image_viewer = tactip_processing.image_viewer:main',
            # "[...]" 
            # registra qui i nodi che scrivi
        ],
    },
)
