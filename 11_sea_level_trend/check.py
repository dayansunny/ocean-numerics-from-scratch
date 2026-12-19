"""Verify the least-squares trend and plot it."""
import glob
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "common"))
from check_utils import check, finish, plt, save  # noqa: E402


def load(path):
    meta = {}
    with open(path) as fh:
        for line in fh:
            if line.startswith("# slope"):
                meta["b"], meta["se"] = map(float, line.split(":")[1].split())
    return np.loadtxt(path), meta


print("11 sea level trend")
syn, m = load(glob.glob(os.path.join(HERE, "output", "trend_synthetic_gmsl_*.txt"))[0])
b_np = np.polyfit(syn[:, 0], syn[:, 1], 1)[0]
check("slope matches numpy.polyfit", abs(m["b"] - b_np) < 1e-4, f"{m['b']:.4f} vs {b_np:.4f} mm/yr")
check("recovers the true synthetic slope (1.5 mm/yr) within 2 standard errors",
      abs(m["b"] - 1.5) < 2 * m["se"], f"{m['b']:.3f} +/- {m['se']:.3f}")

real = glob.glob(os.path.join(HERE, "output", "trend_CSIRO*.txt"))
fig, ax = plt.subplots(figsize=(9, 3.8))
if real:
    d, mr = load(real[0])
    ax.plot(d[:, 0], d[:, 1], color="C0", lw=1.2, label="Church & White (2011) reconstruction")
    ax.plot(d[:, 0], d[:, 2], "k--", lw=1.2, label=f"OLS trend {mr['b']:.2f} $\\pm$ {mr['se']:.2f} mm/yr")
    ax.set_title(f"Global mean sea level, {d[0, 0]:.0f}-{d[-1, 0]:.0f}")
    print(f"  CSIRO reconstruction trend: {mr['b']:.2f} +/- {mr['se']:.2f} mm/yr")
else:
    ax.plot(syn[:, 0], syn[:, 1], color="C0", lw=1.2, label="Synthetic series (true slope 1.5 mm/yr)")
    ax.plot(syn[:, 0], syn[:, 2], "k--", lw=1.2, label=f"OLS trend {m['b']:.2f} $\\pm$ {m['se']:.2f} mm/yr")
    ax.set_title("Synthetic GMSL (add the CSIRO file to data/ for the real series)")
ax.set(xlabel="Year", ylabel="GMSL (mm)")
ax.legend(fontsize=8)
save(fig, HERE, "sea_level_trend_csiro.png" if real else "sea_level_trend_synthetic.png")
finish()
