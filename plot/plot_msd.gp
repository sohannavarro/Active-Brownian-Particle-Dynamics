set logscale x
set logscale y
D_T=2.2e-13
D_R=0.16
t=1/D_R
v=1e-5

set style line 1 lt 3 lc rgb "black" lw 2
set key top left
msd(x)=(4*D_T+v**2*t)*x+v**2*t**2/2*(exp(-2*x/t)-1)
plot [0.01:100] '../outputs/msd.out' u ($1):($2*1e+12) w p, msd(x)*1e+12 ls 1 
#, 100*x**2, 500*x
