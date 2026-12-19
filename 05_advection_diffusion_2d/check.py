"""Verify transport and spreading of the 2D tracer patch."""
import glob
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "common"))
from check_utils import check, finish, plt, save  # noqa: E402

u, v, K, dx, dt, s0 = 1.0, 0.5, 2.0, 10.0, 2.0, 50.0
files = sorted(glob.glob(os.path.join(HERE, "output", "field_*.txt")))
fields = [np.loadtxt(f) for f in files]          # rows are y, columns are x
times = [float(open(f).readline().split()[3]) for f in files]
x = (np.arange(100) + 0.5) * dx
X, Y = np.meshgrid(x, x)


def moments(c):
    m = c.sum()
    mx, my = (c * X).sum() / m, (c * Y).sum() / m
    vx, vy = (c * (X - mx) ** 2).sum() / m, (c * (Y - my) ** 2).sum() / m
    return m, mx, my, vx, vy


print("05 advection-diffusion 2d")
m0, x0, y0, *_ = moments(fields[0])
m, mx, my, vx, vy = moments(fields[-1])
t = times[-1]
check("mass conserved", abs(m - m0) < 1e-6 * m0)
check("patch centre moves with the current", np.hypot(mx - (x0 + u * t), my - (y0 + v * t)) < 0.5 * dx,
      f"moved ({mx - x0:.1f}, {my - y0:.1f}) m, expected ({u*t:.0f}, {v*t:.0f})")
for name, var, vel in [("x", vx, u), ("y", vy, v)]:
    knum = abs(vel) * dx * (1 - abs(vel) * dt / dx) / 2
    pred = s0**2 + 2 * (K + knum) * t
    phys = s0**2 + 2 * K * t
    check(f"{name}-spreading matches K + numerical diffusion", abs(var - pred) / pred < 0.03,
          f"variance {var:.0f} m2; physical only {phys:.0f}, with K_num={knum:.2f} {pred:.0f}")

fig, axs = plt.subplots(1, 3, figsize=(11, 3.6), sharey=True)
for ax, f, t in zip(axs, fields, times):
    im = ax.contourf(X, Y, f, levels=np.linspace(0.02, 1, 15), cmap="viridis")
    ax.set(title=f"t = {t:.0f} s", xlabel="x (m)", aspect="equal")
    ax.grid(False)
axs[0].set_ylabel("y (m)")
fig.colorbar(im, ax=axs, shrink=0.85, label="C")
fig.suptitle(f"Upwind advection (u = {u}, v = {v} m/s) + diffusion (K = {K} m$^2$/s)", y=1.02)
save(fig, HERE, "advection_diffusion_2d.png")
finish()
