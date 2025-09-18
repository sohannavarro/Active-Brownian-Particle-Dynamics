FC = gfortran
FCFLAGS = -O3 -Wall -Wextra -fbacktrace -fcheck=all -foptimize-sibling-calls
FLFLAGS =
PYTHON = python3
PLOTSDIR = plot

OBJ = include/r1279/r1279.f90 include/r1279/ran2.f

all: abp_dynamics

abp_dynamics: abp_dynamics.f90
	$(FC) $(FCFLAGS) -o $@ $(OBJ) $<

plot_traj:
	cd $(PLOTSDIR) && $(PYTHON) plot_traj.py

plot_msd: 
	cd $(PLOTSDIR) && $(PYTHON) plot_msd.py

all_plots: plot_traj plot_msd

clean:
	rm abp_dynamics 

fullclean:
	rm abp_dynamics *.mod *.out

