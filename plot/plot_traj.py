import numpy as np
import matplotlib.pyplot as plt
import f90nml

plt.style.use('./mplstyle/science.mplstyle')
plt.rcParams.update({
    "text.usetex": False,
    "font.family": "STIXGeneral"
})

def plot_circular_region(x_min, x_max, y_min, y_max, L):
    x1 = np.linspace(x_min, x_max, 1000)
    y1 = np.linspace(y_min, y_max, 1000)
    X, Y = np.meshgrid(x1, y1)

    circle_radius = L  # Use the L parameter, not hardcoded value
    mask = (X**2 + Y**2) > circle_radius**2

    plt.imshow(mask, extent=[x_min, x_max, y_min, y_max], cmap='Greys', alpha=0.9, origin='lower')
    plt.gca().set_aspect('equal')
    return f'traj_plot_circle_v{v}_l{L}.pdf'

def plot_square_region(x_min, x_max, y_min, y_max, L):
    x1 = np.linspace(x_min, x_max, 1000)
    y1 = np.linspace(y_min, y_max, 1000)
    X, Y = np.meshgrid(x1, y1)

    mask = (np.abs(X) > L/2) | (np.abs(Y) > L/2)

    plt.imshow(mask, extent=[x_min, x_max, y_min, y_max], cmap='Greys', alpha=0.9, origin='lower')
    plt.gca().set_aspect('equal')
    return f'traj_plot_square_v{v}_l{L}.pdf'

parameters_file = '../parameters.nml'

nml_data = f90nml.read(parameters_file)
params = nml_data['input_parameters']
system_type = params['system']
L = params['L']
v = params['v_self']

filepath = '../outputs/positions.out'

plt.figure()

data = np.loadtxt(filepath, skiprows=1)
t = data[:,0][::10]
x = data[:,1][::10]
y = data[:,2][::10]

scatter = plt.scatter(x, y, c=t, s=1)

cbar = plt.colorbar(scatter)
cbar.set_label('Time (s)', fontsize=6)

x_min, x_max = -3e-5, 3e-5
y_min, y_max = -3e-5, 3e-5

plot_file = f'traj_plot_homogeneous_v{v}.pdf'

if system_type != 0:
    if system_type == 1:
        plot_file = plot_square_region(x_min, x_max, y_min, y_max, L)
    elif system_type == 2:
        plot_file = plot_circular_region(x_min, x_max, y_min, y_max, L)

plt.xlim(x_min, x_max)
plt.ylim(y_min, y_max)
plt.xlabel('x(m)')
plt.ylabel('y(m)')
plt.savefig(plot_file, bbox_inches='tight', dpi=300)
plt.show()

print(f"Plot saved as: {plot_file}")
