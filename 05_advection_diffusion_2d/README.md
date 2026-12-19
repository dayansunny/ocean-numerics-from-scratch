# 05 · Two-dimensional advection–diffusion

$$\frac{\partial C}{\partial t} + u\frac{\partial C}{\partial x} + v\frac{\partial C}{\partial y} = K\nabla^2 C$$

A Gaussian tracer patch in a doubly periodic 1 km × 1 km domain, carried by
a uniform current (u = 1, v = 0.5 m/s) with K = 2 m²/s. Advection is
first-order upwind and diffusion is FTCS. Stable when
|μₓ| + |μᵧ| + 4r ≤ 1.

![advection-diffusion](figures/advection_diffusion_2d.png)

The interesting part is how fast the patch spreads. Upwind differencing
adds its own diffusion, K_num = |u|Δx(1 − μ)/2. Here that is 4 m²/s in x,
twice the physical K. This is the reason ocean models use higher-order
advection for tracers.

**Checks:** mass is conserved; the centre of mass moves by (ut, vt) to
within a fraction of a grid cell; the variance in each direction grows as
σ₀² + 2(K + K_num)t to within 1.2%.

**Changes from the 2022 version:**
- The upwind direction was reversed: for u > 0 it differenced
  downstream, which is unconditionally unstable.
- One version used the x-gradient in the y-advection term (`-b*dpdx`).
- The 2D advection program did not compile.
