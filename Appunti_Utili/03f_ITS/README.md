# ITS - Intrinsic Tactile Sensing
- Software:
    Python 3.10 or newer (see INSTALL.md for setting up the environment)


## Contact Sensing from Force Measurements

Estimates the contact point, normal/tangential force and torsional moment on a
fingertip of known shape from a 6-axis force/torque measurement
(Bicchi, Salisbury, Brock, *Contact Sensing from Force Measurements*, IJRR 1993,
PDF in `./doc/`). Figures are taken from the paper.

### Idea

A force/torque sensor mounted *inside* the fingertip measures the resultant
force `f` and moment `m` of the contact. For the cantilever of Fig. 1 this is
already enough: `p = f` and `c = m / f`. On a curved 3D fingertip we need a
contact model and the surface equation to do the same.

<p align="center">
  <img src="doc/fig1_cantilever.png" width="260" alt="Fig. 1: simple contact sensing on a cantilever">
  <br><em>Fig. 1 – Simple contact sensing.</em>
</p>

We use the **soft-finger** model: a compliant fingertip touches over a small
area and can transmit a force plus a torque about the surface normal. The
contact is represented by its **contact centroid** `c`, the point on the
surface where the contact tractions are equivalent to a force `p` pushing into
the surface plus a torque `q` along the normal `n(c)` (Fig. 2). For a point
contact, `c` is the contact point itself.


### Problem formulation

<p align="center">
  <img src="doc/fig4_notation.png" width="440" alt="Fig. 4: notation of the problem">
  <br><em>Fig. 4 – Measured wrench (f, m) in the sensor frame B, contact centroid c,
  contact force p and torsional moment q along the normal n.</em>
</p>

With the surface `S(r) = 0` and its outward normal `n = ∇S / ‖∇S‖`, all
expressed in the sensor frame `B`:

```
S(c) = 0                (1)  c lies on the surface
f = p                   (2)  force balance
m = q + c × p           (3)  moment balance about B
q = (K/2) ∇S(c)         (4)  soft finger: q is parallel to the normal
```

Unknowns: `c` (3) and the scalar `K` (1). Substituting (2) and (4) into (3)
leaves 4 non-linear equations:

```
m = (K/2) ∇S(c) + c × f,     S(c) = 0
```

plus the inequality `fᵀ n(c) < 0` (compressive contact, no adhesion). If the
surface is convex, the solution is unique.

### Closed-form solution for an ellipsoid (paper §5)

**Step 1: surface.** The fingertip is the ellipsoid

```
S(r) = rᵀ A² r − R² = 0,     A = diag(1/α, 1/β, 1/γ)
```


**Step 2: linear system in c.** With `∇S = 2A²c`, the torque is `q = K A² c`
and the moment balance becomes linear in `c` for a fixed `K`:

```
m = K A² c + c × f   ⇒   Γ(K) c = m,     Γ(K) = K A² − [f]×
```

where `[f]×` is the cross-product matrix (`[f]× v = f × v`). Its
determinant is

```
det Γ(K) = K (K² D² + ‖A f‖²)
```

so `Γ` is singular only for `K = 0`.

**Step 3: case K = 0 (no torsional moment).** It happens exactly when
`fᵀm = 0`, because `fᵀm = fᵀq = K fᵀA²c`. The contact is then a pure
force and lies on the **wrench axis**

```
r(λ) = r₀ + λ f,     r₀ = (f × m) / ‖f‖²
```

Substitute `r(λ)` in `S = 0`: this gives a quadratic in `λ`. Of the two
intersections, keep the one where the force points into the surface
(`fᵀn < 0`). This is `_solve_wrench_axis`.

**Step 4: c as a function of K (eq. 14).** For `K ≠ 0`, invert `Γ(K)`:

> [!IMPORTANT]
> ```
> c(K) = [ K² D² A⁻² m  +  K (A² f) × m  +  (fᵀm) f ] / [ K (K² D² + ‖A f‖²) ]
> ```

**Step 5: equation for K.** Substitute `c(K)` into the surface constraint
`c(K)ᵀ A² c(K) = R²`. It looks like a 6th-order equation, but for the
ellipsoid it simplifies to a quadratic in `K²`:

```
D² R² K⁴ − σ K² − (fᵀm)² = 0,     σ = D² ‖A⁻¹ m‖² − R² ‖A f‖²
```

**Step 6: pick the physical root (eq. 16).** The positive root in `K²` is

```
K² = [ σ + √(σ² + 4 D² R² (fᵀm)²) ] / (2 D² R²)
```

The sign of `K` follows from the compressive constraint: `fᵀm = K fᵀA²c`
and `fᵀA²c < 0` (force into the surface), so `K` and `fᵀm` have opposite
signs:

> [!IMPORTANT]
> ```
> K = − sign(fᵀm) / (√2 R D) · √( σ + √(σ² + 4 D² R² (fᵀm)²) )
> ```

**Step 7: contact point.** Put `K` back into Step 4 to get `c`.


## Units

| Quantity | Unit |
|---|---|
| force | N |
| torque, torsional moment | N mm |
| surface axes (a, b, c), contact point | mm |

## Structure

| Module | Content |
|---|---|
| `its/surface.py` | `SurfaceType` enum and `Ellipsoid`, `Sphere`, `Cylinder`, `Plane` classes |
| `its/its_solver.py` | `ITSSolver`: `set_surface()`, `solve_contact_sensing_problem()` with closed-form solutions per surface (`_solve_sphere`, `_solve_ellipsoid`, `_solve_cylinder`, `_solve_plane`)|
| `its/sensor.py` | `ForceTorqueSensor` interface, `ATINetFTSensor` (ATI Net F/T over UDP/RDT), `SimulatedForceTorqueSensor` (For testing only) |
| `its/visualizer.py` | `ContactVisualizer`: matplotlib 3D view of surface, measured wrench, contact point, contact force, normal and torsional moment |
| `main.py` | reads from the sensor and solves the problem in a loop |

Surface parameters `(a, b, c)`:

- `ELLIPSOID`: semi-axes along x, y, z
- `SPHERE`: radius `a`
- `CYLINDER`: radius `a` (= `b`, only circular cylinders), axis along z, half length `c`
- `PLANE`: plane `z = c`, half extents `a`, `b` along x, y

## Usage
```python
from its import ITSSolver, SurfaceType

its = ITSSolver()
its.set_surface(SurfaceType.ELLIPSOID, a=20.0, b=25.0, c=30.0)  # mm
result = its.solve_contact_sensing_problem(force_N, torque_Nmm)
print(result.contact_point, result.normal_force, result.torsional_moment)
```

## Task
The ellipsoid solvers is already implemented. Your job is to
implement the **sphere** case (5.1.1) and two limit cases, a **cylinder** (5.1.2) and a
**plane** (5.1.3), so that the contact sensing problem can also be solved on these
surfaces.

1. Open `its/its_solver.py`.
2. Find the two methods to complete:
   - `_solve_sphere(f, m)`: radius `r = c` with outward normal `+z` (height in `self._surface.radius`)
   - `_solve_plane(f, m)`: plane `z = c` with outward normal `+z` (height in `self._surface.height`)
   - `_solve_cylinder(f, m)`: circular cylinder with axis along `z` (radius in `self._surface.a`)
3. In each method, compute the contact point `c` from the measured force `f` [N]
   and torque `m` [N mm] (both in the sensor frame), then return
   `self._build_result(c, f, m)`. That helper computes the normal, normal and
   tangential force and torsional moment, and checks that the contact is
   compressive. If the wrench has no solution, return
   `ContactResult.invalid("reason")`. Use `_solve_ellipsoid`
   as references.
4. Check your solution with synthetic data:
   ```bash
   pytest
   python main.py --surface plane -a 30 -b 30 -c 10 --samples 20 --plot
   python main.py --surface cylinder -a 10 -c 40 --samples 20 --plot
   ```
5. Test on real data from the ATI sensor (see `INSTALL.md` for the network setup):
   ```bash
   python main.py --surface ellipsoid  -a 15 -b 15 -c 25 --real --ip 172.16.0.69 --plot
   python main.py --surface cylinder -a 25 -b 25 -c 50 --real --ip 172.16.0.69 --plot
   python main.py --surface plane -a 25 -b 50 -c 3 --real --ip 172.16.0.69 --plot
   ```
   Press the fingertip at different points and check that the estimated
   contact point (red) follows your finger.
