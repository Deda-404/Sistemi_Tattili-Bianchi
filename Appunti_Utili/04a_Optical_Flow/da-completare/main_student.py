"""
main.py — Demo interattiva flusso ottico
─────────────────────────────────────────
Lancia uno dei due approcci a scelta:

    python main.py <video> --method hs   # Horn-Schunck
    python main.py <video> --method lk   # Lucas-Kanade

I parametri dei singoli metodi e la visualizzazione si configurano
direttamente nel blocco CONFIGURATION qui sotto.

Tasti:
    ESC  — esci
"""

import sys
import argparse
import numpy as np
import cv2 as cv

import horn_schunck as hs
import lucas_kanade as lk
import draw_utils   as du


# ════════════════════════════════════════════════════════════════
# CONFIGURATION — modifica qui i parametri prima di lanciare
# ════════════════════════════════════════════════════════════════

# ── Horn-Schunck ─────────────────────────────────────────────────────────────
HS_PARAMS = {
    "alpha"      : 0.5,   # regolarizzazione: valori più alti → campo più liscio
    "iterations" : 50,    # iterazioni del solver iterativo
}

# ── Lucas-Kanade ─────────────────────────────────────────────────────────────
LK_PARAMS = {
    "max_corners"   : 120,  # numero massimo di corner da tracciare
    "quality_level" : 0.3,  # soglia qualità Shi-Tomasi (0.0 – 1.0)
    "min_distance"  : 7,    # distanza minima tra corner [pixel]
    "block_size"    : 7,    # dimensione blocco per il calcolo dei corner
    "win_size"      : 15,   # lato finestra di ricerca LK [pixel]
}

# ── Visualizzazione ───────────────────────────────────────────────────────────
VIS_PARAMS = {
    "win_w"      : 580,   # larghezza finestra [pixel]
    "win_h"      : 360,   # altezza finestra [pixel]
    "div_range"  : 2.0,   # range fisso colormap divergenza [-div_range, +div_range]
    "arrow_step" : 32,    # passo griglia frecce HS [pixel]
    "arrow_scale": 18.0,  # fattore di scala frecce HS
}

# ═════════════════════════════════════════════════════════════════════════════


# ════════════════════════════════════════════════════════════════
# CLI — solo video e metodo
# ════════════════════════════════════════════════════════════════

parser = argparse.ArgumentParser(
    description="Demo interattiva flusso ottico: Horn-Schunck vs Lucas-Kanade"
)
parser.add_argument("video", type=str, help="percorso del file video")
parser.add_argument("--method", choices=["hs", "lk"], default="lk",
                    help="approccio: 'hs' = Horn-Schunck, 'lk' = Lucas-Kanade (default: lk)")
args = parser.parse_args()

WIN_W = VIS_PARAMS["win_w"]
WIN_H = VIS_PARAMS["win_h"]

# Copia di lavoro dei parametri (mutabili a runtime tramite tastiera)
hs_params = dict(HS_PARAMS)
lk_params = dict(LK_PARAMS)


# ════════════════════════════════════════════════════════════════
# Apertura video
# ════════════════════════════════════════════════════════════════

cap = cv.VideoCapture(args.video)
if not cap.isOpened():
    print(f"[ERRORE] Impossibile aprire: {args.video}")
    sys.exit(1)

ret, old_frame = cap.read()
if not ret:
    print("[ERRORE] Video vuoto o illeggibile.")
    sys.exit(1)

old_frame = cv.resize(old_frame, (WIN_W, WIN_H), interpolation=cv.INTER_AREA)


# ════════════════════════════════════════════════════════════════
# Setup finestre
# ════════════════════════════════════════════════════════════════

METHOD_LABEL = "Horn-Schunck" if args.method == "hs" else "Lucas-Kanade"
WIN_FLOW = f"[{METHOD_LABEL}] Flow"


# ════════════════════════════════════════════════════════════════
# Stato iniziale per ogni metodo
# ════════════════════════════════════════════════════════════════

# Horn-Schunck
old_gray_f64 = cv.cvtColor(old_frame, cv.COLOR_BGR2GRAY).astype(np.float64) / 255.0
u_prev = np.zeros((WIN_H, WIN_W), dtype=np.float64)
v_prev = np.zeros((WIN_H, WIN_W), dtype=np.float64)

# Lucas-Kanade
np.random.seed(42)
COLORS       = np.random.randint(0, 255, (500, 3))
old_gray_u8  = cv.cvtColor(old_frame, cv.COLOR_BGR2GRAY)
p0           = lk.detect_corners(old_gray_u8, lk_params)
track_mask   = np.zeros_like(old_frame)

paused    = False
frame_num = 0


# ════════════════════════════════════════════════════════════════
# Loop principale
# ════════════════════════════════════════════════════════════════

while True:
    if not paused:
        ret, frame = cap.read()
        if not ret:
            print("[INFO] Fine del video.")
            break

        frame_num += 1
        frame = cv.resize(frame, (WIN_W, WIN_H), interpolation=cv.INTER_AREA)

        # ── HORN-SCHUNCK ─────────────────────────────────────────────────
        if args.method == "hs":
            frame_gray_f64 = cv.cvtColor(frame, cv.COLOR_BGR2GRAY).astype(np.float64) / 255.0

            u, v = hs.compute_flow(
                old_gray_f64, frame_gray_f64,
                alpha      = """[...]""",
                iterations = """[...]""",
                u_init     = """[...]""",
                v_init     = """[...]""",
            )

            flow_vis = du.draw_flow_arrows()
            # Aggiorna stato
            old_gray_f64 = frame_gray_f64.copy()
            u_prev, v_prev = u.copy(), v.copy()

        # ── LUCAS-KANADE ─────────────────────────────────────────────────
        else:
            frame_gray_u8 = cv.cvtColor(frame, cv.COLOR_BGR2GRAY)

            if p0 is None or len(p0) == 0:
                p0 = """[...]"""

            good_new, good_old, u_list, v_list = [], [], [], []

            if p0 is not None and len(p0) > 0:
                good_new, good_old, u_list, v_list = """[...]"""
                p0 = good_new.reshape(-1, 1, 2) if len(good_new) > 0 else None

            # Costruisci lista punti nel formato (1,1,2) per draw_utils
            pts = [pt.reshape(1, 1, 2) for pt in good_new] if len(good_new) > 0 else []

            # Finestra 1: flusso + traiettorie
            if len(good_new) > 0:
                flow_vis = lk.draw_tracks(frame, good_new, good_old,
                                          track_mask, COLORS)
            else:
                flow_vis = cv.add(frame, track_mask)

            old_gray_u8 = frame_gray_u8.copy()

        cv.imshow(WIN_FLOW, flow_vis)

    if args.method == "hs":
        k = cv.waitKey(1) & 0xFF
    else:
        k = cv.waitKey(10) & 0xFF

    if k == 27:                             # ESC
        print("[INFO] Uscita.")
        break

cap.release()
cv.destroyAllWindows()