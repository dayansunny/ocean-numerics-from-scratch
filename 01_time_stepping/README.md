# 01 · Time stepping on the decay equation

$$\frac{dC}{dt} = -kC, \qquad C(t) = C_0 e^{-kt}$$

The simplest equation with a known answer, used to compare time-stepping
schemes before they are used in the models that follow. With
k = 10⁻⁴ s⁻¹ and Δt = 1200 s (kΔt = 0.12):

| Scheme | Update | Order |
|---|---|---|
| Forward Euler | C ← C(1 − kΔt) | 1 |
| Backward Euler | C ← C / (1 + kΔt) | 1 |
| Trapezoidal (Crank–Nicolson) | C ← C(1 − kΔt/2)/(1 + kΔt/2) | 2 |
| θ-scheme | C ← C(1 − (1−θ)kΔt)/(1 + θkΔt) | 1 (2 at θ = ½) |
| Matsuno | predictor C\* = C − kΔt C, then C ← C − kΔt C\* | 1 |
| Leapfrog | Cⁿ⁺¹ = Cⁿ⁻¹ − 2kΔt Cⁿ | unstable here |

![time stepping](figures/time_stepping.png)

**Checks:** the order of accuracy is measured from the slope of the
maximum error as Δt is halved five times. Leapfrog is included because it
fails. For a damped equation its second, computational, solution grows as
(−1)ⁿ(1 + kΔt)ⁿ and swamps the physical one, which is why leapfrog needs a
filter (e.g. Robert–Asselin) in real models.

**Changes from the 2022 version:** the original programs ran one scheme
each at a single Δt, so there was no convergence test. They are now merged
into one program in double precision.
