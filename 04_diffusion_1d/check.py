"""Verify FTCS diffusion against the spreading-Gaussian solution."""
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "common"))
from check_utils import check, finish, plt, save  # noqa: E402

ok = np.loadtxt(os.path.join(HERE, "output", "diffusion_r0.25.txt"))
bad = np.loadtxt(os.path.join(HERE, "output", "diffusion_r0.60.txt"))

print("04 diffusion 1d")
times = np.unique(ok[:, 0])
for t in times:
    d = ok[ok[:, 0] == t]
    err = np.max(np.abs(d[:, 2] - d[:, 3])) / d[:, 3].max()
    check(f"r = 0.25 matches exact solution at t = {t:.0f} s", err < 0.01, f"max error {100*err:.2f}% of peak")
last = ok[ok[:, 0] == times[-1]]
dx = last[1, 1] - last[0, 1]
check("total amount conserved", abs(last[:, 2].sum() - last[:, 3].sum()) * dx < 1e-3)
b = bad[bad[:, 0] == bad[:, 0].max()]
check("r = 0.6 is unstable", np.max(np.abs(b[:, 2] - b[:, 3])) > 1.0,
      f"max error {np.max(np.abs(b[:, 2] - b[:, 3])):.1e}")

fig, (a1, a2) = plt.subplots(1, 2, figsize=(10, 3.6))
for k, t in enumerate(times):
    d = ok[ok[:, 0] == t]
    a1.plot(d[:, 1], d[:, 3], color=f"C{k}", lw=2.5, alpha=0.35)
    a1.plot(d[:, 1], d[:, 2], "--", color=f"C{k}", lw=1.2, label=f"t = {t:.0f} s")
a1.set(xlabel="x (m)", ylabel="C", xlim=(600, 1400),
       title="FTCS, r = 0.25 (dashed) vs exact (thick)")
a1.legend(fontsize=8)
a2.plot(b[:, 1], b[:, 2], color="C3", lw=1)
a2.set(xlabel="x (m)", xlim=(600, 1400), title="r = 0.6: the shortest wave grows each step")
save(fig, HERE, "diffusion_1d.png")
finish()
