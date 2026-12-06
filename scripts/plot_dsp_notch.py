from pathlib import Path

import matplotlib
import numpy as np
from scipy import signal

matplotlib.use("Agg")
import matplotlib.pyplot as plt


def main():
    """Plot the one-pass filter response from DSP Lab 7, Exercise 9."""
    sampling_rate_hz = 360
    notch_hz = 50
    quality_factor = 6  # Selected by the notebook's RMSE sweep.
    numerator, denominator = signal.iirnotch(
        notch_hz, Q=quality_factor, fs=sampling_rate_hz
    )
    frequency, response = signal.freqz(
        numerator, denominator, worN=8192, fs=sampling_rate_hz
    )
    magnitude_db = 20 * np.log10(np.maximum(np.abs(response), 1e-6))

    figure, axes = plt.subplots(figsize=(7, 3.6), layout="constrained")
    axes.plot(frequency, magnitude_db, color="#1d4ed8", linewidth=2)
    axes.axvline(notch_hz, color="#64748b", linewidth=1, linestyle=":")
    axes.set(
        title="50 Hz notch filter, Q = 6",
        xlabel="Frequency (Hz)",
        ylabel="Magnitude (dB)",
        xlim=(0, 100),
        ylim=(-65, 5),
    )
    axes.grid(color="#e2e8f0")
    axes.set_axisbelow(True)
    output = Path(__file__).resolve().parents[1] / "assets" / "dsp-notch-response.png"
    figure.savefig(output, dpi=160)
    plt.close(figure)


if __name__ == "__main__":
    main()
