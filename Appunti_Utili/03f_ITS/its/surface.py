"""Fingertip surface models.

Lengths (a, b, c) are in mm.

All surfaces are expressed in the sensor frame: they are centred at the frame
origin and their principal axes are aligned with x, y, z.

    ELLIPSOID  x^2/a^2 + y^2/b^2 + z^2/c^2 = 1
    SPHERE     x^2 + y^2 + z^2 = a^2             (b, c ignored / must equal a)
    CYLINDER   x^2/a^2 + y^2/b^2 = 1, |z| <= c   (axis along z, c = half length)
    PLANE      z = c, |x| <= a, |y| <= b         (outward normal +z)
"""

from __future__ import annotations

import math
from abc import ABC, abstractmethod
from enum import Enum

import numpy as np


class SurfaceType(Enum):
    ELLIPSOID = "ellipsoid"
    SPHERE = "sphere"
    CYLINDER = "cylinder"
    PLANE = "plane"

    @classmethod
    def parse(cls, value: "SurfaceType | str") -> "SurfaceType":
        if isinstance(value, cls):
            return value
        try:
            return cls[str(value).upper()]
        except KeyError:
            valid = ", ".join(t.name for t in cls)
            raise ValueError(f"Unknown surface type '{value}'. Valid: {valid}") from None


class Surface(ABC):
    """Abstract fingertip surface described by an implicit function S(p) = 0."""

    surface_type: SurfaceType

    def __init__(self, a: float, b: float, c: float) -> None:
        self.a, self.b, self.c = float(a), float(b), float(c)

    @abstractmethod
    def implicit(self, p: np.ndarray) -> float:
        """Implicit function S(p): zero on the surface, > 0 outside."""

    @abstractmethod
    def gradient(self, p: np.ndarray) -> np.ndarray:
        """Gradient of S at p."""


    def normal(self, p: np.ndarray) -> np.ndarray:
        """Outward unit normal at p."""
        g = self.gradient(p)
        return g / np.linalg.norm(g)

    def __repr__(self) -> str:
        return f"{type(self).__name__}(a={self.a}, b={self.b}, c={self.c})"



class Ellipsoid(Surface):
    surface_type = SurfaceType.ELLIPSOID

    def __init__(self, a: float, b: float, c: float) -> None:
        if min(a, b, c) <= 0:
            raise ValueError("Ellipsoid semi-axes must be positive.")
        super().__init__(a, b, c)

    @property
    def AtA(self) -> np.ndarray:
        """ Matrix A^T A such that S(p) = p^T A^T A p - 1."""
        return np.diag([1 / self.a**2, 1 / self.b**2, 1 / self.c**2])

    def implicit(self, p: np.ndarray) -> float:
        """Implicit function S(p): zero on the surface, > 0 outside."""
        return float(p @ self.AtA @ p - 1.0)

    def gradient(self, p: np.ndarray) -> np.ndarray:
        return 2.0 * self.AtA @ p




class Sphere(Ellipsoid):
    surface_type = SurfaceType.SPHERE

    def __init__(self, radius: float) -> None:
        super().__init__(radius, radius, radius)

    @property
    def radius(self) -> float:
        return self.a






class Cylinder(Surface):
    surface_type = SurfaceType.CYLINDER

    def __init__(self, a: float, b: float, c: float = math.inf) -> None:
        if min(a, b, c) <= 0:
            raise ValueError("Cylinder parameters must be positive.")
        super().__init__(a, b, c)

    @property
    def AtA(self) -> np.ndarray:
        """ Matrix A^T A such that S(p) = p^T A^T A p - 1."""
        return np.diag([1 / self.a**2, 1 / self.b**2, 0.0])

    @property
    def characteristic_length(self) -> float:
        return max(self.a, self.b)

    def implicit(self, p: np.ndarray) -> float:
        """Implicit function S(p): zero on the surface, > 0 outside."""
        return float(p @ self.AtA @ p - 1.0)

    def gradient(self, p: np.ndarray) -> np.ndarray:
        return 2.0 * self.AtA @ p




    


class Plane(Surface):
    surface_type = SurfaceType.PLANE

    def __init__(self, a: float = math.inf, b: float = math.inf, c: float = 0.0) -> None:
        if min(a, b) <= 0:
            raise ValueError("Plane half extents must be positive.")
        super().__init__(a, b, c)

    @property
    def height(self) -> float:
        return self.c

    def implicit(self, p: np.ndarray) -> float:
        return float(p[2] - self.c)

    def gradient(self, p: np.ndarray) -> np.ndarray:
        return np.array([0.0, 0.0, 1.0])






def make_surface(
    surface_type: SurfaceType | str,
    a: float,
    b: float | None = None,
    c: float | None = None,
) -> Surface:
    """Factory building the proper Surface subclass from (type, a, b, c)."""
    surface_type = SurfaceType.parse(surface_type)

    if surface_type is SurfaceType.SPHERE:
        for name, v in (("b", b), ("c", c)):
            if v is not None and not math.isclose(v, a):
                raise ValueError(f"For a SPHERE, {name} must equal a (radius).")
        return Sphere(a)
    if surface_type is SurfaceType.ELLIPSOID:
        if b is None or c is None:
            raise ValueError("ELLIPSOID requires a, b and c.")
        return Ellipsoid(a, b, c)
    if surface_type is SurfaceType.CYLINDER:
        return Cylinder(a, a if b is None else b, math.inf if c is None else c)
    if surface_type is SurfaceType.PLANE:
        return Plane(a, math.inf if b is None else b, 0.0 if c is None else c)
    raise ValueError(f"Unsupported surface type: {surface_type}")
