# 03 · One-dimensional advection

$$\frac{\partial C}{\partial t} + u\frac{\partial C}{\partial x} = 0$$

A Gaussian hump is carried once around a periodic 1 km channel
(Δx = 10 m, u = 1 m/s). After one trip the exact answer is the initial
condition, so any difference is numerical error. With Courant number
μ = uΔt/Δx:

| Scheme | Update | Behaviour |
|---|---|---|
| FTCS | Cᵢ − (μ/2)(Cᵢ₊₁ − Cᵢ₋₁) | unstable for any μ |
| Upwind | Cᵢ − μ(Cᵢ − Cᵢ₋₁) | stable for μ ≤ 1, strongly diffusive |
| Lax–Friedrichs | ½(Cᵢ₊₁ + Cᵢ₋₁) − (μ/2)(Cᵢ₊₁ − Cᵢ₋₁) | stable, even more diffusive |
| Leapfrog | Cᵢⁿ⁺¹ = Cᵢⁿ⁻¹ − μ(Cᵢ₊₁ − Cᵢ₋₁)ⁿ | neutral, dispersive ripples |
| Lax–Wendroff | FTCS + (μ²/2)(Cᵢ₊₁ − 2Cᵢ + Cᵢ₋₁) | second order, small ripples |

![advection](figures/advection_1d.png)

**Checks:** all stable schemes conserve the total amount; FTCS grows
without bound; Lax–Wendroff error is less than half the upwind error;
upwind improves as μ → 1 and goes unstable at μ = 1.1.

`./model 0.9` runs at any other Courant number.

**Changes from the 2022 version:**
- The Lax–Wendroff program assigned whole arrays inside the spatial loop
  (`p1=...` instead of `p1(j)=...`), so it never computed Lax–Wendroff.
- The end points were held fixed, so the hump ran into a wall. The channel
  is now periodic.
- The velocity was typed in at run time. It is now fixed, and the Courant
  number is a command-line argument.
