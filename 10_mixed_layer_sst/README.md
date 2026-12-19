# 10 · Slab mixed-layer SST

$$\frac{dT}{dt} = \frac{Q(t)}{\rho c_p h}$$

The simplest model of how the net surface heat flux Q changes sea surface
temperature: a well-mixed layer of fixed depth h = 10 m, with no advection
and no entrainment from below. Under a steady 50 W/m², a 10 m layer warms by
about 0.7 K per week.

The default forcing is idealised, Q = 50 + 400 sin(2πt / 1 day) W/m², so
the exact solution is known. It is stepped hourly for 31 days with forward
Euler and with Heun's predictor–corrector.

![sst](figures/mixed_layer_sst.png)

**Checks:** the net warming equals Q̄t/(ρc_ph) = 3.27 K; forward Euler is
within 0.02 K of exact and Heun within 0.002 K.

To drive it with your own fluxes, pass a two-column file of time (days) and
Q (W/m²): `./model my_fluxes.txt`.

**Changes from the 2022 version:** the original was driven by 31 days of
observed hourly flux components. Those data are not redistributed here, so
the idealised forcing replaces them. The time step is unchanged; Heun's
scheme and the exact comparison are new.
