import numpy as np
import pytest

from its import ITSSolver, SimulatedForceTorqueSensor, SurfaceType

CASES = [
    (SurfaceType.SPHERE, (15.0, None, None)),
    (SurfaceType.ELLIPSOID, (20.0, 25.0, 35.0)),
    (SurfaceType.CYLINDER, (10.0, 10.0, 40.0)),
    (SurfaceType.PLANE, (30.0, 30.0, 10.0)),
]


def rotation(axis, angle):
    axis = np.asarray(axis, dtype=float) / np.linalg.norm(axis)
    K = np.array([[0, -axis[2], axis[1]], [axis[2], 0, -axis[0]], [-axis[1], axis[0], 0]])
    return np.eye(3) + np.sin(angle) * K + (1 - np.cos(angle)) * K @ K


# max_torsion = 0 exercises the wrench-axis fallback (K = 0)
@pytest.mark.parametrize("max_torsion", [0.0, 2.0])
@pytest.mark.parametrize("surface_type, axes", CASES)
def test_recovers_ground_truth(surface_type, axes, max_torsion):
    its = ITSSolver()
    its.set_surface(surface_type, *axes)
    sensor = SimulatedForceTorqueSensor(its.surface, max_torsion=max_torsion, seed=0)
    with sensor:
        for _ in range(200):
            w = sensor.read()
            result = its.solve_contact_sensing_problem(w.force, w.torque)
            truth = sensor.last_contact
            assert result.valid, result.message
            np.testing.assert_allclose(result.contact_point, truth.contact_point, atol=1e-4)  # [mm]
            np.testing.assert_allclose(result.torsional_moment, truth.torsional_moment, atol=1e-5)  # [N mm]
            np.testing.assert_allclose(result.normal_force, truth.normal_force, rtol=1e-6)


@pytest.mark.parametrize("surface_type, axes", CASES)
def test_fingertip_pose(surface_type, axes):
    R = rotation([1, 2, 3], 0.7)
    d = np.array([10.0, -20.0, 50.0])  # [mm]
    its = ITSSolver(orientation=R, displacement=d)
    its.set_surface(surface_type, *axes)
    sensor = SimulatedForceTorqueSensor(its.surface, seed=1)  # contacts in {B}
    with sensor:
        for _ in range(50):
            w = sensor.read()
            f_s = R @ w.force                                # wrench seen by the sensor {S}
            m_s = R @ w.torque + np.cross(d, f_s)
            result = its.solve_contact_sensing_problem(f_s, m_s)
            assert result.valid, result.message
            np.testing.assert_allclose(result.contact_point, sensor.last_contact.contact_point, atol=1e-4)


def test_no_contact_below_threshold():
    its = ITSSolver()
    its.set_surface("sphere", 10.0)
    assert not its.solve_contact_sensing_problem(np.zeros(3), np.zeros(3)).valid


def test_pulling_force_is_rejected():
    its = ITSSolver()
    its.set_surface("plane", 50.0, 50.0, 0.0)
    # f_z > 0 means the object would pull the plane: not a unilateral contact
    assert not its.solve_contact_sensing_problem([0, 0, 1.0], [0, 0, 0]).valid


def test_requires_surface():
    with pytest.raises(RuntimeError):
        ITSSolver().solve_contact_sensing_problem([0, 0, -1.0], [0, 0, 0])


def test_sphere_rejects_inconsistent_axes():
    with pytest.raises(ValueError):
        ITSSolver().set_surface("sphere", 10.0, 20.0, 10.0)


def test_elliptic_cylinder_not_supported():
    with pytest.raises(ValueError):
        ITSSolver().set_surface("cylinder", 10.0, 20.0, 40.0)
