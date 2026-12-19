"""Small helpers shared by the check.py scripts in each model folder."""
import os
import sys

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402

plt.rcParams.update({
    "figure.dpi": 110,
    "savefig.dpi": 150,
    "font.size": 10,
    "axes.spines.top": False,
    "axes.spines.right": False,
    "axes.grid": True,
    "grid.alpha": 0.3,
    "legend.frameon": False,
})

_results = []


def check(name, ok, detail=""):
    """Record one verification result and print it."""
    status = "PASS" if ok else "FAIL"
    print(f"  [{status}] {name}" + (f"  ({detail})" if detail else ""))
    _results.append(ok)


def save(fig, folder, name):
    os.makedirs(os.path.join(folder, "figures"), exist_ok=True)
    path = os.path.join(folder, "figures", name)
    fig.savefig(path, bbox_inches="tight")
    plt.close(fig)


def finish():
    """Exit non-zero if any check failed, so `make check` stops."""
    if not all(_results):
        sys.exit(1)
