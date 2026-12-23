"""
draw_utils.py
─────────────
Funzioni di disegno e visualizzazione condivise tra i due approcci.
"""

import numpy as np
import cv2 as cv


# ── Testo ────────────────────────────────────────────────────────────────────

def overlay_text(img: np.ndarray, lines: list, origin=(10, 25), scale=0.50):
    """Testo bianco con ombra nera sovrapposto all'immagine."""
    x0, y0 = origin
    for i, line in enumerate(lines):
        y = y0 + i * 20
        cv.putText(img, line, (x0 + 1, y + 1),
                   cv.FONT_HERSHEY_SIMPLEX, scale, (0, 0, 0), 2)
        cv.putText(img, line, (x0, y),
                   cv.FONT_HERSHEY_SIMPLEX, scale, (255, 255, 255), 1)


# ── Frecce flusso denso (Horn-Schunck) ──────────────────────────────────────

def draw_flow_arrows(frame_bgr: np.ndarray,
                     u: np.ndarray, v: np.ndarray,
                     step: int = 32, scale: float = 8.0) -> np.ndarray:
    """
    Sovrappone frecce del campo di flusso denso al frame BGR.
    Ogni freccia è colorata in HSV in base alla magnitudine.
    """
    out = frame_bgr.copy()
    H, W = """[...]"""
    for y in range(step // 2, H, step):
        for x in range(step // 2, W, step):
            dx = int(u[y, x] * scale)
            dy = """[...]"""
            if abs(dx) + abs(dy) < 1:
                continue
            mag = np.hypot(u[y, x], v[y, x])
            hue = int(np.clip(180 - mag * 15, 0, 179))
            color_hsv = np.uint8([[[hue, 220, 220]]])
            color_bgr = cv.cvtColor(color_hsv, cv.COLOR_HSV2BGR)[0, 0].tolist()
            cv.arrowedLine("""[...]""")
    return out


# ── Finestre ─────────────────────────────────────────────────────────────────

def setup_windows(names: list, win_w: int, win_h: int, margin: int = 6):
    """
    Crea e posiziona le finestre OpenCV affiancate orizzontalmente.
    """
    for i, name in enumerate(names):
        cv.namedWindow(name, cv.WINDOW_NORMAL)
        cv.resizeWindow(name, win_w, win_h)
        cv.moveWindow(name, i * (win_w + margin), 0)
