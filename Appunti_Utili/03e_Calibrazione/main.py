""" python script implementing the calibration of the F/T sensor (along z axis)
 The students will have to implement the  following steps:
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
from ati_driver.ati_driver import ATINetFTSensor


DATA = Path(__file__).resolve().parent / "data"
DATASET_FIT = DATA / "dataset_pesi.csv"          # samples used for the fit
DATASET_VALIDATION = DATA / "dataset_pesi_valid.csv"  # unseen samples for the validation

IP = "172.16.0.79"
# Usage of the real sensor:
# sensor = ATINetFTSensor(address = IP, torque_unit= "Nmm")
# with sensor:
#   wrench = sensor.read() 
#   fz = wrench.force[2]

def example():
    # load di un dataset da un file csv
    df = pd.read_csv("path/al/dataset.csv", sep=",", skipinitialspace=True)
    column = df["column_name"]

    # convert into numerical array
    y = column.to_numpy(dtype=float).reshape(-1,1)  # column vector
    
    # handle vector operation    
    ytimes2plus1 = y*2 + 1              # operation elem by elem
    a = y.transpose() @ ytimes2plus1    # vector operation
    A = y @ ytimes2plus1.transpose()
    print(a)
    print(A)

    x = np.arange(-1, 1,0.1)                       # array from -1, to 1 (exclded), with step 0.1
    x = np.linspace(-1, 1, ytimes2plus1.shape[0])     # array from -1, to 1 (exclded), with n elem

    # create a plot
    plt.figure(figsize=(12, 5))
    plt.plot(x, ytimes2plus1, "o", label="samples")      # plot(x, y): x on the horizontal axis
    plt.plot(x, 0.5 * x, "r-", label="line")  # second line, same axes
    plt.xlabel("x_label")
    plt.ylabel("y_label")
    plt.xlim([-1, 1])
    plt.ylim([-2, 2])
    plt.grid(True)
    plt.legend()
    plt.show()                # blocks until the window is closed




# ---------------------------------------------------------------------- #
# 1) Load of the prepared dataset
# ---------------------------------------------------------------------- #
def load_dataset(path: Path) -> pd.DataFrame:
    """Read the csv file at `path` and return it as a DataFrame.

    Check the header of the file: separator, column names and units.
    """
    # TODO
    raise NotImplementedError


def get_measures(df: pd.DataFrame) -> tuple[np.ndarray, np.ndarray]:
    """Extract from the dataset the two quantities to calibrate.

    Returns:
        x: sensor reading [counts]
        y: reference force [N]
    """
    # TODO
    raise NotImplementedError


def plot_measures(ax: plt.Axes, x: np.ndarray, y: np.ndarray, label: str = "samples") -> None:
    """Scatter plot of the samples on the (counts, reference newton) chart."""
    # TODO
    raise NotImplementedError


# ---------------------------------------------------------------------- #
# 2) Fitting using Least Squares: y = a0 + a1 x
# ---------------------------------------------------------------------- #
def least_squares_fit(x: np.ndarray, y: np.ndarray) -> tuple[float, float]:
    """Fit the linear model y = a0 + a1 x with Least Squares.

    Returns:
        a0: offset [N]
        a1: sensitivity [N/count]
    """
    # TODO
    raise NotImplementedError


def predict(x: np.ndarray, a0: float, a1: float) -> np.ndarray:
    """Evaluate the fitted model on the readings `x`."""
    # TODO
    raise NotImplementedError


def r_squared(y: np.ndarray, y_hat: np.ndarray) -> float:
    """Coefficient of determination R^2 between measures `y` and model `y_hat`."""
    # TODO
    raise NotImplementedError


def report_fit_metrics(y: np.ndarray, y_hat: np.ndarray, a0: float, a1: float) -> None:
    """Print the fitted parameters, R^2 and the residuals y - y_hat."""
    # TODO
    raise NotImplementedError


def plot_fit(ax: plt.Axes, x: np.ndarray, a0: float, a1: float) -> None:
    """Plot the fitted line on the (counts, reference newton) chart."""
    # TODO
    raise NotImplementedError


# ---------------------------------------------------------------------- #
# 3) Validation with unseen samples
# ---------------------------------------------------------------------- #
def validation_metrics(y_val: np.ndarray, y_hat: np.ndarray) -> dict[str, float]:
    """Errors of the model on samples not used in the fit.

    Returns:
        {"mean_error": ..., "rmse": ..., "max_error": ...}, all in [N]
    """
    # TODO
    raise NotImplementedError


def report_validation_metrics(metrics: dict[str, float]) -> None:
    """Print the validation metrics."""
    # TODO
    raise NotImplementedError


def plot_validation(ax: plt.Axes, x_val: np.ndarray, y_val: np.ndarray, a0: float, a1: float) -> None:
    """Plot the validation samples and the model on the (counts, reference newton) chart."""
    # TODO
    raise NotImplementedError



def main() -> None:
    # 1) load the dataset and plot the samples
    # TODO

    # 2) fit, report the metrics and plot the fit
    # TODO

    # 3) validate on unseen samples and plot the validation
    # TODO

    plt.show()


if __name__ == "__main__":
    main()
