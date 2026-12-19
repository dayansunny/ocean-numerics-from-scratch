"""Verify the slab mixed-layer model against the exact solution."""
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "common"))
from check_utils import check, finish, plt, save  # noqa: E402

d = np.loadtxt(os.path.join(HERE, "output", "sst.txt"))
t, q, te, th, tx = d.T
rho, cp, h, qm = 1025.0, 4000.0, 10.0, 50.0

print("10 mixed-layer SST")
check("net warming = Qm t / (rho cp h)", abs((tx[-1] - tx[0]) - qm * t[-1] * 86400 / (rho * cp * h)) < 1e-3,
      f"{tx[-1] - tx[0]:.3f} K over {t[-1]:.0f} days")
ee, eh = np.abs(te - tx).max(), np.abs(th - tx).max()
check("forward Euler within 0.1 K of exact", ee < 0.1, f"max error {ee:.3f} K")
check("Heun within 0.01 K of exact", eh < 0.01, f"max error {eh:.4f} K")

fig, (a1, a2) = plt.subplots(2, 1, figsize=(9, 5), sharex=True, gridspec_kw={"height_ratios": [1, 2]})
a1.plot(t, q, lw=0.8, color="C3")
a1.axhline(qm, color="k", lw=0.8, ls="--")
a1.set(ylabel="Q (W/m$^2$)", title=f"Slab mixed layer, h = {h:.0f} m, idealised daily heating cycle")
a2.plot(t, tx, "k", lw=2.5, alpha=0.35, label="Exact")
a2.plot(t, te, lw=1, label=f"Forward Euler (max error {ee:.3f} K)")
a2.plot(t, th, "--", lw=1, label=f"Heun (max error {eh:.4f} K)")
a2.set(xlabel="Time (days)", ylabel="SST ($^\\circ$C)")
a2.legend(fontsize=8)
inset = a2.inset_axes([0.62, 0.08, 0.35, 0.4])
sel = (t > 10) & (t < 12)
inset.plot(t[sel], tx[sel], "k", lw=2.5, alpha=0.35)
inset.plot(t[sel], te[sel], lw=1)
inset.plot(t[sel], th[sel], "--", lw=1)
inset.set_title("days 10-12", fontsize=8)
inset.tick_params(labelsize=7)
save(fig, HERE, "mixed_layer_sst.png")
finish()
