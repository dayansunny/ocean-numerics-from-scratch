# Build every model, run it, and check the results against theory.
#   make            build, run and check everything
#   make 08         just one model (any folder number)
#   make clean      remove binaries and output (figures are kept)

FC      ?= gfortran
FFLAGS  ?= -O2 -Wall -Wextra -fcheck=all -std=f2008
PYTHON  ?= python3

MODELS := 01 02 03 04 05 06 07 08 09 10 11
DIRS   := $(foreach n,$(MODELS),$(wildcard $(n)_*))

.PHONY: all clean $(MODELS)
all: $(MODELS)

# Extra command-line runs for models that compare stable and unstable settings
RUNS_03 := ./model && ./model 0.9 && ./model 1.1
RUNS_04 := ./model && ./model 12
RUNS_09 := ./model && ./model 1.2
RUNS_11 := ./model data/synthetic_gmsl.txt && \
           if [ -f data/CSIRO_Recons_gmsl_yr_2011.txt ]; then ./model data/CSIRO_Recons_gmsl_yr_2011.txt 1900 2010; fi

$(MODELS):
	@d=$$(ls -d $@_*); \
	cd $$d && mkdir -p output && $(FC) $(FFLAGS) model.f90 -o model && \
	( $(or $(RUNS_$@),./model) ) > output/run.log && $(PYTHON) check.py

clean:
	rm -rf $(addsuffix /output,$(DIRS)) $(addsuffix /model,$(DIRS)) */*.mod */__pycache__ common/__pycache__
