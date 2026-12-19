# 02 · Jacobi, Gauss–Seidel and SOR

Iterative solvers are how ocean models solve elliptic problems such as the
barotropic streamfunction or the pressure in a non-hydrostatic model.

**Part A** solves two small linear systems by Jacobi (each update uses only
the previous iterate) and Gauss–Seidel (each update uses the newest values).

**Part B** solves the 2D Laplace equation ∇²T = 0 on a 5 × 10 grid with
fixed edge temperatures. Each interior point becomes the average of its four
neighbours. It is iterated until no point changes by more than 10⁻⁸.
Successive over-relaxation (SOR) pushes each Gauss–Seidel update further by
a factor ω = 2/(1 + sin(π/N)).

![laplace](figures/laplace.png)

**Checks:** every solution matches `numpy.linalg.solve`. Gauss–Seidel needs
about half as many iterations as Jacobi (55 vs 103, as theory predicts for
this problem), and SOR needs fewer still (37).

**Changes from the 2022 version:** the originals ran a fixed 10, 20 or 50
iterations and never tested convergence. Now they run to a tolerance, and
SOR and the direct-solve comparison are new.
