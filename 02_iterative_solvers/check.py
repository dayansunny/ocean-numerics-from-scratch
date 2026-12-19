"""Verify the iterative solvers against a direct solve."""
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "common"))
from check_utils import check, finish, plt, save  # noqa: E402

out = os.path.join(HERE, "output")
sysdat = np.loadtxt(os.path.join(out, "systems.txt"))
hist = np.loadtxt(os.path.join(out, "laplace_history.txt"))
with open(os.path.join(out, "laplace_solution.txt")) as fh:
    header = fh.readline().split(":")[1].split()
its = [int(v) for v in header[:3]]
fields = np.loadtxt(os.path.join(out, "laplace_solution.txt")).reshape(3, 5, 10)

print("02 iterative solvers")
A2 = np.array([[2, -1], [1, 3.0]]); b2 = np.array([1, 11.0])
A3 = np.array([[5, -2, 1], [2, 6, -3], [1, -2, 8.0]]); b3 = np.array([5, 19, 4.0])
for n, A, b in [(2, A2, b2), (3, A3, b3)]:
    exact = np.linalg.solve(A, b)
    for m, name in [(1, "Jacobi"), (2, "Gauss-Seidel")]:
        rows = sysdat[(sysdat[:, 0] == n) & (sysdat[:, 1] == m)]
        x = rows[-1, 4:4 + n]
        check(f"{n}x{n} system, {name} matches direct solve", np.allclose(x, exact, atol=1e-6),
              f"x = {np.round(x, 6)}")

# Direct solve of the discrete Laplace equation for the interior points
T = fields[0].copy()
ny, nx = T.shape
idx = {(i, j): k for k, (i, j) in enumerate((i, j) for i in range(1, ny - 1) for j in range(1, nx - 1))}
M = np.zeros((len(idx), len(idx))); rhs = np.zeros(len(idx))
for (i, j), k in idx.items():
    M[k, k] = 4
    for ii, jj in [(i + 1, j), (i - 1, j), (i, j + 1), (i, j - 1)]:
        if (ii, jj) in idx:
            M[k, idx[(ii, jj)]] = -1
        else:
            rhs[k] += T[ii, jj]
direct = T.copy()
for (i, j), k in idx.items():
    direct[i, j] = np.linalg.solve(M, rhs)[k]
for f, name in zip(fields, ["Jacobi", "Gauss-Seidel", "SOR"]):
    check(f"Laplace, {name} matches direct solve", np.max(np.abs(f - direct)) < 1e-6,
          f"max diff {np.max(np.abs(f - direct)):.1e}")
check("Gauss-Seidel needs about half the Jacobi iterations", 0.4 < its[1] / its[0] < 0.6,
      f"{its[0]} vs {its[1]}")
check("SOR beats Gauss-Seidel", its[2] < its[1], f"{its[2]} vs {its[1]}")

fig, (a1, a2) = plt.subplots(1, 2, figsize=(10, 3.6), gridspec_kw={"width_ratios": [1.3, 1]})
im = a1.imshow(direct, cmap="RdYlBu_r", origin="upper")
for (i, j), v in np.ndenumerate(direct):
    a1.text(j, i, f"{v:.1f}", ha="center", va="center", fontsize=7)
a1.set(title="Steady temperature on a 5 x 10 grid", xticks=[], yticks=[])
a1.grid(False)
fig.colorbar(im, ax=a1, shrink=0.8)
for m, name in [(1, "Jacobi"), (2, "Gauss-Seidel"), (3, "SOR")]:
    h = hist[hist[:, 0] == m]
    a2.semilogy(h[:, 1], h[:, 2], label=f"{name} ({len(h)} iterations)")
a2.set(xlabel="Iteration", ylabel="Largest change per sweep", title="Convergence to 1e-8")
a2.legend(fontsize=8)
save(fig, HERE, "laplace.png")
finish()
