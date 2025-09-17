FC = gfortran
FCFLAGS = -O3 -Wall -Wextra
FLFLAGS =

OBJ = include/r1279/r1279.f90 include/r1279/ran2.f

all: abp_dynamics

abp_dynamics: abp_dynamics.f90
	$(FC) $(FCFLAGS) -o $@ $(OBJ) $<

clean:
	rm abp_dynamics 

fullclean:
	rm abp_dynamics *.mod *.out

