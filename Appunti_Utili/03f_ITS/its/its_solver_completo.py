"""High-level Intrinsic Tactile Sensing solver (closed-form method)."""

from __future__ import annotations

import math

import numpy as np

from .surface import Surface, SurfaceType, make_surface
from .types import ContactResult


class ITSSolver:
    """Intrinsic Tactile Sensing solver.

    Usage:
        its = ITSSolver()
        its.set_surface(SurfaceType.ELLIPSOID, a=20.0, b=20.0, c=30.0)
        result = its.solve_contact_sensing_problem(force, torque)

    Units: lengths (surface axes, contact point) in mm, force in N,
    torque in N mm. The closed-form solutions are unit-homogeneous, so the
    results come out in the same units.

    Contact model (soft finger, Bicchi et al. 1993), in the fingertip frame {B}:

        m = c x f + K grad(S)(c),   S(c) = 0,   f . n(c) < 0

    `solve_contact_sensing_problem` falls back to the closed-form solution of
    the selected surface type, or to the wrench-axis method when K = 0
    (pure point contact, no torsional moment).
    """

    def __init__(
        self,
        surface: Surface | None = None,
        force_threshold: float = 1e-3,  # [N]
    ) -> None:
        self.force_threshold = force_threshold
        self._surface = surface

    @property
    def surface(self) -> Surface | None:
        return self._surface

    def set_surface(
        self,
        surface_type: SurfaceType | str,
        a: float,
        b: float | None = None,
        c: float | None = None,
    ) -> None:
        """Define the fingertip surface by type and principal axis values (a, b, c)."""
        surface = make_surface(surface_type, a, b, c)
        if surface.surface_type is SurfaceType.CYLINDER and not math.isclose(surface.a, surface.b):
            raise ValueError("Closed-form solver supports only circular cylinders (a == b).")
        self._surface = surface


    def solve_contact_sensing_problem(self, force: np.ndarray, torque: np.ndarray) -> ContactResult:
        if self._surface is None:
            raise RuntimeError("Surface not defined: call set_surface() first.")

        f = np.asarray(force, dtype=float).reshape(3)
        m = np.asarray(torque, dtype=float).reshape(3)
        if np.linalg.norm(f) < self.force_threshold:
            return ContactResult.invalid("no contact: force below threshold")


        surface_type = self._surface.surface_type
        if surface_type is SurfaceType.SPHERE:
            return self._solve_sphere(f, m)
        elif surface_type is SurfaceType.ELLIPSOID:
            return self._solve_ellipsoid(f, m)
        elif surface_type is SurfaceType.CYLINDER:
            return self._solve_cylinder(f, m)
        elif surface_type is SurfaceType.PLANE:
            return self._solve_plane(f, m)
        else:
            raise NotImplementedError(f"Solver for {surface_type.name} not implemented.")





    # ------------------------------------------------------------------ #
    # Closed-form solutions (f = force, m = torque, both in {B})
    # ------------------------------------------------------------------ #
    def _solve_ellipsoid(self, f: np.ndarray, m: np.ndarray) -> ContactResult:
        # Surface equation:
        # S(r) = r' A' A r - R^2 = 0
        a, b, c = self._surface.a, self._surface.b, self._surface.c

        # scale axes by powers of 10 so that they are >= 1 (numerical stability)
        inv_R = 1.0
        while min(a, b, c) * inv_R < 1.0:
            inv_R *= 10.0
        R = 1.0 / inv_R

        A = np.diag([1.0 / (a * inv_R), 1.0 / (b * inv_R), 1.0 / (c * inv_R)])
        A_inv = np.diag(1.0 / np.diag(A))

        # Definition of useful quantities
        Af = A @ f
        AAf = A @ Af
        A_inv_m = A_inv @ m
        D = np.linalg.det(A)
        sigma = D**2 * np.linalg.norm(A_inv_m)**2 - R**2 * np.linalg.norm(Af)**2
        fdotm = f @ m

        # Solve for K (eq. 16)
        K = (-np.sign(fdotm) / (np.sqrt(2.0) * R * D)) * np.sqrt(
            sigma + np.sqrt(sigma**2 + 4.0 * D**2 * R**2 * fdotm**2)
        )
        if K == 0.0:
            return self._solve_wrench_axis(f, m)

        # Solve for c (eq. 14)
        det_G = K * (K**2 * D**2 + Af @ Af)
        point = (K**2 * D**2 * A_inv @ A_inv @ m + K * np.cross(AAf, m) + fdotm * f) / det_G
        return self._build_result(point, f, m)


    def _solve_sphere(self, f: np.ndarray, m: np.ndarray) -> ContactResult:
        R = self._surface.radius
        fdotm = f @ m
        sigma = m @ m - R**2 * (f @ f)

        K = (-np.sign(fdotm) / (np.sqrt(2.0) * R)) * np.sqrt(
            sigma + np.sqrt(sigma**2 + 4.0 * R**2 * fdotm**2)
        )
        if K == 0.0:
            return self._solve_wrench_axis(f, m)

        c = (K**2 * m + K * np.cross(f, m) + fdotm * f) / (K * (K**2 + f @ f))
        return self._build_result(c, f, m)

    def _solve_cylinder(self, f: np.ndarray, m: np.ndarray) -> ContactResult:
        R = self._surface.a  # a = b = cylinder radius, axis along z
        fdotm = f @ m

        f_norm = np.array([f[0], f[1], 0.0])  # force component normal to the axis
        m_tan = np.array([0.0, 0.0, m[2]])    # torque component along the axis
        f_norm_sqnorm = f_norm @ f_norm

        arg = R**2 * f_norm_sqnorm - m_tan @ m_tan
        if arg <= 0.0:
            return ContactResult.invalid("wrench not compatible with a contact on the cylinder")
        K = -fdotm / np.sqrt(arg)
        if K == 0.0:
            return self._solve_wrench_axis(f, m)

        c = (K**2 * m_tan + K * np.cross(f_norm, m) + fdotm * f) / (K * f_norm_sqnorm)
        return self._build_result(c, f, m)

    def _solve_plane(self, f: np.ndarray, m: np.ndarray) -> ContactResult:
        h = self._surface.height  # plane z = h, outward normal +z
        if abs(f[2]) < 1e-12:
            return ContactResult.invalid("force parallel to the plane")

        f_tan = np.array([0.0, 0.0, f[2]])
        c = (np.cross(f_tan, m) + h * f[2] * f) / f[2] ** 2
        return self._build_result(c, f, m)


    def _solve_wrench_axis(self, f: np.ndarray, m: np.ndarray) -> ContactResult:
        """Point contact (K = 0): intersect the wrench axis with the surface.

        The wrench axis is the line c(t) = c0 + t f, with c0 = (f x m) / |f|^2.
        Among the intersections, the contact is the one where the force points
        into the surface (f . n < 0), i.e. the first one met moving along f.
        """
        # computation of wrench axis (eq. 5)
        # c = c0 + t f
        f_sqnorm = f @ f
        c0 = np.cross(f, m) / f_sqnorm

        # search for its intersection with the surface
        if self._surface.surface_type is SurfaceType.PLANE:
            # Plane: [0 0 1] c = h
            h = self._surface.height
            if abs(f[2]) < 1e-12:
                return ContactResult.invalid("force parallel to the plane")
            t = (h - c0[2]) / f[2]
            return self._build_result(c0 + t * f, f, m)

        # Quadric surface: S(c) = c' A'A c - 1 = 0  ->  alpha t^2 + 2 beta t + gamma = 0
        AtA = self._surface.AtA
        alpha = f @ AtA @ f
        beta = c0 @ AtA @ f
        gamma = c0 @ AtA @ c0 - 1.0
        if alpha <= 0.0:
            return ContactResult.invalid("wrench axis does not intersect the surface")
        delta = beta**2 - alpha * gamma
        if delta < 0.0:
            return ContactResult.invalid("wrench axis does not intersect the surface")
        # entry point along f -> f . n < 0
        t = (-beta - np.sqrt(delta)) / alpha  
        return self._build_result(c0 + t * f, f, m)

    def _build_result(self, c: np.ndarray, f: np.ndarray, m: np.ndarray) -> ContactResult:
        """Complete the contact point into a ContactResult, checking unilaterality."""
        if not np.all(np.isfinite(c)):
            return ContactResult.invalid("numerical failure")
        n = self._surface.normal(c)
        f_n = float(f @ n)
        if f_n >= 0.0:
            return ContactResult.invalid("not a compressive contact (f . n >= 0)")

        p = float((m - np.cross(c, f)) @ n)
        return ContactResult(
            valid=True,
            contact_point=c,
            normal=n,
            normal_force=-f_n,
            tangential_force=f - f_n * n,
            torsional_moment=p,
        )

    def __repr__(self) -> str:
        return f"ITSSolver(surface={self._surface!r})"
