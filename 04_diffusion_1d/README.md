# 04 · One-dimensional diffusion

$$\frac{\partial C}{\partial t} = K\frac{\partial^2 C}{\partial x^2}$$

Forward-time, centred-space (FTCS) diffusion of a Gaussian, with K = 5 m²/s
and Δx = 10 m, in a 2 km channel with no-flux ends. The exact solution stays
Gaussian, with variance σ₀² + 2Kt.

FTCS is stable only for r = KΔt/Δx² ≤ ½. Above that, the shortest
resolvable wave (wavelength 2Δx) is amplified at every step.

![diffusion](figures/diffusion_1d.png)

**Checks:** at r = 0.25 the solution is within 0.1% of the exact profile at
every output time, and the total amount is conserved. At r = 0.6
(`./model 12`) it blows up.

**Changes from the 2022 version:** the main time loop reused the spatial
index `i` and updated `p(i)` inside a loop over `j`, so only one grid point
changed per step. The output was not a diffusion solution at all. It is
fixed, and the analytical comparison is new.
