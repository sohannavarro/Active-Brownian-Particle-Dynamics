! Sohan Navarro Costa
!
! Simulation code for a dynamics of active Brownian
! particles with typical real-life values.
!

include 'subroutines.f90'

program abp_dynamics
        use subroutines

        implicit none
        
        integer(8) :: io, seed, i, unit_input, unit_output, unit_msd
        real(8) :: R, T, viscosity, kb, omega, v_self, D_T, D_R, pi, dt
        real(8), allocatable :: time(:), positions(:,:), phi(:)
        real :: w_x, w_y, w_phi
        integer(8) :: n_points
        real(8), allocatable :: msd(:)
        character(30) :: input_file, output_file

        namelist /input_parameters/ R, T, viscosity, kb, v_self, omega, dt, n_points, seed
        
        input_file = 'parameters.nml'
        output_file = './outputs/positions.out'

        open(action='read', file=input_file, iostat=io, newunit=unit_input)
        read(nml=input_parameters, iostat=io, unit=unit_input)
        close(unit=unit_input)

        call setr1279(seed)
        
        print*, 'Parameters from the input file: '
        print*, 'R = ', R, ', T = ', T,', eta = ', viscosity, ', kb = ', kb, ', v_prop = ', v_self,&
        ', omega = ', omega, ', dt = ', dt, ', n_points = ', n_points, ', seed = ', seed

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
        do i = 1, n_points - 1
                call random_gauss(w_phi)
                call random_gauss(w_x)
                call random_gauss(w_y)
                
                positions(i+1,1) = positions(i,1) + v_self*cos(phi(i))*dt + sqrt(2*D_T*dt)*real(w_x,8)
                positions(i+1,2) = positions(i,2) + v_self*sin(phi(i))*dt + sqrt(2*D_T*dt)*real(w_y,8)
                phi(i+1) = phi(i) + omega*dt + sqrt(2*D_R*dt)*real(w_phi,8)
                !print*, i 
                write(unit=unit_output, fmt=*) time(i+1), positions(i+1,1), positions(i+1,2),&
                        phi(i+1)
        end do
        print*, 'Ended loop!'
        close(unit=unit_output)

        allocate(msd(n_points))

        call mean_squared_displacement(positions, time, msd) 
        open(action='write', file='./outputs/msd.out', newunit=unit_msd)
        
        do i = 1, n_points
                write(unit_msd, *) time(i), msd(i)
        end do
        close(unit_msd)

        deallocate(positions, phi, time, msd)
end program

subroutine random_gauss(rand)
        real, intent(inout) :: rand
        real :: u1, u2, v1, v2, s, x1, x2
        real :: r1279

10      continue
        u1 = r1279()
        u2 = r1279()
        v1 = 2.*u1 - 1.
        v2 = 2.*u2 - 1.
        s = v1**2 + v2**2
        if (s.ge.1.) goto 10
        x1 = v1*sqrt(-2.*log(s)/s)
        x2 = v2*sqrt(-2.*log(s)/s)

        rand = x1
end subroutine


