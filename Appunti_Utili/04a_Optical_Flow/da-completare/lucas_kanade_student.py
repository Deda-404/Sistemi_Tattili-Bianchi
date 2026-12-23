"""
lucas_kanade.py
───────────────
Algoritmo Lucas-Kanade per il calcolo del flusso ottico sparse,
implementato da zero con numpy (soluzione a passo singolo delle slide).
Tutte le funzioni sono pure (nessun side-effect su finestre/video).
"""

import numpy as np
import cv2 as cv


# ── Rilevamento corner Shi-Tomasi ────────────────────────────────────────────

def detect_corners(gray: np.ndarray, params: dict):
    """
    Rileva corner Shi-Tomasi con i parametri forniti.

    Parametri
    ---------
    gray   : frame grayscale uint8
    params : dizionario con chiavi maxCorners, qualityLevel,
             minDistance, blockSize

    Restituisce
    -----------
    p : array (N,1,2) float32 oppure None
    """
    return cv.goodFeaturesToTrack(
        gray,
        maxCorners   = params["max_corners"],
        qualityLevel = params["quality_level"],
        minDistance  = params["min_distance"],
        blockSize    = params["block_size"],
    )


# ── Gradienti spaziali ───────────────────────────────────────────────────────

def compute_spatial_gradients(E: np.ndarray):
    """
    Gradienti spaziali della luminosità E con differenze centrate:
        Ex(y, x) = (E(y, x+1) − E(y, x−1)) / 2
        Ey(y, x) = (E(y+1, x) − E(y−1, x)) / 2
    Ai bordi il pixel esterno è sostituito dal pixel di bordo.

    Parametri
    ---------
    E : frame grayscale float [0,1], shape (H, W)

    Restituisce
    -----------
    Ex, Ey : gradienti lungo x e y, shape (H, W)
    """
    Ex = (np.pad(E[:, 1:], (("""[...]"""), ("""[...]""")), "edge") -
          np.pad(E[:, :-1], (("""[...]"""), ("""[...]""")), "edge")) / 2
    Ey = (np.pad(E[1:, :], (("""[...]"""), ("""[...]""")), "edge") -
          np.pad(E[:-1, :], (("""[...]"""), ("""[...]""")), "edge")) / 2
    return Ex, Ey


# ── Interpolazione bilineare ─────────────────────────────────────────────────

def bilinear_interp(img: np.ndarray, x: np.ndarray, y: np.ndarray) -> np.ndarray:
    """
    Valori di img in posizioni sub-pixel, interpolando i 4 pixel vicini:
        img(x, y) ≈ (1−ay)·[(1−ax)·img(y0, x0)   + ax·img(y0, x0+1)]
                  +    ay ·[(1−ax)·img(y0+1, x0) + ax·img(y0+1, x0+1)]
    con x0 = floor(x), ax = x − x0 (analogamente per y).
    Fuori dall'immagine viene replicato il bordo.

    Parametri
    ---------
    img  : immagine float, shape (H, W)
    x, y : coordinate sub-pixel, array della stessa shape qualsiasi

    Restituisce
    -----------
    values : valori interpolati, stessa shape di x
    """
    H, W = img.shape
    x = np.clip(x, 0, W - 1)
    y = np.clip(y, 0, H - 1)
    x0 = np.minimum(np.floor(x).astype(int), W - 2)   # così x0+1 resta nell'immagine
    y0 = np.minimum(np.floor(y).astype(int), H - 2)
    ax, ay = x - x0, y - y0
    return ((1 - ay) * ((1 - ax) * img[y0, x0]     + ax * img[y0, x0 + 1]) +
            ay       * ((1 - ax) * img[y0 + 1, x0] + ax * img[y0 + 1, x0 + 1]))


# ── Finestre di integrazione ─────────────────────────────────────────────────

def window_coordinates(points: np.ndarray, win: int):
    """
    Coordinate dei pixel (xi, yi) delle finestre win×win centrate sui punti.

    Parametri
    ---------
    points : punti, shape (N, 2) — colonne (x, y)
    win    : lato della finestra [pixel]

    Restituisce
    -----------
    X, Y : coordinate dei pixel delle finestre, shape (N, win²)
    """
    r = np.arange(win) - win // 2
    ox, oy = np.meshgrid(r, r)                  # offset rispetto al centro
    X = points[:, :1] + ox.ravel()
    Y = points[:, 1:] + oy.ravel()
    return X, Y


# ── Sistema di Lucas-Kanade ──────────────────────────────────────────────────
#
# Per ogni pixel i della finestra:  Ex,i·u + Ey,i·v = −Et,i
# → sistema sovradeterminato A·v ≈ b, con
#       A = [Ex,i  Ey,i] (una riga per pixel),  v = [u, v]ᵀ,  b = −[Et,i]
# → equazioni normali  AᵀA·v = Aᵀb  →  v̂ = (AᵀA)⁻¹·Aᵀb

def compute_structure_tensor(Ex_win: np.ndarray, Ey_win: np.ndarray):
    """
    Tensore di struttura M = AᵀA, per ogni finestra:
        M = | Σ Ex,i²       Σ Ex,i·Ey,i |
            | Σ Ex,i·Ey,i   Σ Ey,i²     |

    Parametri
    ---------
    Ex_win, Ey_win : gradienti Ex,i ed Ey,i nei pixel delle finestre, shape (N, win²)

    Restituisce
    -----------
    Mxx, Mxy, Myy : elementi di M per ogni punto, shape (N,)
    """
    Mxx = (Ex_win * Ex_win).sum(axis=1)
    Mxy = """[...]"""
    Myy = """[...]"""
    return Mxx, Mxy, Myy


def min_eigenvalue(Mxx: np.ndarray, Mxy: np.ndarray, Myy: np.ndarray) -> np.ndarray:
    """
    Autovalore minimo di M (forma chiusa per matrici 2x2 simmetriche):
        λmin = (Mxx + Myy)/2 − sqrt(((Mxx − Myy)/2)² + Mxy²)
    Misura l'informazione disponibile nella direzione meno vincolata:
    la soluzione è affidabile se λmin(M) > τ. λmin piccolo → finestra senza
    texture o con un solo bordo (problema dell'apertura). È lo stesso
    criterio usato da Shi-Tomasi per scegliere i corner.

    Parametri
    ---------
    Mxx, Mxy, Myy : elementi di M, shape (N,)

    Restituisce
    -----------
    lam_min : autovalore minimo, shape (N,)
    """
    return (Mxx + Myy) / 2 - np.sqrt(((Mxx - Myy) / 2) ** 2 + Mxy ** 2)


def solve_lk_system(Mxx: np.ndarray, Mxy: np.ndarray, Myy: np.ndarray,
                    ATb_x: np.ndarray, ATb_y: np.ndarray):
    """
    Risolve le equazioni normali  M·v = Aᵀb  →  v̂ = M⁻¹·Aᵀb = (AᵀA)⁻¹Aᵀb,
    con l'inversa esplicita di M:
        M⁻¹ = 1/det · |  Myy  −Mxy |      det = Mxx·Myy − Mxy²
                      | −Mxy   Mxx |
    Se rank(A) < 2 (det ≈ 0) M non è invertibile e la soluzione è nulla.

    Parametri
    ---------
    Mxx, Mxy, Myy : elementi di M, shape (N,)
    ATb_x, ATb_y  : componenti di Aᵀb, shape (N,)

    Restituisce
    -----------
    u, v : soluzione per ogni punto [pixel], shape (N,)
    """
    det = Mxx * Myy - Mxy ** 2
    det = np.where(np.abs(det) > 1e-12, det, np.inf)
    u = """[...]"""
    v = """[...]"""
    return u, v


# ── Tracciamento Lucas-Kanade ────────────────────────────────────────────────

def compute_flow(old_gray: np.ndarray, new_gray: np.ndarray,
                 p0: np.ndarray, params: dict,
                 min_eig: float = 1e-4):
    """
    Calcola il flusso LK da old_gray a new_gray per i punti p0.

    In una finestra win×win attorno a ogni punto si assume il flusso
    v = (u, v) costante: il vincolo di luminosità costante
    Ex,i·u + Ey,i·v + Et,i = 0 di ogni pixel i dà il sistema sovradeterminato
    A·v ≈ b, risolto ai minimi quadrati:  v̂ = (AᵀA)⁻¹Aᵀb.
    Soluzione a passo singolo: valida per spostamenti piccoli (~1 pixel/frame).

    Parametri
    ---------
    old_gray, new_gray : frame grayscale uint8
    p0      : punti da tracciare, shape (N,1,2) float32
    params  : dizionario con chiave win_size
    min_eig : soglia τ / win² su λmin(M) sotto cui un punto non è tracciabile

    Restituisce
    -----------
    good_new : punti nuovi trovati, shape (M,2)
    good_old : punti vecchi corrispondenti, shape (M,2)
    u_list   : spostamento x per ogni punto [pixel/frame]
    v_list   : spostamento y per ogni punto [pixel/frame]
    """
    win = params["win_size"]
    E0 = old_gray.astype(np.float64) / 255.0
    E1 = new_gray.astype(np.float64) / 255.0
    points = p0.reshape(-1, 2).astype(np.float64)

    # Derivate nei pixel delle finestre (righe = punti, colonne = pixel i)
    Ex, Ey = """[...]"""(E0)
    X, Y = window_coordinates("""[...]""")
    Ex_win = bilinear_interp(Ex, X, Y)
    Ey_win = """[...]"""
    Et_win = """[...]"""    # Et,i = E1 − E0

    # Equazioni normali  M·v = Aᵀb,  con Aᵀb = −[Σ Ex,i·Et,i,  Σ Ey,i·Et,i]
    Mxx, Mxy, Myy = compute_structure_tensor("""[...]""")
    ATb_x = -(Ex_win * Et_win).sum(axis=1)
    ATb_y = """[...]"""
    u, v = solve_lk_system("""[...]""")

    # Punto valido se λmin(M) > τ (τ = min_eig·win²) e dentro l'immagine
    new = points + np.stack([u, v], axis=1)
    H, W = old_gray.shape
    st = (("""[...]""") &
          (new[:, 0] >= 0) & (new[:, 0] <= W - 1) &
          (new[:, 1] >= 0) & (new[:, 1] <= H - 1))

    good_new = new[st].astype(np.float32)
    good_old = points[st].astype(np.float32)
    u_list = (good_new[:, 0] - good_old[:, 0]).tolist()
    v_list = (good_new[:, 1] - good_old[:, 1]).tolist()
    return good_new, good_old, u_list, v_list


# ── Disegno tracce e frecce ──────────────────────────────────────────────────

def draw_tracks(frame: np.ndarray,
                good_new: np.ndarray, good_old: np.ndarray,
                track_mask: np.ndarray,
                colors: np.ndarray) -> np.ndarray:
    """
    Disegna frecce dal vecchio al nuovo punto e aggiorna
    la maschera delle traiettorie accumulate.

    Parametri
    ---------
    frame      : frame BGR corrente
    good_new   : punti nuovi, shape (M,2)
    good_old   : punti vecchi, shape (M,2)
    track_mask : immagine BGR su cui accumulare le traiettorie (modificata in-place)
    colors     : array (K,3) di colori BGR

    Restituisce
    -----------
    out : frame con frecce e cerchi sovrapposti
    """
    out = frame.copy()
    for i, (new, old) in enumerate(zip(good_new, good_old)):
        a, b = new.ravel()
        c, d = old.ravel()
        color = colors[i % len(colors)].tolist()
        cv.arrowedLine(out,
                       (int(c), int(d)), (int(a), int(b)),
                       color, 2, tipLength=0.4)
        cv.line(track_mask,
                (int(c), int(d)), (int(a), int(b)),
                color, 1)
        cv.circle(out, (int(a), int(b)), 4, color, -1)
    return cv.add(out, track_mask)


# ── Parametri di default ─────────────────────────────────────────────────────

DEFAULT_PARAMS = {
    "max_corners"   : 120,
    "quality_level" : 0.3,
    "min_distance"  : 7,
    "block_size"    : 7,
    "win_size"      : 15,
}

KEYBINDS = """
  [LK]  +/-  → qualityLevel ±0.05
  [LK]  w/s  → winSize ±2
  [LK]  c/v  → maxCorners ±20
  [LK]  r    → reset corner e traiettorie
"""
