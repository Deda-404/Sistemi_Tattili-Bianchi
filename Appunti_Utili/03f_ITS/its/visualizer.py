"""Lightweight 3D visualizer (matplotlib) for the contact sensing problem.

Shows, in the fingertip frame:
    - the fingertip surface (wireframe)
    - the measured wrench at the frame origin (force: blue, torque: green)
    - the estimated contact point (red), with the contact force (red arrow
      pointing into the surface), the normal (dashed black) and the
      torsional moment as an arc around the normal (magenta, sense of rotation)
and, on the right, a live plot of the measured force and torque components
over the last `history` samples.

Units: lengths in mm, force in N, torque in N mm. Arrows have a consistent
scale: an arrow as long as the surface size corresponds to the full-scale value
(`force_full_scale`, `torque_full_scale`). With `autoscale=True` the full scale
only grows, to fit the largest magnitude seen so far; it never shrinks, so
small readings (e.g. noise after the bias) give small arrows.

Usage:
    viz = ContactVisualizer(its.surface)
    viz.update(force, torque, result, t)   # call in the acquisition loop (t [s] optional)
    viz.show()                          # keep the window open at the end
"""

from __future__ import annotations

import math
import time
from collections import deque

import matplotlib.pyplot as plt
import numpy as np

from .surface import Surface, SurfaceType
from .types import ContactResult


class ContactVisualizer:
    def __init__(
        self,
        surface: Surface,
        force_full_scale: float = 5.0,
        torque_full_scale: float | None = None,
        autoscale: bool = True,
        arrow_gain: float = 3.0,
        history: int = 300,
        title: str = "Intrinsic Tactile Sensing",
    ) -> None:
        """
        Args:
            surface: fingertip surface to draw.
            force_full_scale: force drawn with an arrow as long as the surface size [N].
            torque_full_scale: same for the torque [N mm]
                               (None = force_full_scale * surface size).
            autoscale: enlarge the full scales when a larger value is measured.
            arrow_gain: extra length multiplier for force/torque arrows.
            history: number of samples shown in the live force/torque plot.
        """
        self.surface = surface
        self.size = self._surface_size()
        self.force_full_scale = force_full_scale
        self.torque_full_scale = torque_full_scale or force_full_scale * self.size
        self.autoscale = autoscale
        self.arrow_gain = arrow_gain
        self._artists: list = []

        self._t0: float | None = None
        self._times: deque = deque(maxlen=history)
        self._wrenches: deque = deque(maxlen=history)

        plt.ion()
        self.fig = plt.figure(title, figsize=(13, 7))
        grid = self.fig.add_gridspec(2, 2, width_ratios=(1.3, 1), wspace=0.25, hspace=0.3)
        self.ax = self.fig.add_subplot(grid[:, 0], projection="3d")
        self.ax_force = self.fig.add_subplot(grid[0, 1])
        self.ax_torque = self.fig.add_subplot(grid[1, 1], sharex=self.ax_force)
        self._draw_surface()
        self._setup_axes()
        self._setup_live_plot()

    # ------------------------------------------------------------------ #
    def update(self, force: np.ndarray, torque: np.ndarray, result: ContactResult | None = None,
               t: float | None = None) -> None:
        """Redraw wrench and contact. `force`/`torque` in the fingertip frame, `t` in s."""
        f = np.asarray(force, dtype=float)
        m = np.asarray(torque, dtype=float)
        self._update_live_plot(f, m, time.monotonic() if t is None else t)
        if self.autoscale:
            self.force_full_scale = max(self.force_full_scale, np.linalg.norm(f))
            self.torque_full_scale = max(self.torque_full_scale, np.linalg.norm(m))
        fs = self.arrow_gain * self.size / self.force_full_scale   # mm per N
        ts = self.arrow_gain * self.size / self.torque_full_scale  # mm per N mm

        for artist in self._artists:
            artist.remove()
        self._artists.clear()

        o = np.zeros(3)
        self._arrow(o, fs * f, "tab:blue", "measured force")
        self._arrow(o, ts * m, "tab:green", "measured torque")

        text = (
            f"|f| = {np.linalg.norm(f):.3f} N  (full scale {self.force_full_scale:.3g} N)\n"
            f"|m| = {np.linalg.norm(m):.2f} N mm  (full scale {self.torque_full_scale:.3g} N mm)"
        )
        if result is not None and result.valid:
            c, n = result.contact_point, result.normal
            self._artists.append(self.ax.scatter(*c, color="red", s=40, depthshade=False, label="contact point"))
            self._arrow(c - fs * f, fs * f, "red", "contact force")
            self._arrow(c, 0.5 * self.size * n, "black", "normal", linestyle="--")
            if abs(result.torsional_moment) > 1e-9:
                self._torsion_arc(c, n, np.sign(result.torsional_moment))
            text += (
                f"\nc = [{c[0]:.2f}, {c[1]:.2f}, {c[2]:.2f}] mm"
                f"\nf_n = {result.normal_force:.3f} N"
                f"\np = {result.torsional_moment:.3f} N mm"
            )
        elif result is not None:
            text += f"\nno contact: {result.message}"

        self._artists.append(self.ax.text2D(0.02, 0.98, text, transform=self.ax.transAxes,
                                            va="top", family="monospace", fontsize=9))
        self._artists.append(self.ax.legend(loc="upper right", fontsize=8))
        self.fig.canvas.draw_idle()
        plt.pause(0.001)

    def show(self) -> None:
        """Block until the window is closed."""
        plt.ioff()
        plt.show()

    def save(self, path: str) -> None:
        self.fig.savefig(path, dpi=120)

    # ------------------------------------------------------------------ #
    def _arrow(self, origin, vector, color, label, linestyle="-") -> None:
        self._artists.append(self.ax.quiver(*origin, *vector, color=color, linewidth=2,
                                            linestyle=linestyle, arrow_length_ratio=0.15, label=label))

    def _torsion_arc(self, center, n, sign, radius_ratio=0.15) -> None:
        """Arc of 270 deg around n; the arrow head gives the sense of rotation."""
        u = np.cross(n, [1.0, 0.0, 0.0])
        if np.linalg.norm(u) < 1e-6:
            u = np.cross(n, [0.0, 1.0, 0.0])
        u /= np.linalg.norm(u)
        v = np.cross(n, u)
        r = radius_ratio * self.size
        base = center + 0.15 * self.size * n  # lift the arc slightly along the normal
        t = sign * np.linspace(0, 1.5 * np.pi, 40)
        pts = base + r * (np.outer(np.cos(t), u) + np.outer(np.sin(t), v))
        (line,) = self.ax.plot(*pts.T, color="magenta", linewidth=2, label="torsional moment")
        self._artists.append(line)
        tangent = sign * r * (-np.sin(t[-1]) * u + np.cos(t[-1]) * v)
        self._artists.append(self.ax.quiver(*pts[-1], *(0.6 * tangent), color="magenta",
                                            linewidth=2, arrow_length_ratio=0.8))

    def _setup_live_plot(self) -> None:
        colors = ("tab:red", "tab:green", "tab:blue")
        self._force_lines = [self.ax_force.plot([], [], color=c, label=f"F{a}")[0]
                             for c, a in zip(colors, "xyz")]
        self._torque_lines = [self.ax_torque.plot([], [], color=c, label=f"T{a}")[0]
                              for c, a in zip(colors, "xyz")]
        for ax, ylabel, title in ((self.ax_force, "force [N]", "Measured force"),
                                  (self.ax_torque, "torque [N mm]", "Measured torque")):
            ax.set_title(title, fontsize=10)
            ax.set_ylabel(ylabel)
            ax.grid(True, alpha=0.3)
            ax.legend(loc="upper left", fontsize=8, ncol=3)
        self.ax_torque.set_xlabel("time [s]")

    def _update_live_plot(self, f: np.ndarray, m: np.ndarray, t: float) -> None:
        if self._t0 is None:
            self._t0 = t
        self._times.append(t - self._t0)
        self._wrenches.append(np.concatenate([f, m]))
        times, data = np.array(self._times), np.array(self._wrenches)
        for k, line in enumerate(self._force_lines + self._torque_lines):
            line.set_data(times, data[:, k])
        for ax in (self.ax_force, self.ax_torque):
            ax.relim()
            ax.autoscale_view()

    def _surface_size(self) -> float:
        s = self.surface
        if s.surface_type in (SurfaceType.SPHERE, SurfaceType.ELLIPSOID):
            return max(s.a, s.b, s.c)
        if s.surface_type is SurfaceType.CYLINDER:
            return max(s.a, s.b, min(s.c, 2 * s.a))
        return max(self._plane_half_extents())

    def _plane_half_extents(self) -> tuple[float, float]:
        s = self.surface
        return (s.a if math.isfinite(s.a) else 30.0, s.b if math.isfinite(s.b) else 30.0)

    def _draw_surface(self) -> None:
        # only the z >= 0 half of closed surfaces is drawn
        s = self.surface
        if s.surface_type in (SurfaceType.SPHERE, SurfaceType.ELLIPSOID):
            u, v = np.meshgrid(np.linspace(0, 2 * np.pi, 30), np.linspace(0, np.pi / 2, 8))
            x, y, z = s.a * np.cos(u) * np.sin(v), s.b * np.sin(u) * np.sin(v), s.c * np.cos(v)
        elif s.surface_type is SurfaceType.CYLINDER:
            h = s.c if math.isfinite(s.c) else 2 * s.a
            u, z = np.meshgrid(np.linspace(0, 2 * np.pi, 30), np.linspace(0, h, 5))
            x, y = s.a * np.cos(u), s.b * np.sin(u)
        elif s.surface_type is SurfaceType.PLANE:
            hx, hy = self._plane_half_extents()
            x, y = np.meshgrid(np.linspace(-hx, hx, 11), np.linspace(-hy, hy, 11))
            z = np.full_like(x, s.height)
        else:
            raise NotImplementedError(f"Drawing not implemented for {s.surface_type.name}")
        self.ax.plot_surface(x, y, z, color="lightgray", alpha=0.25, linewidth=0)
        self.ax.plot_wireframe(x, y, z, color="gray", linewidth=0.4, alpha=0.6)

    def _setup_axes(self) -> None:
        lim = 1.9 * self.size
        self.ax.set_xlim(-lim, lim)
        self.ax.set_ylim(-lim, lim)
        self.ax.set_zlim(-lim, lim)
        self.ax.set_box_aspect((1, 1, 1))
        # camera in the (-x, -y, +z) octant: x points right, y left, z up
        self.ax.view_init(elev=25, azim=-135, vertical_axis="z")
        self.ax.set_xlabel("x [mm]")
        self.ax.set_ylabel("y [mm]")
        self.ax.set_zlabel("z [mm]")
