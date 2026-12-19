"""Verify wave speed, shape and stability of the shallow-water model."""
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "common"))
from check_utils import check, finish, plt, save  # noqa: E402

path = os.path.join(HERE, "output", "sw_cfl0.50.txt")
c = float(open(path).readline().split()[3])
d = np.loadtxt(path)
bad = np.loadtxt(os.path.join(HERE, "output", "sw_cfl1.19.txt"))
times = np.unique(d[:, 0])
x0, a0, s0 = 1000.0, 0.1, 50.0

print("09 shallow water 1d")
for t in times[1:]:
    s = d[d[:, 0] == t]
    x, eta = s[:, 1], s[:, 2]
    right = x > x0
    xr = x[right][np.argmax(eta[right])]
    xl = x[~right][np.argmax(eta[~right])]
    check(f"t = {t:.0f} s: crests at x0 -/+ c t", abs(xr - (x0 + c * t)) <= 10 and abs(xl - (x0 - c * t)) <= 10,
          f"{xl:.0f} and {xr:.0f} m, expected {x0 - c*t:.0f} and {x0 + c*t:.0f}")
    exact = 0.5 * a0 * (np.exp(-((x - x0 - c * t) / s0) ** 2) + np.exp(-((x - x0 + c * t) / s0) ** 2))
    check(f"t = {t:.0f} s: shape matches d'Alembert solution", np.max(np.abs(eta - exact)) < 0.05 * a0,
          f"max error {100*np.max(np.abs(eta - exact))/a0:.1f}% of initial height")
s0d, s1d = d[d[:, 0] == 0], d[d[:, 0] == times[-1]]
check("volume conserved", abs(s1d[:, 2].sum() - s0d[:, 2].sum()) < 1e-6)
b = bad[bad[:, 0] == bad[:, 0].max()]
check("CFL > 1 is unstable", np.abs(b[:, 2]).max() > 10 * a0, f"max |eta| {np.abs(b[:, 2]).max():.1e} m")

fig, ax = plt.subplots(figsize=(9, 3.6))
for k, t in enumerate(times):
    s = d[d[:, 0] == t]
    ax.plot(s[:, 1], s[:, 2] + 0.0, color=f"C{k}", lw=1.4, label=f"t = {t:.0f} s")
    ex = 0.5 * a0 * (np.exp(-((s[:, 1] - x0 - c * t) / s0) ** 2) + np.exp(-((s[:, 1] - x0 + c * t) / s0) ** 2)) if t > 0 else a0 * np.exp(-((s[:, 1] - x0) / s0) ** 2)
    ax.plot(s[:, 1], ex, "k:", lw=0.8)
ax.set(xlabel="x (m)", ylabel=r"$\eta$ (m)", title=f"Gravity waves in 10 m of water, c = {c:.2f} m/s (dotted: exact)")
ax.legend(fontsize=8)
save(fig, HERE, "shallow_water_1d.png")
finish()
