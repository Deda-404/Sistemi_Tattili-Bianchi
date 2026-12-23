"""Force/torque sensor interfaces.

`ForceTorqueSensor` defines the interface used by the rest of the package.
`ATINetFTSensor` reads an ATI Net F/T box over UDP (RDT protocol).
`SimulatedForceTorqueSensor` generates synthetic contacts for testing.
"""

from __future__ import annotations

import socket
import struct
import threading
import time
import warnings
from abc import ABC, abstractmethod

import numpy as np

from .surface import Surface, SurfaceType
from .types import ContactResult, Wrench


class ForceTorqueSensor(ABC):
    """Abstract 6-axis force/torque sensor."""

    def __init__(self, name: str = "ft_sensor") -> None:
        self.name = name
        self._bias = np.zeros(6)
        self._connected = False

    @property
    def is_connected(self) -> bool:
        return self._connected

    @abstractmethod
    def connect(self) -> None:
        """Open the communication channel with the device."""

    @abstractmethod
    def disconnect(self) -> None:
        """Close the communication channel."""

    @abstractmethod
    def read_raw(self) -> np.ndarray:
        """Return one raw sample [fx, fy, fz, tx, ty, tz] in N and N mm."""

    def read(self) -> Wrench:
        """Return a bias-compensated wrench."""
        if not self._connected:
            raise RuntimeError(f"Sensor '{self.name}' is not connected.")
        sample = np.asarray(self.read_raw(), dtype=float) - self._bias
        return Wrench(force=sample[:3], torque=sample[3:], timestamp=time.time())

    def zero(self, n_samples: int = 100) -> None:
        """Estimate the offset averaging `n_samples` readings with no contact."""
        self._bias = np.mean([self.read_raw() for _ in range(n_samples)], axis=0)

    def __enter__(self) -> "ForceTorqueSensor":
        self.connect()
        return self

    def __exit__(self, *exc) -> None:
        self.disconnect()


class ATINetFTSensor(ForceTorqueSensor):
    """ATI Net F/T sensor over UDP (RDT protocol).

    Python port of the ROS `netft_rdt_driver` (NetFTRDTDriver):
      - commands: 8 bytes big-endian  [uint16 header=0x1234, uint16 cmd, uint32 n_samples]
      - records: 36 bytes big-endian  [uint32 rdt_seq, uint32 ft_seq, uint32 status,
                                       int32 Fx, Fy, Fz, Tx, Ty, Tz]   (counts)
      - a background thread receives the stream and keeps only the newest sample;
        out-of-order packets are discarded, lost packets are counted and a
        non-zero status word is latched.

    Counts are converted with `counts_per_force` / `counts_per_torque` (read them
    from the Net F/T web page; the ROS driver hard-codes 1e6). The resulting units
    are the ones configured on the box: set `torque_unit` accordingly ("Nmm" or
    "Nm"); the torque is always returned in N mm.
    """

    RDT_PORT = 49152
    COMMAND_HEADER = 0x1234
    CMD_STOP_STREAMING = 0x0000
    CMD_START_HIGH_SPEED_STREAMING = 0x0002
    CMD_SET_SOFTWARE_BIAS = 0x0042
    INFINITE_SAMPLES = 0
    RECORD_FORMAT = struct.Struct(">III6i")  # 36 bytes
    COMMAND_FORMAT = struct.Struct(">HHI")   # 8 bytes

    def __init__(self, address: str = "192.168.1.1", port: int = RDT_PORT,
                 counts_per_force: float = 1e6, counts_per_torque: float = 1e6,
                 torque_unit: str = "Nmm", alpha: float = 0.0, timeout: float = 0.1, name: str = "ati_netft") -> None:
        """
        Args:
            address: IP address of the Net F/T box.
            port: RDT UDP port (49152 on the device).
            counts_per_force: counts per N.
            counts_per_torque: counts per torque unit of the box.
            torque_unit: torque unit configured on the box, "Nmm" or "Nm".
            alpha: exponential smoothing factor in [0, 1) applied to the stream
                   (0 = no smoothing; y = (1 - alpha) * x + alpha * y_prev).
            timeout: max wait for a new sample in read_raw() [s].
        """
        super().__init__(name)
        self.address = address
        self.port = port
        self.force_scale = 1.0 / counts_per_force             # N / count
        unit_to_nmm = {"Nmm": 1.0, "Nm": 1e3}
        if torque_unit not in unit_to_nmm:
            raise ValueError(f"torque_unit must be one of {list(unit_to_nmm)}, got {torque_unit!r}")
        self.torque_scale = unit_to_nmm[torque_unit] / counts_per_torque  # N mm / count
        self.alpha = alpha
        self.timeout = timeout

        self._socket: socket.socket | None = None
        self._thread: threading.Thread | None = None
        self._stop = threading.Event()
        self._new_data = threading.Condition()
        self._latest = np.zeros(6)
        self._last_rdt_sequence: int | None = None
        self._last_read_count = 0

        # diagnostics
        self.packet_count = 0
        self.lost_packets = 0
        self.out_of_order_count = 0
        self.system_status = 0
        self.recv_error: str | None = None

    # -------------------------------------------------------------- #
    def connect(self, retries: int = 10) -> None:
        """Open the UDP socket, start the receive thread and the streaming."""
        self._socket = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self._socket.connect((self.address, self.port))
        self._socket.settimeout(0.2)  # lets the thread check the stop flag

        self._stop.clear()
        self._thread = threading.Thread(target=self._recv_loop, name=f"{self.name}-recv", daemon=True)
        self._thread.start()

        # the start command is a UDP packet and may be lost: retry
        try:
            for _ in range(retries):
                self._send_command(self.CMD_START_HIGH_SPEED_STREAMING, self.INFINITE_SAMPLES)
                if self.wait_for_new_data(0.1):
                    break
        except OSError as exc:  # e.g. ICMP port unreachable
            self.disconnect()
            raise ConnectionError(f"Net F/T at {self.address}:{self.port} unreachable: {exc}") from exc
        if self.packet_count == 0:
            self.disconnect()
            raise ConnectionError(f"No data received from Net F/T at {self.address}:{self.port}")
        self._connected = True

    def disconnect(self) -> None:
        if self._socket is not None:
            try:
                self._send_command(self.CMD_STOP_STREAMING, 0)
            except OSError:
                pass
        self._stop.set()
        if self._thread is not None:
            self._thread.join(timeout=1.0)
            self._thread = None
        if self._socket is not None:
            self._socket.close()
            self._socket = None
        self._connected = False

    def read_raw(self) -> np.ndarray:
        """Newest sample [fx fy fz tx ty tz] in N, N mm, never returning the same one twice.

        If no sample arrived since the previous call, waits up to `timeout`.
        """
        if self.recv_error is not None:
            raise RuntimeError(f"Net F/T receive thread stopped: {self.recv_error}")
        with self._new_data:
            if not self._new_data.wait_for(lambda: self.packet_count != self._last_read_count, self.timeout):
                raise TimeoutError(f"No new data from Net F/T in {self.timeout} s")
            self._last_read_count = self.packet_count
            return self._latest.copy()

    def wait_for_new_data(self, timeout: float) -> bool:
        """True if a new packet arrived within `timeout` seconds."""
        with self._new_data:
            count = self.packet_count
            self._new_data.wait_for(lambda: self.packet_count != count, timeout)
            return self.packet_count != count

    def device_bias(self) -> None:
        """Ask the Net F/T box to zero its readings (hardware alternative to zero())."""
        self._send_command(self.CMD_SET_SOFTWARE_BIAS, 0)

    def diagnostics(self) -> dict:
        return {
            "address": self.address,
            "system_status": f"0x{self.system_status:08x}",
            "good_packets": self.packet_count,
            "lost_packets": self.lost_packets,
            "out_of_order_packets": self.out_of_order_count,
            "receive_thread_running": self._thread is not None and self._thread.is_alive(),
            "receive_error": self.recv_error,
        }

    # -------------------------------------------------------------- #
    def _send_command(self, command: int, sample_count: int) -> None:
        self._socket.send(self.COMMAND_FORMAT.pack(self.COMMAND_HEADER, command, sample_count))

    def _recv_loop(self) -> None:
        size = self.RECORD_FORMAT.size
        try:
            while not self._stop.is_set():
                try:
                    packet = self._socket.recv(size + 1)
                except socket.timeout:
                    continue
                if len(packet) != size:
                    warnings.warn(f"Net F/T: received {len(packet)} bytes, expected {size}")
                    continue
                self._handle_record(*self.RECORD_FORMAT.unpack(packet))
        except OSError as exc:
            if not self._stop.is_set():
                self.recv_error = str(exc)

    def _handle_record(self, rdt_seq: int, ft_seq: int, status: int, *counts: int) -> None:
        with self._new_data:
            if status != 0:
                self.system_status = status  # latch the error code
            if self._last_rdt_sequence is not None:
                seq_diff = (rdt_seq - self._last_rdt_sequence) & 0xFFFFFFFF
                if seq_diff == 0 or seq_diff >= 0x80000000:  # duplicate or older packet
                    self.out_of_order_count += 1
                    return
                self.lost_packets += seq_diff - 1
            self._last_rdt_sequence = rdt_seq

            sample = np.array(counts, dtype=float)
            sample[:3] *= self.force_scale
            sample[3:] *= self.torque_scale
            if self.alpha > 0 and self.packet_count > 0:
                sample = (1 - self.alpha) * sample + self.alpha * self._latest
            self._latest = sample
            self.packet_count += 1
            self._new_data.notify_all()


class SimulatedForceTorqueSensor(ForceTorqueSensor):
    """Generates wrenches from random soft-finger contacts on a given surface.

    Units: force in N, torque in N mm, lengths in mm.
    The ground truth of the last generated contact is in `last_contact`.
    """

    def __init__(self, surface: Surface, normal_force_range=(1.0, 10.0),
                 friction_coefficient: float = 0.5, max_torsion: float = 2.0,
                 noise_std: float = 0.0, sample_extent: float = 30.0,
                 seed: int | None = None, name: str = "sim_ft_sensor") -> None:
        super().__init__(name)
        self.surface = surface
        self.normal_force_range = normal_force_range
        self.mu = friction_coefficient
        self.max_torsion = max_torsion
        self.noise_std = noise_std
        self.sample_extent = sample_extent
        self.rng = np.random.default_rng(seed)
        self.last_contact: ContactResult | None = None

    def connect(self) -> None:
        self._connected = True

    def disconnect(self) -> None:
        self._connected = False

    def sample_point(self) -> np.ndarray:
        """Random point on the surface (cylinder/plane limited to +-sample_extent)."""
        s, h = self.surface, self.sample_extent
        if s.surface_type in (SurfaceType.SPHERE, SurfaceType.ELLIPSOID):
            u = self.rng.normal(size=3)
            return np.array([s.a, s.b, s.c]) * u / np.linalg.norm(u)
        if s.surface_type is SurfaceType.CYLINDER:
            theta = self.rng.uniform(0, 2 * np.pi)
            hz = min(s.c, h)
            return np.array([s.a * np.cos(theta), s.b * np.sin(theta), self.rng.uniform(-hz, hz)])
        if s.surface_type is SurfaceType.PLANE:
            hx, hy = min(s.a, h), min(s.b, h)
            return np.array([self.rng.uniform(-hx, hx), self.rng.uniform(-hy, hy), s.height])
        raise NotImplementedError(f"Sampling not implemented for {s.surface_type.name}")

    def read_raw(self) -> np.ndarray:
        c = self.sample_point()
        n = self.surface.normal(c)

        fn = self.rng.uniform(*self.normal_force_range)
        t = np.cross(n, self.rng.normal(size=3))
        t /= np.linalg.norm(t)
        ft = self.rng.uniform(0, self.mu) * fn * t
        p = self.rng.uniform(-self.max_torsion, self.max_torsion)

        f = -fn * n + ft  # the object pushes into the fingertip
        m = np.cross(c, f) + p * n
        self.last_contact = ContactResult(
            valid=True, contact_point=c, normal=n, normal_force=fn,
            tangential_force=ft, torsional_moment=p)
        return np.concatenate([f, m]) + self.rng.normal(scale=self.noise_std, size=6)
