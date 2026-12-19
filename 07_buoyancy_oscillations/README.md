# 07 · Buoyancy oscillations

An object of density 1025.4 kg/m³ in water whose density rises linearly
from 1025.0 at the surface to 1026.0 kg/m³ at 100 m. Released away from its
equilibrium depth (40 m), it oscillates at the buoyancy frequency

$$N = \sqrt{\frac{g}{\rho}\frac{d\rho}{d|z|}} \approx 9.8\times10^{-3}\ \mathrm{s^{-1}}, \qquad T = 2\pi/N \approx 10.7\ \mathrm{min}$$

The vertical velocity is stepped first and the position is then updated
with the new velocity (forward–backward). This keeps the oscillation
neutral for NΔt < 2. Linear friction is implicit.

![buoyancy](figures/buoyancy_oscillations.png)

**Checks:** the period is within 0.05% of 2π/N for releases at 20 m and
70 m; the oscillation is centred on 40 m with no growth or decay; with
friction r = 10⁻³ s⁻¹ the amplitude decays as e^(−rt/2).

**Changes from the 2022 version:** one variable was used uninitialised
(`w03`), and the release depth was typed in at run time. The physics and
scheme are unchanged.
