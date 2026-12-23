# Funzioni di utilità condivise tra i nodi
import numpy as np
from sensor_msgs.msg import Image

# encoding -> (dtype, canali)
ENCODINGS = {
    'mono8': (np.uint8, 1),
    'bgr8': (np.uint8, 3),
    'rgb8': (np.uint8, 3),
    '32FC1': (np.float32, 1),
}


def cv2_to_imgmsg(frame, stamp, encoding='bgr8', frame_id='camera'):
    """Converte un'immagine OpenCV/numpy in sensor_msgs/Image (senza cv_bridge)."""
    dtype, channels = ENCODINGS[encoding]
    frame = np.ascontiguousarray(frame, dtype=dtype)
    msg = Image()
    msg.header.stamp = stamp
    msg.header.frame_id = frame_id
    msg.height, msg.width = frame.shape[:2]
    msg.encoding = encoding
    msg.is_bigendian = 0
    msg.step = frame.shape[1] * channels * frame.itemsize
    # frombytes è ~50x più veloce di msg.data = bytes (che valida byte per byte)
    msg.data.frombytes(frame.tobytes())
    return msg


def imgmsg_to_cv2(msg):
    """Converte sensor_msgs/Image (mono8, bgr8, rgb8, 32FC1) in array numpy (senza cv_bridge)."""
    dtype, channels = ENCODINGS[msg.encoding]
    img = np.frombuffer(msg.data, dtype=np.uint8).reshape(msg.height, msg.step)
    img = img[:, :msg.width * channels * np.dtype(dtype).itemsize].copy().view(dtype)
    return img.reshape(msg.height, msg.width, channels).squeeze()


def polygonmsg_to_numpy(msg):
    """geometry_msgs/PolygonStamped -> array (N,2) con [:,0] = u, [:,1] = v."""
    return np.array([[p.x, p.y] for p in msg.polygon.points], dtype=np.float32).reshape(-1, 2)
