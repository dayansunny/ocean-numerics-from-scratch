"""Verify the inertial-oscillation schemes."""
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "common"))
from check_utils import check, finish, plt, save  # noqa: E402

path = os.path.join(HERE, "output", "inertial.txt")
f = float(open(path).readline().split()[3])
d = np.loadtxt(path)
t = d[:, 0]
dt = t[1] - t[0]
a = f * dt
names = ["Explicit", "Implicit", "Semi-implicit", "Predictor-corrector"]
speed = {n: np.hypot(d[:, 1 + 4 * k], d[:, 2 + 4 * k]) for k, n in enumerate(names)}
s0, n = speed["Explicit"][0], len(t) - 1

print("06 inertial oscillations")
check("explicit speed grows by sqrt(1 + (f dt)^2) per step",
      np.isclose(speed["Explicit"][-1], s0 * (1 + a**2) ** (n / 2), rtol=1e-4),
      f"{s0:.3f} -> {speed['Explicit'][-1]:.3f} m/s")
check("implicit speed decays by the same factor",
      np.isclose(speed["Implicit"][-1], s0 * (1 + a**2) ** (-n / 2), rtol=1e-4),
      f"{s0:.3f} -> {speed['Implicit'][-1]:.3f} m/s")
check("semi-implicit conserves speed", np.ptp(speed["Semi-implicit"]) < 1e-5)
pc_gain = speed["Predictor-corrector"][-1] / s0
check("predictor-corrector grows far more slowly than explicit",
      1 < pc_gain < 1.01, f"speed x{pc_gain:.4f} after {n} steps")

# Period from the zero up-crossings of u in the semi-implicit run
u = d[:, 9]
up = np.where((u[:-1] < 0) & (u[1:] >= 0))[0]
tc = t[up] - u[up] * dt / (u[up + 1] - u[up])
period = np.mean(np.diff(tc))
exact_period = 2 * np.pi / f
# The trapezoidal scheme turns by 2*atan(a/2) per step instead of a
scheme_period = 2 * np.pi * dt / (2 * np.arctan(a / 2))
check("semi-implicit period matches its theoretical value", abs(period - scheme_period) / scheme_period < 0.01,
      f"{period/3600:.2f} h; scheme {scheme_period/3600:.2f} h; true inertial period {exact_period/3600:.2f} h")

fig, (a1, a2) = plt.subplots(1, 2, figsize=(10, 4))
styles = {"Explicit": "-", "Implicit": "-", "Semi-implicit": "--", "Predictor-corrector": "-"}
for k in [0, 1, 3, 2]:
    nm = names[k]
    a1.plot(d[:, 3 + 4 * k] / 1000, d[:, 4 + 4 * k] / 1000, styles[nm], color=f"C{k}", lw=1.3, label=nm)
a1.set(xlabel="x (km)", ylabel="y (km)", title="Particle paths, 100 h at 15$^\\circ$N", aspect="equal")

for k in [0, 1, 3, 2]:
    nm = names[k]
    a2.plot(t / 3600, speed[nm], styles[nm], color=f"C{k}", lw=1.5, label=nm)
a2.set(xlabel="Time (h)", ylabel="Speed (m/s)", title=f"Speed should stay at {s0:.3f} m/s (f$\\Delta t$ = {a:.3f})")
a2.legend(fontsize=8, loc="upper left")
save(fig, HERE, "inertial_oscillations.png")
finish()
