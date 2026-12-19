# 09 · One-dimensional shallow-water waves

$$\frac{\partial u}{\partial t} = -g\frac{\partial \eta}{\partial x}, \qquad
\frac{\partial \eta}{\partial t} = -H\frac{\partial u}{\partial x}$$

A 10 cm Gaussian bump on the surface of 10 m deep water splits into two
gravity waves travelling at c = √(gH) = 9.9 m/s. Linear theory says they keep
their shape (d'Alembert's solution).

The grid is an Arakawa C-grid: η at cell centres and u on cell faces, so
both derivatives are compact centred differences. Time stepping is
forward–backward: u is stepped first, then η uses the new u. This scheme is
neutral up to cΔt/Δx = 1.

![shallow water](figures/shallow_water_1d.png)

**Checks:** after 20, 40 and 60 s the crests sit at x₀ ± ct to within one
grid cell; the shape matches d'Alembert's solution to within 2% of the
initial height; volume is conserved; `./model 1.2` (CFL 1.19) blows up.

**Changes from the 2022 version:** the original solved the nonlinear
flux-form equations on an unstaggered grid, but `u0 = u1` and `h0 = h1` sat
inside the spatial loops. Each point was updated from neighbours that had
already been overwritten in the same step. It is replaced by the linear
C-grid model, which is easier to verify.
