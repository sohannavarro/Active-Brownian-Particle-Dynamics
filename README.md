# Active Brownian Particles Dynamics

## Compiling and running the simulation

This project contains a Makefile which should be used in order to compile its
source code. In order to download and build these programs one should follow the
next steps:

	$ git clone https://gitlab.com/sohannavarro/abp-dynamics

Compiling this project will produce a unique binary which can be used to perform the 
whole simulation plus the statistical treatment (MSD, ...), but before one needs to 
modify the `parameters.nml` file and select the type of system to simualte: 

- `0`: homogeneous system, no obstacles.
- `1`: square boundary conditions.
- `2`: circle boundary conditions.

Once the system type is selected, running the binary `abd_dynamics` will produce output 
files that will be stored in the folder `outputs`. There will be a `positions.out` file 
(position of the ABP over all times) and an `msd.out` file (with the mean squared 
displacement obtained for all times).

To plot the trajectory or the MSD, one should run:

    $ make plot_traj
    $ make plot_msd
    $ make all_plots

depending on the desired plots.
   
## Dependencies

`abp_dynamics`:
- [GNU Fortran (GFortran)] (https://gcc.gnu.org/fortran)
- make (optional)

Plotting scripts:
- [Python 3] (https://www.python.org)
  - [NumPy](https://numpy.org/)
  - [Matplotlib](https://matplotlib.org/) 
- [cm-super TeX font package](https://ctan.org/pkg/cm-super)

## Credits

This project was developed by:

- Sohan Navarro (`<sohan81835@gmail.com>`)

The code has been based on a paper published by Giorgio Volpe, Sylvain Gigan and Giovanni Volpe, 'Simulation of the active Brownian motion of a microswimmer'.

The Matplotlib Python plotting scripts under the `plots` subfolder make
use of the `science.mplstyle` Matplotlib style, which is part of the
[SciencePlots project](https://github.com/garrettj403/SciencePlots) by [John
Garrett](https://github.com/garrettj403).


