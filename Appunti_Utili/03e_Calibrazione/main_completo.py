""" python script implementing the calibration of the F/T sensor (along z axis)
 EXAMPLE of main.py
 1) Load of the prepared dataset:
    * Plot of the sampled measure on the chart (counts, reference newton)

 2) Fitting using Least Squares:
    * Fit values ( y = a0 + a1 x),
    * Report metrics, R^2, residuals
    * plot of the fitting on the chart (counts, reference newton)

 3) Validation with unseen samples
    * validation metrics (average error, RMSE, max error)
    * plot of the validation on the chart (counts, reference newton)

"""
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
import pandas as pd


DATA = Path(__file__).resolve().parent / "data"
DATASET_FIT = DATA / "dataset_pesi.csv"          # samples used for the fit
DATASET_VALIDATION = DATA / "dataset_pesi_valid.csv"  # unseen samples for the validation

G = 9.81                  # gravity acceleration [m/s^2]
MASS_COLUMN = "massa [Kg]"
COUNT_COLUMN = "count"
LOADING_COLUMN = "salita (bool)"  # 1 = loading (masses added), 0 = unloading
LABEL_COLUMN = "label"            # name of the object, validation set only



# ---------------------------------------------------------------------- #
# 1) Load of the prepared dataset
# ---------------------------------------------------------------------- #
def load_dataset(path: Path) -> pd.DataFrame:
    """Read the csv file at `path` and return it as a DataFrame.

    Check the header of the file: separator, column names and units.
    """
    # columns separated by ","
    df = pd.read_csv(path, sep=",", skipinitialspace=True)
    return df


def get_measures(df: pd.DataFrame) -> tuple[np.ndarray, np.ndarray]:
    """Extract from the dataset the two quantities to calibrate.

    Loading and unloading samples are both used. The "forza [N]" column is the
    sensor's own (factory) conversion and is not used: we calibrate on the raw counts.

    Returns:
        x: sensor reading [counts]
        y: reference force [N]
    """
    x = df[COUNT_COLUMN].to_numpy(dtype=float)
    y = df[MASS_COLUMN].to_numpy(dtype=float) * G  # F_ref = m g
    return x, y


def plot_measures(ax: plt.Axes, x: np.ndarray, y: np.ndarray, label: str = "samples",
                  marker: str = "o") -> None:
    """Scatter plot of the samples on the (counts, reference newton) chart."""
    ax.scatter(x, y, s=20, marker=marker, label=label)
    ax.set_xlabel("sensor reading [counts]")
    ax.set_ylabel("reference force [N]")
    ax.grid(True)
    ax.legend()


# ---------------------------------------------------------------------- #
# 2) Fitting using Least Squares: y = a0 + a1 x
# ---------------------------------------------------------------------- #
def least_squares_fit(x: np.ndarray, y: np.ndarray) -> tuple[float, float]:
    """Fit the linear model y = a0 + a1 x with Least Squares.

    Returns:
        a0: offset [N]
        a1: sensitivity [N/count]
    """
    # y = H theta, H = [1 x], theta = [a0 a1]'  ->  theta = (H'H)^-1 H'y
    H = np.column_stack([np.ones_like(x), x])
    theta, *_ = np.linalg.lstsq(H, y, rcond=None)
    return float(theta[0]), float(theta[1])


def predict(x: np.ndarray, a0: float, a1: float) -> np.ndarray:
    """Evaluate the fitted model on the readings `x`."""
    return a0 + a1 * x


def r_squared(y: np.ndarray, y_hat: np.ndarray) -> float:
    """Coefficient of determination R^2 between measures `y` and model `y_hat`."""
    ss_res = np.sum((y - y_hat) ** 2)
    ss_tot = np.sum((y - np.mean(y)) ** 2)
    return float(1.0 - ss_res / ss_tot)


def report_fit_metrics(y: np.ndarray, y_hat: np.ndarray, a0: float, a1: float) -> None:
    """Print the fitted parameters, R^2 and the residuals y - y_hat."""
    residuals = y - y_hat
    print("--- Fit ---")
    print(f"a0 (offset)      = {a0:.4f} N")
    print(f"a1 (sensitivity) = {a1:.6e} N/count")
    print(f"R^2              = {r_squared(y, y_hat):.6f}")
    print(f"residuals: mean = {np.mean(residuals):.4f} N, "
          f"std = {np.std(residuals, ddof=1):.4f} N, "
          f"max |r| = {np.max(np.abs(residuals)):.4f} N")


def plot_fit(ax: plt.Axes, x: np.ndarray, a0: float, a1: float) -> None:
    """Plot the fitted line on the (counts, reference newton) chart."""
    x_line = np.linspace(np.min(x), np.max(x), 100)
    ax.plot(x_line, predict(x_line, a0, a1), "r--", label=f"fit: y = {a0:.3f} + {a1:.3e} x")
    ax.legend()


# ---------------------------------------------------------------------- #
# 3) Validation with unseen samples
# ---------------------------------------------------------------------- #
def validation_metrics(y_val: np.ndarray, y_hat: np.ndarray) -> dict[str, float]:
    """Errors of the model on samples not used in the fit.

    Returns:
        {"mean_error": ..., "rmse": ..., "max_error": ...}, all in [N]
    """
    error = y_hat - y_val
    return {
        "mean_error": float(np.mean(error)),
        "rmse": float(np.sqrt(np.mean(error ** 2))),
        "max_error": float(np.max(np.abs(error))),
    }


def report_hysteresis(df: pd.DataFrame, x: np.ndarray, a0: float, a1: float) -> None:
    """Compare loading and unloading at the same mass, in [N] through the fitted model."""
    loading = df[LOADING_COLUMN].to_numpy() == 1
    up = pd.Series(predict(x[loading], a0, a1), index=df.loc[loading, MASS_COLUMN])
    down = pd.Series(predict(x[~loading], a0, a1), index=df.loc[~loading, MASS_COLUMN])
    diff = (up - down).dropna()  # masses measured in both directions
    print("--- Hysteresis (loading - unloading) ---")
    print(f"max |diff| = {np.max(np.abs(diff)):.4f} N at m = {np.abs(diff).idxmax():.3f} kg")
    print(f"zero drift  = {diff.loc[0.0]:.4f} N (unloaded sensor, start vs end)")


def report_validation_metrics(metrics: dict[str, float]) -> None:
    """Print the validation metrics."""
    print("--- Validation ---")
    print(f"mean error = {metrics['mean_error']:.4f} N")
    print(f"RMSE       = {metrics['rmse']:.4f} N")
    print(f"max error  = {metrics['max_error']:.4f} N")


def plot_validation(ax: plt.Axes, x_val: np.ndarray, y_val: np.ndarray, a0: float, a1: float,
                    labels: list[str] | None = None) -> None:
    """Plot the validation samples and the model on the (counts, reference newton) chart."""
    plot_measures(ax, x_val, y_val, label="validation samples")
    plot_fit(ax, x_val, a0, a1)
    for xi, yi in zip(x_val, y_val):
        ax.plot([xi, xi], [yi, predict(xi, a0, a1)], "k:", linewidth=0.8)  # errors
    for xi, yi, name in zip(x_val, y_val, labels or []):
        ax.annotate(name, (xi, yi), textcoords="offset points", xytext=(5, 5), fontsize=8)




def main() -> None:
    # 1) load the dataset and plot the samples (loading and unloading apart)
    df = load_dataset(DATASET_FIT)
    x, y = get_measures(df)
    loading = df[LOADING_COLUMN].to_numpy() == 1
    fig, (ax_fit, ax_val) = plt.subplots(1, 2, figsize=(12, 5))
    ax_fit.set_title("Fit")
    plot_measures(ax_fit, x[loading], y[loading], label="loading", marker="^")
    plot_measures(ax_fit, x[~loading], y[~loading], label="unloading", marker="v")

    # 2) fit, report the metrics and plot the fit
    a0, a1 = least_squares_fit(x, y)
    report_fit_metrics(y, predict(x, a0, a1), a0, a1)
    report_hysteresis(df, x, a0, a1)
    plot_fit(ax_fit, x, a0, a1)

    # 3) validate on unseen samples and plot the validation
    df_val = load_dataset(DATASET_VALIDATION)
    x_val, y_val = get_measures(df_val)
    report_validation_metrics(validation_metrics(y_val, predict(x_val, a0, a1)))
    ax_val.set_title("Validation")
    plot_validation(ax_val, x_val, y_val, a0, a1, labels=df_val[LABEL_COLUMN].tolist())


    fig.tight_layout()
    plt.show()


if __name__ == "__main__":
    main()
