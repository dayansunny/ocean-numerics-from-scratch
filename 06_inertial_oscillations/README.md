# 06 · Inertial oscillations

$$\frac{du}{dt} = fv, \qquad \frac{dv}{dt} = -fu$$

A current started at 0.71 m/s at 15°N, with no wind or friction, should keep
its speed and turn clockwise in a circle of radius |U|/f once every inertial
period (46.2 h). With α = fΔt:

| Scheme | Amplification of speed per step |
|---|---|
| Explicit (forward) | √(1 + α²) > 1, spirals outward |
| Implicit (backward) | 1/√(1 + α²) < 1, spirals inward |
| Semi-implicit (trapezoidal) | exactly 1 |
| Predictor–corrector (Heun) | √(1 + α⁴/4), slightly > 1 |

![inertial](figures/inertial_oscillations.png)

**Checks:** the explicit and implicit runs grow and decay by exactly the
factors above; the trapezoidal run keeps its speed to 10⁻⁵ m/s; its period
matches the scheme's theoretical value, 2πΔt / (2 arctan(α/2)) (46.31 h,
slightly longer than the true 46.24 h). The same trapezoidal Coriolis step
is used in the Ekman model (08).

**Changes from the 2022 version:** `t` was never initialised and π was
3.14. The schemes themselves were right.
