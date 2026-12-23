"""
main.py — Demo interattiva flusso ottico
─────────────────────────────────────────
Lancia uno dei due approcci a scelta e permette di variare
i parametri in tempo reale durante la riproduzione.

Uso:
    python main.py <video> --method hs         # Horn-Schunck
    python main.py <video> --method lk         # Lucas-Kanade
    python main.py <video> --method hs --alpha 0.3 --iterations 30
    python main.py <video> --method lk --quality_level 0.1 --max_corners 200
    python main.py <video> --method lk --lk_impl scratch   # LK implementato da zero
    python main.py <video> --method lk --lk_impl scratch --lk_iterations 1   # LK a passo singolo (slide)

Tasti comuni (entrambi i metodi):
    ESC  — esci
    p    — pausa / riprendi
    h    — mostra/nascondi help in console

Tasti Horn-Schunck:
    +/-  — alpha ±0.1
    i/d  — iterazioni ±10

Tasti Lucas-Kanade:
    +/-  — qualityLevel ±0.05
    w/s  — winSize ±2
    c/v  — maxCorners ±20
    m/n  — maxLevel ±1
    r    — reset corner e traiettorie
"""

import sys
import argparse
import numpy as np
import cv2 as cv

import horn_schunck as hs
import lucas_kanade as lk
import draw_utils   as du


# ════════════════════════════════════════════════════════════════
# CLI
# ════════════════════════════════════════════════════════════════

parser = argparse.ArgumentParser(
    description="Demo interattiva flusso ottico: Horn-Schunck vs Lucas-Kanade"
)
parser.add_argument("video",  type=str, help="percorso del file video")
parser.add_argument("--method", choices=["hs", "lk"], default="lk",
                    help="approccio: 'hs' = Horn-Schunck, 'lk' = Lucas-Kanade (default: lk)")

# Parametri Horn-Schunck
parser.add_argument("--alpha",      type=float, default=hs.DEFAULT_PARAMS["alpha"])
parser.add_argument("--iterations", type=int,   default=hs.DEFAULT_PARAMS["iterations"])

# Parametri Lucas-Kanade
parser.add_argument("--max_corners",   type=int,   default=lk.DEFAULT_PARAMS["max_corners"])
parser.add_argument("--quality_level", type=float, default=lk.DEFAULT_PARAMS["quality_level"])
parser.add_argument("--min_distance",  type=int,   default=lk.DEFAULT_PARAMS["min_distance"])
parser.add_argument("--block_size",    type=int,   default=lk.DEFAULT_PARAMS["block_size"])
parser.add_argument("--win_size",      type=int,   default=lk.DEFAULT_PARAMS["win_size"])
parser.add_argument("--max_level",     type=int,   default=lk.DEFAULT_PARAMS["max_level"])
parser.add_argument("--lk_impl", choices=["cv2", "scratch"], default="cv2",
                    help="implementazione LK: 'cv2' = cv.calcOpticalFlowPyrLK, 'scratch' = da zero con numpy (default: cv2)")
parser.add_argument("--lk_iterations", type=int, default=lk.DEFAULT_PARAMS["iterations"],
                    help="iterazioni massime del LK da zero; 1 = passo singolo delle slide (solo --lk_impl scratch)")

# Visualizzazione
parser.add_argument("--win_w", type=int, default=580, help="larghezza finestra px")
parser.add_argument("--win_h", type=int, default=360, help="altezza finestra px")
parser.add_argument("--div_range", type=float, default=2.0,
                    help="range fisso divergenza [-div_range, +div_range]")
parser.add_argument("--arrow_step",  type=int,   default=32)
parser.add_argument("--arrow_scale", type=float, default=18.0)

args = parser.parse_args()

WIN_W = args.win_w
WIN_H = args.win_h


# ════════════════════════════════════════════════════════════════
# Stato parametri (mutabili a runtime)
# ════════════════════════════════════════════════════════════════

# Horn-Schunck
hs_params = {
    "alpha"      : args.alpha,
    "iterations" : args.iterations,
}

# Lucas-Kanade
lk_params = {
    "max_corners"   : args.max_corners,
    "quality_level" : args.quality_level,
    "min_distance"  : args.min_distance,
    "block_size"    : args.block_size,
    "win_size"      : args.win_size,
    "max_level"     : args.max_level,
    "iterations"    : args.lk_iterations,
}

lk_flow = lk.compute_flow_scratch if args.lk_impl == "scratch" else lk.compute_flow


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
if args.method == "lk" and args.lk_impl == "scratch":
    METHOD_LABEL += " (scratch)"

WIN_FLOW = f"[{METHOD_LABEL}] Flow"
WIN_MAG  = f"[{METHOD_LABEL}] Magnitude"
WIN_DIV  = f"[{METHOD_LABEL}] Divergence"

du.setup_windows([WIN_FLOW, WIN_MAG, WIN_DIV], WIN_W, WIN_H)


# ════════════════════════════════════════════════════════════════
# Stato iniziale per ogni metodo
# ════════════════════════════════════════════════════════════════

# Horn-Schunck
old_gray_f64 = cv.cvtColor(old_frame, cv.COLOR_BGR2GRAY).astype(np.float64) / 255.0
u_prev = np.zeros((WIN_H, WIN_W), dtype=np.float64)
v_prev = np.zeros((WIN_H, WIN_W), dtype=np.float64)

# Lucas-Kanade
np.random.seed(42)
COLORS    = np.random.randint(0, 255, (500, 3))
old_gray_u8  = cv.cvtColor(old_frame, cv.COLOR_BGR2GRAY)
p0           = lk.detect_corners(old_gray_u8, lk_params)
track_mask   = np.zeros_like(old_frame)

paused    = False
frame_num = 0


# ════════════════════════════════════════════════════════════════
# Help
# ════════════════════════════════════════════════════════════════

def print_help():
    print("\n" + "=" * 55)
    print(f"  Metodo attivo: {METHOD_LABEL}")
    print("=" * 55)
    print("  ESC → esci          p → pausa/riprendi")
    print("  h   → questo help")
    if args.method == "hs":
        print("  +/- → alpha ±0.1")
        print("  i/d → iterazioni ±10")
        print(f"\n  alpha      = {hs_params['alpha']:.2f}")
        print(f"  iterations = {hs_params['iterations']}")
    else:
        print("  +/- → qualityLevel ±0.05")
        print("  w/s → winSize ±2")
        print("  c/v → maxCorners ±20")
        print("  m/n → maxLevel ±1")
        print("  r   → reset corner e traiettorie")
        print(f"\n  qualityLevel = {lk_params['quality_level']:.2f}")
        print(f"  maxCorners   = {lk_params['max_corners']}")
        print(f"  winSize      = {lk_params['win_size']}")
        print(f"  maxLevel     = {lk_params['max_level']}")
    print("=" * 55 + "\n")

print_help()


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
                alpha      = hs_params["alpha"],
                iterations = hs_params["iterations"],
                u_init     = u_prev,
                v_init     = v_prev,
            )
            divergence = hs.compute_divergence(u, v)

            # Finestra 1: flusso + frecce
            flow_vis = du.draw_flow_arrows(frame, u, v,
                                           step=args.arrow_step,
                                           scale=args.arrow_scale)
            du.overlay_text(flow_vis, [
                f"Frame: {frame_num}",
                f"alpha: {hs_params['alpha']:.2f}  iter: {hs_params['iterations']}",
                f"|F| max: {np.hypot(u,v).max():.2f} px/f",
            ])

            # Finestra 2: magnitudine
            mag_vis = du.draw_dense_magnitude(u, v)
            du.overlay_text(mag_vis, ["Magnitudine |F|",
                                      f"max: {np.hypot(u,v).max():.2f} px/f"])

            # Finestra 3: divergenza
            div_vis = du.draw_divergence_map(divergence, div_range=args.div_range)
            du.overlay_text(div_vis, [
                "Divergenza ∇·(u,v)",
                f"min:{divergence.min():.3f}  max:{divergence.max():.3f}",
            ])

            # Aggiorna stato
            old_gray_f64 = frame_gray_f64.copy()
            u_prev, v_prev = u.copy(), v.copy()

        # ── LUCAS-KANADE ─────────────────────────────────────────────────
        else:
            frame_gray_u8 = cv.cvtColor(frame, cv.COLOR_BGR2GRAY)

            if p0 is None or len(p0) == 0:
                p0 = lk.detect_corners(old_gray_u8, lk_params)

            good_new, good_old, u_list, v_list = [], [], [], []

            if p0 is not None and len(p0) > 0:
                good_new, good_old, u_list, v_list = lk_flow(
                    old_gray_u8, frame_gray_u8, p0, lk_params
                )
                p0 = good_new.reshape(-1, 1, 2) if len(good_new) > 0 else None

            # Costruisci lista punti nel formato (1,1,2) per draw_utils
            pts = [pt.reshape(1, 1, 2) for pt in good_new] if len(good_new) > 0 else []

            # Finestra 1: flusso + traiettorie
            if len(good_new) > 0:
                flow_vis = lk.draw_tracks(frame, good_new, good_old,
                                          track_mask, COLORS)
            else:
                flow_vis = cv.add(frame, track_mask)

            du.overlay_text(flow_vis, [
                f"Frame: {frame_num}   Punti: {len(good_new)}",
                f"quality:{lk_params['quality_level']:.2f}  win:{lk_params['win_size']}  lv:{lk_params['max_level']}",
                f"corners:{lk_params['max_corners']}",
            ])

            # Finestra 2: magnitudine
            mag_vis = du.draw_sparse_magnitude(u_list, v_list, pts,
                                               (WIN_H, WIN_W))
            du.overlay_text(mag_vis, ["Magnitudine |F|",
                                      "blu=lento  rosso=veloce"])

            # Finestra 3: divergenza
            div_vis = du.draw_sparse_divergence(u_list, v_list, pts,
                                                (WIN_H, WIN_W))
            du.overlay_text(div_vis, ["Divergenza locale",
                                      "rosso=espansione  blu=compressione"])

            old_gray_u8 = frame_gray_u8.copy()
            

        cv.imshow(WIN_FLOW, flow_vis)
        cv.imshow(WIN_MAG,  mag_vis)
        cv.imshow(WIN_DIV,  div_vis)

    if args.method == "hs":
        k = cv.waitKey(1) & 0xFF
    else:
        k = cv.waitKey(10) & 0xFF


    # ── Gestione tastiera ────────────────────────────────────────────────
    # k = cv.waitKey(1) & 0xFF

    if k == 27:                             # ESC
        print("[INFO] Uscita.")
        break

    elif k == ord("p"):
        paused = not paused
        print(f"[INFO] {'PAUSA' if paused else 'RIPRESA'}")

    elif k == ord("h"):
        print_help()

    # ── Tasti Horn-Schunck ───────────────────────────────────────────────
    elif args.method == "hs":
        if k in (ord("+"), ord("=")):
            hs_params["alpha"] = round(hs_params["alpha"] + 0.1, 2)
            print(f"[HS] alpha → {hs_params['alpha']:.2f}")
        elif k == ord("-"):
            hs_params["alpha"] = round(max(0.01, hs_params["alpha"] - 0.1), 2)
            print(f"[HS] alpha → {hs_params['alpha']:.2f}")
        elif k == ord("i"):
            hs_params["iterations"] += 10
            print(f"[HS] iterazioni → {hs_params['iterations']}")
        elif k == ord("d"):
            hs_params["iterations"] = max(1, hs_params["iterations"] - 10)
            print(f"[HS] iterazioni → {hs_params['iterations']}")

    # ── Tasti Lucas-Kanade ───────────────────────────────────────────────
    elif args.method == "lk":
        if k in (ord("+"), ord("=")):
            lk_params["quality_level"] = round(min(0.99, lk_params["quality_level"] + 0.05), 2)
            p0 = lk.detect_corners(old_gray_u8, lk_params)
            print(f"[LK] qualityLevel → {lk_params['quality_level']:.2f}  ({len(p0) if p0 is not None else 0} corner)")
        elif k == ord("-"):
            lk_params["quality_level"] = round(max(0.01, lk_params["quality_level"] - 0.05), 2)
            p0 = lk.detect_corners(old_gray_u8, lk_params)
            print(f"[LK] qualityLevel → {lk_params['quality_level']:.2f}  ({len(p0) if p0 is not None else 0} corner)")
        elif k == ord("w"):
            lk_params["win_size"] = min(31, lk_params["win_size"] + 2)
            print(f"[LK] winSize → {lk_params['win_size']}")
        elif k == ord("s"):
            lk_params["win_size"] = max(3, lk_params["win_size"] - 2)
            print(f"[LK] winSize → {lk_params['win_size']}")
        elif k == ord("c"):
            lk_params["max_corners"] += 20
            p0 = lk.detect_corners(old_gray_u8, lk_params)
            print(f"[LK] maxCorners → {lk_params['max_corners']}  ({len(p0) if p0 is not None else 0} corner)")
        elif k == ord("v"):
            lk_params["max_corners"] = max(10, lk_params["max_corners"] - 20)
            p0 = lk.detect_corners(old_gray_u8, lk_params)
            print(f"[LK] maxCorners → {lk_params['max_corners']}  ({len(p0) if p0 is not None else 0} corner)")
        elif k == ord("m"):
            lk_params["max_level"] = min(6, lk_params["max_level"] + 1)
            print(f"[LK] maxLevel → {lk_params['max_level']}")
        elif k == ord("n"):
            lk_params["max_level"] = max(0, lk_params["max_level"] - 1)
            print(f"[LK] maxLevel → {lk_params['max_level']}")
        elif k == ord("r"):
            track_mask[:] = 0
            p0 = lk.detect_corners(old_gray_u8, lk_params)
            print(f"[LK] Reset — {len(p0) if p0 is not None else 0} corner rilevati")

cap.release()
cv.destroyAllWindows()
