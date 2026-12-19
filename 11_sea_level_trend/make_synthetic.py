"""Write a synthetic annual GMSL series with a known trend (1.5 mm/yr)."""
import os

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
rng = np.random.default_rng(2023)
years = np.arange(1880, 2010) + 0.5
gmsl = -160 + 1.5 * (years - years[0]) + rng.normal(0, 8, years.size)
np.savetxt(os.path.join(HERE, "data", "synthetic_gmsl.txt"), np.c_[years, gmsl], fmt="%8.1f %9.2f",
           header="synthetic GMSL: year, mm; true slope 1.5 mm/yr, white noise sd 8 mm (seed 2023)")
