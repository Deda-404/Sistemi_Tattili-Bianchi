"""ATINetFTSensor tested against a fake Net F/T box on localhost."""

import socket
import struct
import threading

import numpy as np
import pytest

from its import ATINetFTSensor

ADDRESS = "127.16.0.67"
RECORD = struct.Struct(">III6i")
COMMAND = struct.Struct(">HHI")


class FakeNetFT:
    """Answers the start-streaming command with a given list of records."""

    def __init__(self, records):
        self.records = records
        self.commands = []
        self.sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self.sock.bind((ADDRESS, 0))
        self.sock.settimeout(2.0)
        self.port = self.sock.getsockname()[1]
        self.thread = threading.Thread(target=self._run, daemon=True)
        self.thread.start()

    def _run(self):
        try:
            while True:
                data, client = self.sock.recvfrom(64)
                cmd = COMMAND.unpack(data)
                self.commands.append(cmd)
                if cmd[1] == ATINetFTSensor.CMD_START_HIGH_SPEED_STREAMING:
                    for rec in self.records:
                        self.sock.sendto(RECORD.pack(*rec), client)
                elif cmd[1] == ATINetFTSensor.CMD_STOP_STREAMING:
                    return
        except (socket.timeout, OSError):
            pass

    def close(self):
        self.sock.close()


def test_stream_conversion_and_sequence_handling():
    records = [
        (1, 1, 0, 1_000_000, -2_000_000, 3_500_000, 10_000, -20_000, 5_000),
        (4, 4, 0, 2_000_000, 0, -1_000_000, 0, 0, 1_000),         # 2 packets lost
        (3, 3, 0, 9_000_000, 9_000_000, 9_000_000, 0, 0, 0),     # out of order: dropped
        (5, 5, 0x80000000, 0, 0, -4_000_000, 0, 30_000, 0),       # status error latched
    ]
    box = FakeNetFT(records)
    sensor = ATINetFTSensor(address=ADDRESS, port=box.port)
    try:
        sensor.connect()
        # wait until all records have been processed
        for _ in range(50):
            if sensor.packet_count + sensor.out_of_order_count >= len(records):
                break
            sensor.wait_for_new_data(0.05)

        assert box.commands[0] == (0x1234, 2, 0)
        assert sensor.packet_count == 3
        assert sensor.lost_packets == 2
        assert sensor.out_of_order_count == 1
        assert sensor.system_status == 0x80000000

        latest = sensor._latest
        np.testing.assert_allclose(latest[:3], [0.0, 0.0, -4.0])      # N
        np.testing.assert_allclose(latest[3:], [0.0, 0.03, 0.0])      # box configured in N mm
    finally:
        sensor.disconnect()
        box.thread.join(timeout=1.0)
        box.close()
    assert box.commands[-1] == (0x1234, 0, 0)  # stop streaming sent on disconnect


def test_read_returns_bias_compensated_wrench():
    box = FakeNetFT([(i, i, 0, 1_000_000, 0, -2_000_000, 0, 0, 0) for i in range(1, 400)])
    sensor = ATINetFTSensor(address=ADDRESS, port=box.port)
    try:
        sensor.connect()
        w = sensor.read()
        np.testing.assert_allclose(w.force, [1.0, 0.0, -2.0])
    finally:
        sensor.disconnect()
        box.close()


def test_torque_unit_nm_is_converted_to_nmm():
    box = FakeNetFT([(i, i, 0, 0, 0, -1_000_000, 0, 0, 20_000) for i in range(1, 400)])
    sensor = ATINetFTSensor(address=ADDRESS, port=box.port, torque_unit="Nm")
    try:
        sensor.connect()
        np.testing.assert_allclose(sensor.read().torque, [0.0, 0.0, 20.0])  # 0.02 N m
    finally:
        sensor.disconnect()
        box.close()


def test_connect_fails_without_device():
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    sock.bind((ADDRESS, 0))  # silent "device"
    port = sock.getsockname()[1]
    sensor = ATINetFTSensor(address=ADDRESS, port=port)
    with pytest.raises(ConnectionError):
        sensor.connect(retries=2)
    sock.close()
