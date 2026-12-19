"""Verify the decay-equation schemes and plot them."""
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "common"))
from check_utils import check, finish, plt, save  # noqa: E402

ts = np.loadtxt(os.path.join(HERE, "output", "timeseries.txt"))
cv = np.loadtxt(os.path.join(HERE, "output", "convergence.txt"))
t, exact = ts[:, 0], ts[:, 1]
names = ["Forward Euler", "Backward Euler", "Trapezoidal", "Theta = 0.3",
         "Theta = 0.7", "Matsuno", "Leapfrog"]

print("01 time stepping")
# Order of accuracy from the slope of log(error) against log(dt)
dt = cv[:, 0]
for col, name, expected in [(1, "forward Euler", 1), (2, "backward Euler", 1),
                            (3, "trapezoidal", 2), (4, "Matsuno", 1)]:
    order = np.polyfit(np.log(dt[3:]), np.log(cv[3:, col]), 1)[0]
    check(f"{name} is order {expected}", abs(order - expected) < 0.1, f"measured {order:.2f}")

# Leapfrog has a computational mode that grows for a damped equation
lf_err = np.abs(ts[:, 8] - exact)
check("leapfrog computational mode grows", lf_err[-1] > 10 * lf_err[len(t) // 4],
      f"error {lf_err[len(t)//4]:.2e} -> {lf_err[-1]:.2e}")
check("trapezoidal beats both Euler schemes",
      np.max(np.abs(ts[:, 4] - exact)) < 0.1 * min(np.max(np.abs(ts[:, 2] - exact)),
                                                  np.max(np.abs(ts[:, 3] - exact))))

fig, (a1, a2) = plt.subplots(1, 2, figsize=(10, 3.8))
th = t / 3600
a1.plot(th, exact, "k", lw=2.5, label="Exact")
for i, name in enumerate(names[:-1]):
    a1.plot(th, ts[:, i + 2], lw=1.2, label=name)
a1.plot(th, ts[:, 8], ":", lw=1.2, label="Leapfrog")
a1.set(xlabel="Time (h)", ylabel="C", title=r"$dC/dt=-kC$, $k\,\Delta t = 0.12$", ylim=(-20, 105))
a1.legend(fontsize=8)
a2.loglog(dt, cv[:, 1], "o-", label="Forward Euler")
a2.loglog(dt, cv[:, 2], "s-", label="Backward Euler")
a2.loglog(dt, cv[:, 3], "^-", label="Trapezoidal")
a2.loglog(dt, cv[:, 4], "d-", label="Matsuno")
a2.loglog(dt, cv[0, 1] * (dt / dt[0]), "k--", lw=0.8, label="slope 1")
a2.loglog(dt, cv[0, 3] * (dt / dt[0])**2, "k:", lw=0.8, label="slope 2")
a2.set(xlabel=r"$\Delta t$ (s)", ylabel="Maximum error over the run", title="Convergence")
a2.legend(fontsize=8, loc="lower right")
save(fig, HERE, "time_stepping.png")
finish()
