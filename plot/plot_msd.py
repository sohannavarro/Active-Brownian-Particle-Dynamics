import numpy as np
import matplotlib.pyplot as plt

plt.style.use('./mplstyle/science.mplstyle')
plt.rcParams.update({
    "text.usetex": False, 
    "font.family": "STIXGeneral"
})

filepath = '../outputs/msd.out'

styles = []
labels = ['Simulation data', 'Theoretical value']

plt.figure()

data = np.loadtxt(filepath, skiprows=1)
t = data[:,0][::10]
MSD = data[:,1][::10]

D_T=2.2e-13
D_R=0.16
v=1e-5

def msd_theoretical(D_T, D_R, v, x):
    tau_R = 1/D_R
    return (4*D_T+v**2*tau_R)*x + v**2*tau_R**2/2*(np.exp(-2*x/tau_R)-1)

times_diffusive = np.arange(10, 50, 0.5)
times_ballistic = np.arange(0.3, 1, 0.01)

plt.yscale('log')
plt.xscale('log')
plt.scatter(t, MSD*1e12, marker = 's', s = 6, edgecolors='k', facecolors='none', label = labels[0])
plt.plot(t, msd_theoretical(D_T, D_R, v, t)*1e12, 'b', label = labels[1], linewidth = 1)
plt.plot(times_diffusive, 250*times_diffusive, ':', c='purple', label = r'$\propto \tau$')
plt.plot(times_ballistic, 300*times_ballistic**2, ':g', label = r'$\propto \tau^2$')
plt.vlines(1/D_R, 0, 100000, colors='r', linestyles='--', linewidth=0.5, label = r'$\tau_R$')
plt.xlim(0.01, 100)
plt.ylim(min(MSD)*1e12, max(MSD)*1e12)
plt.legend(frameon=True, fontsize=6)
plt.xlabel(r'$\tau$(s)')
plt.ylabel(r'MSD($\tau$)$\mu$ m$^2$/s')
plt.savefig('msd_plot.pdf')
