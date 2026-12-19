# Ocean numerics from scratch

[![checks](https://github.com/dayansunny/ocean-numerics-from-scratch/actions/workflows/check.yml/badge.svg)](https://github.com/dayansunny/ocean-numerics-from-scratch/actions/workflows/check.yml)

Small ocean models written in Fortran/Python, checked against
theoretical answer. They started as exercises from the Ocean Modelling
course in my masters at the Department of Physical
Oceanography, CUSAT and were revised in 2026 so that
every model runs from one command and tests itself.

Each folder has one model (`model.f90`), a Python script that checks the
output and draws the figure (`check.py`) and a short README.

| # | Model | What the check shows |
|---|-------|----------------------|
| [01](01_time_stepping) | Time stepping on the decay equation | Euler schemes are first order and trapezoidal is second order; leapfrog's computational mode blows up |
| [02](02_iterative_solvers) | Jacobi, Gauss–Seidel and SOR | Steady 2D Laplace solution matches a direct solve; Gauss–Seidel takes half the Jacobi iterations |
| [03](03_advection_1d) | 1D advection, five schemes | FTCS is unstable, upwind smears, Lax–Wendroff is most accurate, CFL > 1 fails |
| [04](04_diffusion_1d) | 1D diffusion | FTCS within 0.1% of the spreading Gaussian when r ≤ ½, unstable above |
| [05](05_advection_diffusion_2d) | 2D advection–diffusion | Spreading matches physical **plus** numerical diffusion from upwinding |
| [06](06_inertial_oscillations) | Inertial oscillations | Explicit gains energy, implicit loses it, trapezoidal conserves it exactly |
| [07](07_buoyancy_oscillations) | Buoyancy oscillations | Period equals 2π/N to 0.05% |
| [08](08_ekman_layer) | Wind-driven Ekman layer | Spiral and transport match Ekman (1905) |
| [09](09_shallow_water_1d) | 1D shallow-water waves (C-grid) | Waves travel at √(gH) and keep their shape |
| [10](10_mixed_layer_sst) | Slab mixed-layer SST | Euler and Heun against the exact solution |
| [11](11_sea_level_trend) | Global mean sea-level trend | Least-squares trend with standard error |

<p>
<img src="08_ekman_layer/figures/ekman_layer.png" width="100%">
</p>

## Running it

```bash
# macOS:  brew install gcc       
pip install -r requirements.txt
make          # build, run and check all eleven models
make 08       # or just one
```

 Figures are saved to it's `figures/` folder. 

## History


```bash
git checkout coursework-2022    # the originals
git checkout main               # the revised models
```

Revising them turned up real bugs, which are listed in each model's README
under "Changes from the 2022 version".

The 2026 revisions (the rewritten models, check scripts and READMEs) were
made with AI (Gemini) assistance. The original coursework in the history is my own.

## Credits

The Ocean Modelling and Physical Oceanography
Computing courses at the Department of Physical Oceanography, CUSAT. 
Sea-level data in model 11: Church and White (2011), CSIRO (not here).

