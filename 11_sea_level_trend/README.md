# 11 · Global mean sea-level trend

An ordinary least-squares fit y = a + b(x − x̄) with the standard error of the
slope, s/√Σ(x − x̄)². The program reads any two-column file of year and
value, optionally limited to a range of years.

![sea level](figures/sea_level_trend_csiro.png)

Fitted to the Church and White (2011) reconstruction over 1900–2009, the
trend is **1.62 ± 0.02 mm/yr**. The quoted error assumes independent
residuals. Sea-level residuals are strongly autocorrelated, so the real
uncertainty is several times larger; Church and White give ±0.2 mm/yr.

**Checks:** the slope matches `numpy.polyfit`, and a synthetic series with
a known trend of 1.5 mm/yr is recovered within two standard errors.

### Data

The CSIRO data are not included. To reproduce the figure, download the
yearly reconstruction file `CSIRO_Recons_gmsl_yr_2011.txt` from CSIRO's sea
level pages (originally at <http://www.cmar.csiro.au/sealevel/sl_data_cmar.html>;
the address may have moved). Put it in `data/` and run `make 11`. Without it,
the check runs on `data/synthetic_gmsl.txt` (made by `make_synthetic.py`).

Church, J. A. and White, N. J. (2011). Sea-level rise from the late 19th to
the early 21st century. *Surveys in Geophysics*, 32, 585–602.

**Changes from the 2023 version:** this one comes from the Physical
Oceanography Computing course, not the modelling course. The original used
the un-centred normal equations in single precision with a fixed 130-point
array. It now centres x, works in double precision, reads any length of
record and reports the standard error.
