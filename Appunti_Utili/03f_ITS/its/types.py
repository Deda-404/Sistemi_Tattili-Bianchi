"""Basic data containers shared across the package."""

from __future__ import annotations

from dataclasses import dataclass, field

import numpy as np


@dataclass
class Wrench:
    """Force/torque measurement expressed in the sensor frame.

    Attributes:
        force:  force exerted by the object on the fingertip [N], shape (3,).
        torque: moment about the sensor-frame origin [N mm], shape (3,).
        timestamp: acquisition time [s] (optional).
    """

    force: np.ndarray
    torque: np.ndarray
    timestamp: float = 0.0

    def __post_init__(self) -> None:
        self.force = np.asarray(self.force, dtype=float).reshape(3)
        self.torque = np.asarray(self.torque, dtype=float).reshape(3)


@dataclass
class ContactResult:
    """Solution of the contact sensing problem.

    Contact model (soft finger, Bicchi et al. 1993):

        m = c x f + p n

    where ``c`` is the contact point, ``n`` the outward surface normal at ``c``
    and ``p`` the torsional moment about the normal.
    """

    valid: bool
    contact_point: np.ndarray = field(default_factory=lambda: np.full(3, np.nan))
    normal: np.ndarray = field(default_factory=lambda: np.full(3, np.nan))
    normal_force: float = float("nan")  # > 0 means compressive (pushing in)
    tangential_force: np.ndarray = field(default_factory=lambda: np.full(3, np.nan))
    torsional_moment: float = float("nan")
    message: str = ""

    @classmethod
    def invalid(cls, message: str) -> "ContactResult":
        return cls(valid=False, message=message)

    def __str__(self) -> str:
        if not self.valid:
            return f"ContactResult(invalid: {self.message})"
        np.set_printoptions(precision=4, suppress=True)
        return (
            "ContactResult(\n"
            f"  contact_point    = {self.contact_point} mm\n"
            f"  normal           = {self.normal}\n"
            f"  normal_force     = {self.normal_force:.4f} N\n"
            f"  tangential_force = {self.tangential_force} N\n"
            f"  torsional_moment = {self.torsional_moment:.4f} N mm\n"
        )
