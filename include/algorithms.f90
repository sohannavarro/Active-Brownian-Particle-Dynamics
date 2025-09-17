subroutine dynamics(n_points, positions, phi, time, dt, omega, v_self, D_T, D_R, unit_output, system)
        implicit none
        integer(8), intent(in) :: n_points, unit_output, system
        real(8), intent(inout), allocatable :: positions(:,:), phi(:), time(:)
        real(8), intent(in) :: dt, omega, v_self, D_T, D_R
        real :: w_phi, w_x, w_y
        integer(8) :: i

        do i = 1, n_points - 1
                call random_gauss(w_phi)
                call random_gauss(w_x)
                call random_gauss(w_y)

                positions(i+1,1) = positions(i,1) + v_self*cos(phi(i))*dt + sqrt(2*D_T*dt)*real(w_x,8)
                positions(i+1,2) = positions(i,2) + v_self*sin(phi(i))*dt + sqrt(2*D_T*dt)*real(w_y,8)
                phi(i+1) = phi(i) + omega*dt + sqrt(2*D_R*dt)*real(w_phi,8)
                
                write(unit=unit_output, fmt=*) time(i+1), positions(i+1,1), positions(i+1,2),&
                        phi(i+1)
        end do
end subroutine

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

subroutine square_boundary_conditions(i, positions, L)
        implicit none
        integer(8), intent(in) :: i
        real(8), intent(inout), allocatable :: positions(:,:)
        real(8), intent(in) :: L

        if (abs(positions(i,1) .gt. L/2) then
                positions(i,1) = sign(positions(i,1))*(L - abs(positions(i,1)))
        end if

        if (abs(positions(i,2)) .gt. L/2) then
                positions(i,2) = sign(positions(i,2))*(L - abs(positions(i,2)))
        end if
end subroutine

subroutine circle_boundary_conditions(i, positions, phi, L)
        implicit none
        integer(8), intent(in) :: i
        real(8), intent(inout), allocatable :: positions(:,:), phi(:)
        real(8), intent(in) :: L
        
        r = sqrt(sum(positions(i,:)**2))

        if (r .gt. L) then
                point(:) = 
                new_position(:) = positions(i,:) - 2*((positions(i,:)-point(:))*normal)*normal
        end if
end subroutine
