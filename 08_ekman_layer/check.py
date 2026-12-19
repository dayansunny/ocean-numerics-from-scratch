"""Compare the model Ekman layer with Ekman's steady solution."""
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "common"))
from check_utils import check, finish, plt, save  # noqa: E402

path = os.path.join(HERE, "output", "profile.txt")
h = open(path).readline().split()
f, Az, tauy = float(h[3]), float(h[6]), float(h[9])
rho = 1025.0
d = np.loadtxt(path)
z, W = d[:, 0], d[:, 1] + 1j * d[:, 2]
dz = z[0] - z[1]
ts = np.loadtxt(os.path.join(HERE, "output", "surface_timeseries.txt"))

# Ekman (1905): W = u + iv = (tau/rho) * D (1 - i) / (2 Az) * exp((1 + i) z / D)
D = np.sqrt(2 * Az / f)
tau = 0 + 1j * tauy
We = tau / rho * D * (1 - 1j) / (2 * Az) * np.exp((1 + 1j) * z / D)
M, Me = W.sum() * dz, -1j * tau / (rho * f)

print("08 ekman layer")
check("Ekman transport = tau / (rho f), to the right of the wind",
      abs(M - Me) / abs(Me) < 0.02, f"{M.real:.3f} + {M.imag:.3f}i vs {Me.real:.3f} + {Me.imag:.3f}i m2/s")
ang = np.degrees(np.angle(W[0] / tau))
ang_e = np.degrees(np.angle(We[0] / tau))      # 45 degrees at z = 0, a little more at the top cell centre
check("top-cell current turned to the right of the wind as theory says", abs(ang - ang_e) < 1,
      f"{-ang:.1f} vs {-ang_e:.1f} degrees at z = {z[0]} m (45 at the surface)")
top = z > -3 * np.pi * D
err = np.sqrt(np.mean(np.abs(W[top] - We[top]) ** 2)) / abs(We[0])
check("profile matches the analytical spiral", err < 0.03, f"rms error {100*err:.2f}% of surface speed, top {top.sum()} m")

fig = plt.figure(figsize=(11, 4))
a1 = fig.add_subplot(1, 3, 1)
a1.plot(We.real, z, "k", lw=2.5, alpha=0.35, label="Ekman, u")
a1.plot(We.imag, z, "C1", lw=2.5, alpha=0.35, label="Ekman, v")
a1.plot(W.real, z, "k--", lw=1.2, label="Model, u")
a1.plot(W.imag, z, "C1--", lw=1.2, label="Model, v")
a1.set(xlabel="Velocity (m/s)", ylabel="z (m)", ylim=(-2.5 * np.pi * D, 0), title="Profiles")
a1.legend(fontsize=8)
a2 = fig.add_subplot(1, 3, 2)
sel = z > -np.pi * D * 2
a2.plot(We.real[sel], We.imag[sel], "k", lw=2.5, alpha=0.35, label="Ekman")
a2.plot(W.real[sel], W.imag[sel], "C0--", lw=1.2, label="Model")
for k in np.where(sel)[0][::4]:
    a2.annotate("", (W.real[k], W.imag[k]), (0, 0), arrowprops=dict(arrowstyle="-", color="C0", lw=0.5))
a2.set(xlabel="u (m/s)", ylabel="v (m/s)", aspect="equal", title="Hodograph (wind blows toward +v)")
a2.legend(fontsize=8)
a3 = fig.add_subplot(1, 3, 3)
a3.plot(ts[:, 0] / 86400, ts[:, 1], label="u surface")
a3.plot(ts[:, 0] / 86400, ts[:, 2], label="v surface")
a3.axhline(We[0].real, color="C0", ls=":", lw=0.8)
a3.axhline(We[0].imag, color="C1", ls=":", lw=0.8)
a3.set(xlabel="Time (days)", ylabel="m/s", title="Spin-up with inertial oscillations")
a3.legend(fontsize=8)
fig.suptitle(f"Northward wind stress {tauy} N/m$^2$ at 45$^\\circ$N, $A_z$ = {Az} m$^2$/s, Ekman depth $\\pi D$ = {np.pi*D:.0f} m",
             y=1.02)
fig.tight_layout()
save(fig, HERE, "ekman_layer.png")
finish()
