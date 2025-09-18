! Sohan Navarro Costa
!
! Simulation code for a dynamics of active Brownian
! particles with typical real-life values.
!

include 'subroutines.f90'

program abp_dynamics
        use subroutines

        implicit none
        
        integer(8) :: io, seed, i, unit_input, unit_output, unit_msd, system
        real(8) :: R, T, viscosity, kb, omega, v_self, D_T, D_R, pi, dt, L
        real(8), allocatable :: time(:), positions(:,:), phi(:)
        integer(8) :: n_points
        real(8), allocatable :: msd(:)
        character(30) :: input_file, output_file, output_file_msd

        namelist /input_parameters/ R, T, viscosity, kb, v_self, omega, dt, n_points, seed, system, L
        
        input_file = 'parameters.nml'
        output_file = './outputs/positions.out'
        output_file_msd = './outputs/msd.out'

        open(action='read', file=input_file, iostat=io, newunit=unit_input)
        read(nml=input_parameters, iostat=io, unit=unit_input)
        close(unit=unit_input)

        call setr1279(seed)
        
        print*, 'Parameters from the input file: '
        print*, 'R = ', R
        print*, 'T = ', T
        print*, 'viscosity = ', viscosity
        print*, 'kb = ', kb
        print*, 'v_prop = ', v_self
        print*, 'omega = ', omega
        print*, 'dt = ', dt
        print*, 'n_points = ', n_points
        print*, 'seed = ', seed
        print*, 'system = ', system
        print*, 'L = ', L

        allocate(time(n_points))
        allocate(positions(n_points, 2))
        allocate(phi(n_points))

        time = [((i-1)*dt, i = 1, n_points)]
        
        pi = 4.0*atan(1.0)
        D_T = kb*T/(6*pi*viscosity*R)
        D_R = kb*T/(8*pi*viscosity*R**3)
         
        positions(:,:) = 0.0
        phi = 0.0
                
        open(action='write', file=output_file, newunit=unit_output)
        write(unit=unit_output, fmt=*) 't        x       y       phi'
        write(unit=unit_output, fmt=*) time(1), positions(1, 1), positions(1, 2), phi(1)

        print*, 'Entering loop!'
        
        call dynamics(n_points, positions, phi, time, dt, omega, v_self, D_T, D_R, unit_output,&
                system, L)     
                
        print*, 'Ended loop!'
        close(unit=unit_output)

        allocate(msd(n_points))

        call mean_squared_displacement(positions, time, msd) 
        open(action='write', file=output_file_msd, newunit=unit_msd)
        
        do i = 1, n_points
                write(unit_msd, *) time(i), msd(i)
        end do
        close(unit_msd)

        deallocate(positions, phi, time, msd)
end program
