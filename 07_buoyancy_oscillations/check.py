"""Verify the buoyancy oscillation against theory."""
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "common"))
from check_utils import check, finish, plt, save  # noqa: E402

path = os.path.join(HERE, "output", "buoyancy.txt")
hdr = open(path).readline().split()
zeq, N = float(hdr[5]), float(hdr[9])
d = np.loadtxt(path)
t, dt = d[:, 0], d[1, 0] - d[0, 0]


def period(z):
    s = z - zeq
    up = np.where((s[:-1] < 0) & (s[1:] >= 0))[0]
    tc = t[up] - s[up] * dt / (s[up + 1] - s[up])
    return np.mean(np.diff(tc))


print("07 buoyancy oscillations")
T = 2 * np.pi / N
check("equilibrium depth is 40 m", abs(zeq + 40) < 1e-6, f"{zeq:.2f} m")
for col, lab in [(1, "released at 20 m"), (2, "released at 70 m")]:
    z = d[:, col]
    P = period(z)
    check(f"period = 2 pi / N, {lab}", abs(P - T) / T < 0.01, f"{P:.1f} s vs {T:.1f} s")
    check(f"oscillation is centred on equilibrium, {lab}", abs(0.5 * (z.max() + z.min()) - zeq) < 0.5,
          f"swings {z.max():.1f} to {z.min():.1f} m")
    check(f"no spurious growth or decay, {lab}", abs(np.ptp(z[-200:]) - np.ptp(z[:200])) < 0.02 * np.ptp(z[:200]))
zf = d[:, 3] - zeq
win = int(T / dt)                       # last full period
amp_end = np.abs(zf[-win:]).max()
pred = abs(-70 - zeq) * np.exp(-0.5e-3 * t[-win])   # largest swing in the window is at its start
check("friction damps the amplitude as exp(-r t / 2)", abs(amp_end - pred) / pred < 0.1,
      f"{amp_end:.2f} m vs {pred:.2f} m")

fig, ax = plt.subplots(figsize=(9, 3.6))
ax.axhline(zeq, color="k", lw=0.8, ls="--")
ax.text(t[-1] / 3600, zeq + 1.5, "equilibrium", ha="right", fontsize=8)
ax.plot(t / 3600, d[:, 1], label="Released at 20 m")
ax.plot(t / 3600, d[:, 2], label="Released at 70 m")
ax.plot(t / 3600, d[:, 3], label="Released at 70 m, with friction")
ax.set(xlabel="Time (h)", ylabel="Depth z (m)",
       title=f"Object of density 1025.4 kg/m$^3$ in linear stratification, period {T/60:.1f} min")
ax.legend(fontsize=8, loc="lower right", ncol=3)
save(fig, HERE, "buoyancy_oscillations.png")
finish()
