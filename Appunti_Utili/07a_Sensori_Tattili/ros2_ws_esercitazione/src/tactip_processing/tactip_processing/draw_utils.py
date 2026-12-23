"""
draw_utils.py
─────────────
Funzioni di disegno e visualizzazione condivise tra i due approcci.
"""

import numpy as np
import cv2 as cv


# ── Testo ────────────────────────────────────────────────────────────────────

def overlay_text(img: np.ndarray, lines: list, origin=(10, 25), scale=0.50):
    """Testo nero sovrapposto all'immagine (le mappe di divergenza hanno sfondo bianco)."""
    x0, y0 = origin
    for i, line in enumerate(lines):
        y = y0 + i * 20
        cv.putText(img, line, (x0, y),
                   cv.FONT_HERSHEY_SIMPLEX, scale, (0, 0, 0), 1, cv.LINE_AA)


# ── Frecce flusso denso (Horn-Schunck) ──────────────────────────────────────

def draw_flow_arrows(frame_bgr: np.ndarray,
                     u: np.ndarray, v: np.ndarray,
                     step: int = 32, scale: float = 8.0) -> np.ndarray:
    """
    Sovrappone frecce del campo di flusso denso al frame BGR.
    Ogni freccia è colorata in HSV in base alla magnitudine.
    """
    out = frame_bgr.copy()
    H, W = u.shape
    for y in range(step // 2, H, step):
        for x in range(step // 2, W, step):
            dx = int(u[y, x] * scale)
            dy = int(v[y, x] * scale)
            if abs(dx) + abs(dy) < 1:
                continue
            mag = np.hypot(u[y, x], v[y, x])
            hue = int(np.clip(180 - mag * 15, 0, 179))
            color_hsv = np.uint8([[[hue, 220, 220]]])
            color_bgr = cv.cvtColor(color_hsv, cv.COLOR_HSV2BGR)[0, 0].tolist()
            cv.arrowedLine(out,
                           (x, y), (x + dx, y + dy),
                           color_bgr, 2, tipLength=0.4)
    return out


# ── Mappa magnitudine denso ──────────────────────────────────────────────────

def draw_dense_magnitude(u: np.ndarray, v: np.ndarray,
                          cmap: int = cv.COLORMAP_HOT) -> np.ndarray:
    """Mappa a colori della magnitudine del flusso denso."""
    magnitude = np.hypot(u, v)
    mn, mx = magnitude.min(), magnitude.max()
    if mx - mn < 1e-9:
        normalized = np.zeros_like(magnitude, dtype=np.uint8)
    else:
        normalized = ((magnitude - mn) / (mx - mn) * 255).astype(np.uint8)
    return cv.applyColorMap(normalized, cmap)


# ── Mappa divergenza (fondo bianco, rosso/blu) ───────────────────────────────

def draw_divergence_map(divergence: np.ndarray,
                         div_range: float = 2.0) -> np.ndarray:
    """
    Mappa divergenza su fondo bianco.
    Rosso  = espansione  (∇·F > 0)
    Blu    = compressione (∇·F < 0)
    Bianco = zona ferma  (∇·F ≈ 0)
    Gamma 0.5 per rendere visibili anche i valori piccoli.
    """
    H, W = divergence.shape
    pos = np.power(np.clip( divergence, 0, div_range) / div_range, 0.5)
    neg = np.power(np.clip(-divergence, 0, div_range) / div_range, 0.5)
    img = np.full((H, W, 3), 255, dtype=np.uint8)
    img[:, :, 1] = np.clip(img[:, :, 1] - pos * 255, 0, 255).astype(np.uint8)
    img[:, :, 0] = np.clip(img[:, :, 0] - pos * 255, 0, 255).astype(np.uint8)
    img[:, :, 1] = np.clip(img[:, :, 1] - neg * 255, 0, 255).astype(np.uint8)
    img[:, :, 2] = np.clip(img[:, :, 2] - neg * 255, 0, 255).astype(np.uint8)
    return img


# ── Mappa magnitudine sparse (Lucas-Kanade) ──────────────────────────────────

def draw_sparse_magnitude(u_list: list, v_list: list,
                           pts: list, shape: tuple) -> np.ndarray:
    """
    Cerchi colorati per ogni punto tracciato.
    Blu=lento, rosso=veloce (HSV).
    """
    H, W = shape
    img = np.zeros((H, W, 3), dtype=np.uint8)
    for pt, dx, dy in zip(pts, u_list, v_list):
        x, y = int(pt[0, 0, 0]), int(pt[0, 0, 1])
        mag = np.hypot(dx, dy)
        hue = int(np.clip(180 - mag * 15, 0, 179))
        color_hsv = np.uint8([[[hue, 230, 230]]])
        color_bgr = cv.cvtColor(color_hsv, cv.COLOR_HSV2BGR)[0, 0].tolist()
        radius = max(3, int(mag * 2))
        cv.circle(img, (x, y), radius, color_bgr, -1)
    return img


def draw_sparse_divergence(div_values: np.ndarray, pts: np.ndarray,
                           shape: tuple, radius: int = 8,
                           div_range: float = 0.05) -> np.ndarray:
    """
    Divergenza locale sparse su fondo bianco: un quadrato per ogni punto
    tracciato, colorato in base alla divergenza già calcolata
    (lucas_kanade.compute_divergence).
    Rosso = espansione (div > 0), Blu = compressione (div < 0).
    Gamma 0.5 per rendere visibili anche i valori piccoli (come draw_divergence_map).

    Parametri
    ---------
    div_values : divergenza locale per ogni punto, shape (N,) [1/frame]
    pts        : posizioni dei punti (x, y), shape (N, 2)
    shape      : (H, W) dell'immagine di output
    radius     : semi-lato del quadrato disegnato per ogni punto [pixel]
    div_range  : |div| che satura il colore [1/frame]
    """
    H, W = shape
    img = np.full((H, W, 3), 255, dtype=np.uint8)
    for (x, y), div_val in zip(pts, div_values):
        x, y = int(x), int(y)
        intensity = int(np.clip(np.sqrt(abs(div_val) / div_range), 0, 1) * 255)
        # BGR: rosso = tolgo blu e verde, blu = tolgo verde e rosso
        if div_val > 0:
            sub = np.array([intensity, intensity, 0], dtype=np.int32)
        else:
            sub = np.array([0, intensity, intensity], dtype=np.int32)
        x1, x2 = max(0, x - radius), min(W, x + radius)
        y1, y2 = max(0, y - radius), min(H, y + radius)
        img[y1:y2, x1:x2] = np.clip(
            img[y1:y2, x1:x2].astype(np.int32) - sub, 0, 255
        ).astype(np.uint8)
    return img


# ── Finestre ─────────────────────────────────────────────────────────────────

def setup_windows(names: list, win_w: int, win_h: int, margin: int = 6):
    """
    Crea e posiziona le finestre OpenCV affiancate orizzontalmente.
    """
    for i, name in enumerate(names):
        cv.namedWindow(name, cv.WINDOW_NORMAL)
        cv.resizeWindow(name, win_w, win_h)
        cv.moveWindow(name, i * (win_w + margin), 0)
