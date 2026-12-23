"""
horn_schunck.py
───────────────
Algoritmo Horn-Schunck per il calcolo del flusso ottico denso.
Tutte le funzioni sono pure (nessun side-effect su finestre/video).
"""

import numpy as np


# ── Gradienti spazio-temporali ───────────────────────────────────────────────

def compute_gradients(f1: np.ndarray, f2: np.ndarray):
    """
    Gradienti spazio-temporali con schema a 4 vicini (H-S originale).

    Parametri
    ---------
    f1, f2 : frame grayscale float [0,1], shape (H, W)

    Restituisce
    -----------
    Ex, Ey, Et : gradienti, shape (H, W)
    """
    def pad_r(x):  return np.pad(x[:, 1:],   ((0, 0), (0, 1)), "edge")
    def pad_d(x):  return np.pad(x[1:, :],   ((0, 1), (0, 0)), "edge")
    def pad_dr(x): return np.pad(x[1:, 1:],  ((0, 1), (0, 1)), "edge")

    Ex = 0.25 * (pad_r(f1)  - f1  + pad_dr(f1) - pad_d(f1) +
                 pad_r(f2)  - f2  + pad_dr(f2) - pad_d(f2))
    Ey = 0.25 * (pad_d(f1)  - f1  + pad_dr(f1) - pad_r(f1) +
                 pad_d(f2)  - f2  + pad_dr(f2) - pad_r(f2))
    Et = 0.25 * (f2 - f1 +
                 pad_d(f2)  - pad_d(f1) +
                 pad_r(f2)  - pad_r(f1) +
                 pad_dr(f2) - pad_dr(f1))
    return Ex, Ey, Et


# ── Media locale con pesi H-S ────────────────────────────────────────────────

def compute_local_mean(arr: np.ndarray) -> np.ndarray:
    """
    Media locale con pesi Horn-Schunck:
      1/6  per i 4 vicini ortogonali
      1/12 per i 4 vicini diagonali
    """
    return (
        (1.0 / 6.0) * (
            np.pad(arr[:-1, :],  ((1, 0), (0, 0)), "constant") +
            np.pad(arr[:, 1:],   ((0, 0), (0, 1)), "constant") +
            np.pad(arr[1:, :],   ((0, 1), (0, 0)), "constant") +
            np.pad(arr[:, :-1],  ((0, 0), (1, 0)), "constant")
        ) +
        (1.0 / 12.0) * (
            np.pad(arr[:-1, :-1], ((1, 0), (1, 0)), "constant") +
            np.pad(arr[1:,  1:],  ((0, 1), (0, 1)), "constant") +
            np.pad(arr[:-1, 1:],  ((1, 0), (0, 1)), "constant") +
            np.pad(arr[1:,  :-1], ((0, 1), (1, 0)), "constant")
        )
    )


# ── Solver iterativo Horn-Schunck ────────────────────────────────────────────

def compute_flow(f1: np.ndarray, f2: np.ndarray,
                 alpha: float, iterations: int,
                 u_init: np.ndarray = None,
                 v_init: np.ndarray = None):
    """
    Calcola il campo di flusso denso (u, v) tra f1 e f2
    con il metodo Horn-Schunck iterativo.

    Parametri
    ---------
    f1, f2     : frame grayscale float [0,1], shape (H, W)
    alpha      : coefficiente di regolarizzazione (maggiore → campo più liscio)
    iterations : numero di iterazioni del solver
    u_init, v_init : warm-start opzionale (es. dal frame precedente)

    Restituisce
    -----------
    u, v : campo di flusso [pixel/frame], shape (H, W)
    """
    H, W = f1.shape
    u = u_init.copy() if u_init is not None else np.zeros((H, W), dtype=np.float64)
    v = v_init.copy() if v_init is not None else np.zeros((H, W), dtype=np.float64)

    Ex, Ey, Et = compute_gradients(f1, f2)
    alpha2 = alpha ** 2

    for _ in range(iterations):
        u_m = compute_local_mean(u)
        v_m = compute_local_mean(v)
        factor = (Ex * u_m + Ey * v_m + Et) / (alpha2 + Ex**2 + Ey**2)
        u = u_m - Ex * factor
        v = v_m - Ey * factor

    return u, v


# ── Divergenza ───────────────────────────────────────────────────────────────

def compute_divergence(u: np.ndarray, v: np.ndarray) -> np.ndarray:
    """
    Divergenza ∇·(u,v) con differenze centrate.
    Unità: [1/frame] per pixel.
    """
    # un pixel di bordo replicato per lato: (u[j+1] - u[j-1]) / 2 mantiene la shape (H, W)
    up = np.pad(u, 1, "edge")
    vp = np.pad(v, 1, "edge")
    dudx = (up[1:-1, 2:] - up[1:-1, :-2]) * 0.5
    dvdy = (vp[2:, 1:-1] - vp[:-2, 1:-1]) * 0.5
    return dudx + dvdy


# ── Parametri di default ─────────────────────────────────────────────────────

DEFAULT_PARAMS = {
    "alpha"      : 0.5,   # regolarizzazione
    "iterations" : 50,    # iterazioni solver
}

KEYBINDS = """
  [HS]  +/-  → alpha ±0.1
  [HS]  i/d  → iterazioni ±10
"""
