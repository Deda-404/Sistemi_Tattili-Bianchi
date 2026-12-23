# Optical Flow Demo

Struttura del progetto:

```
optical_flow_demo/
├── main.py          ← punto di ingresso, lancia hs o lk
├── horn_schunck.py  ← algoritmo H-S (flusso denso)
├── lucas_kanade.py  ← algoritmo LK (flusso sparse), anche implementato da zero
├── draw_utils.py    ← funzioni di disegno condivise
└── README.md
```

## Uso

```bash
# Lucas-Kanade (default, veloce)
python main.py video.mp4 --method lk

# Horn-Schunck (denso, più lento)
python main.py video.mp4 --method hs

# Con parametri personalizzati
python main.py video.mp4 --method hs --alpha 0.3 --iterations 20
python main.py video.mp4 --method lk --quality_level 0.1 --max_corners 200

# Lucas-Kanade implementato da zero invece di cv.calcOpticalFlowPyrLK
python main.py video.mp4 --method lk --lk_impl scratch

# ...a passo singolo, senza raffinamento iterativo (formula delle slide)
python main.py video.mp4 --method lk --lk_impl scratch --lk_iterations 1

# Finestre più piccole (laptop)
python main.py video.mp4 --method lk --win_w 420 --win_h 260
```

## Tasti — comuni

| Tasto | Effetto |
|-------|---------|
| `ESC` | Esci |
| `p`   | Pausa / riprendi |
| `h`   | Stampa help e parametri correnti in console |

## Tasti — Horn-Schunck (`--method hs`)

| Tasto | Parametro | Effetto |
|-------|-----------|---------|
| `+` / `-` | `alpha` | ±0.1 (regolarizzazione) |
| `i` / `d` | `iterations` | ±10 |

## Tasti — Lucas-Kanade (`--method lk`)

| Tasto | Parametro | Effetto |
|-------|-----------|---------|
| `+` / `-` | `qualityLevel` | ±0.05 (soglia corner) |
| `w` / `s` | `winSize` | ±2 (finestra LK) |
| `c` / `v` | `maxCorners` | ±20 |
| `m` / `n` | `maxLevel` | ±1 (livelli piramide) |
| `r`       | —           | Reset corner e traiettorie |

## Finestre (3 affiancate)

| Finestra | Horn-Schunck | Lucas-Kanade |
|----------|-------------|--------------|
| Flow | Frame + frecce campo denso | Frame + frecce + traiettorie |
| Magnitude | Heatmap magnitudine pixel | Cerchi colorati per punto |
| Divergence | Fondo bianco, rosso/blu | Fondo bianco, rosso/blu |
