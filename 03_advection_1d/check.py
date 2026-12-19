"""Verify the advection schemes after one trip round the channel."""
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "common"))
from check_utils import check, finish, plt, save  # noqa: E402

names = ["FTCS", "Upwind", "Lax-Friedrichs", "Leapfrog", "Lax-Wendroff"]
d = np.loadtxt(os.path.join(HERE, "output", "advection_cfl0.50.txt"))
d9 = np.loadtxt(os.path.join(HERE, "output", "advection_cfl0.90.txt"))
d11 = np.loadtxt(os.path.join(HERE, "output", "advection_cfl1.10.txt"))
x, exact = d[:, 0], d[:, 1]
mass0 = exact.sum()

print("03 advection 1d")
rms = {n: np.sqrt(np.mean((d[:, i + 2] - exact) ** 2)) for i, n in enumerate(names)}
for i, n in enumerate(names[1:], start=1):
    check(f"{n} conserves mass", abs(d[:, i + 2].sum() - mass0) < 1e-6 * mass0)
check("FTCS is unstable (amplitude grows)", np.ptp(d[:, 2]) > np.ptp(exact),
      f"range {np.ptp(exact):.2f} -> {np.ptp(d[:, 2]):.2f}")
check("upwind is stable but damps the peak", d[:, 3].max() < exact.max() - 0.5,
      f"peak {exact.max():.2f} -> {d[:, 3].max():.2f}")
check("Lax-Wendroff is more accurate than upwind", rms["Lax-Wendroff"] < 0.5 * rms["Upwind"],
      f"rms {rms['Lax-Wendroff']:.3f} vs {rms['Upwind']:.3f}")
check("upwind error shrinks as CFL -> 1",
      np.sqrt(np.mean((d9[:, 3] - exact) ** 2)) < rms["Upwind"])
check("upwind grows for CFL > 1 (monotone schemes cannot overshoot)", np.ptp(d11[:, 3]) > 1.2 * np.ptp(exact),
      f"range {np.ptp(exact):.2f} -> {np.ptp(d11[:, 3]):.2f}")

fig, axs = plt.subplots(1, 2, figsize=(10, 3.6), sharey=False)
axs[0].plot(x, exact, "k", lw=2.5, label="Exact")
for i, n in enumerate(names[1:], start=1):
    axs[0].plot(x, d[:, i + 2], lw=1.3, label=f"{n} (rms {rms[n]:.3f})")
axs[0].set(xlabel="x (m)", ylabel="C", title="After one trip round the channel, CFL = 0.5",
           xlim=(350, 750))
axs[0].legend(fontsize=8, loc="upper left")
axs[1].plot(x, exact, "k", lw=2.5, label="Exact")
axs[1].plot(x, d[:, 2], color="C3", lw=1.3, label="FTCS, CFL = 0.5")
axs[1].set(xlabel="x (m)", title="FTCS grows without bound")
axs[1].legend(fontsize=8)
save(fig, HERE, "advection_1d.png")
finish()
