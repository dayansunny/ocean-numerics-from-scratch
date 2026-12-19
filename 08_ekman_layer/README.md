# 08 · Wind-driven Ekman layer

$$\frac{\partial u}{\partial t} = fv + \frac{\partial}{\partial z}\left(A_z\frac{\partial u}{\partial z}\right), \qquad
\frac{\partial v}{\partial t} = -fu + \frac{\partial}{\partial z}\left(A_z\frac{\partial v}{\partial z}\right)$$

A northward wind stress of 0.1 N/m² is switched on over a resting ocean at
45°N, with A_z = 0.01 m²/s, 1 m cells and 200 m of water. The Coriolis term
is semi-implicit (the trapezoidal scheme from model 06). Friction is
explicit flux-form, with a stress condition at the surface and no slip at
the bottom.

The spin-up excites inertial oscillations that take weeks to die away
(right panel). The final profile is therefore averaged over the last
inertial period before it is compared with Ekman's (1905) steady solution:

$$u + iv = \frac{\tau}{\rho}\,\frac{D(1-i)}{2A_z}\,e^{(1+i)z/D}, \qquad D = \sqrt{2A_z/f}$$

![ekman](figures/ekman_layer.png)

**Checks:**
- The depth-integrated transport equals τ/(ρf) and points 90° to the right of
  the wind, to within 0.5%.
- The current in the top cell is turned 47.1° to the right, the analytical
  value at 0.5 m depth (45° exactly at the surface).
- The profile matches the spiral to within 0.1% of the surface speed.

**Changes from the 2022 version (Python):**
- The v-equation used `-alp*v[k]` where it should have been `-alp*u[k]`, so
  the Coriolis force acted on the wrong component.
- The friction increments were missing the time step Δt.
- The 500 m domain with A_z = 0.7 m²/s put the bottom inside the Ekman
  layer (πD ≈ 370 m), so the result could not be compared with the
  deep-water solution.

The model is now in Fortran like the others.
