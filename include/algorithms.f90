subroutine dynamics(n_points, positions, phi, time, dt, omega, v_self, D_T, D_R, unit_output, system, L)
        implicit none
        integer(8), intent(in) :: n_points, unit_output, system
        real(8), intent(inout), allocatable :: positions(:,:), phi(:), time(:)
        real(8), intent(in) :: dt, omega, v_self, D_T, D_R, L
        real :: w_phi, w_x, w_y
        integer(8) :: i

        do i = 1, n_points - 1
                call random_gauss(w_phi)
                call random_gauss(w_x)
                call random_gauss(w_y)

                positions(i+1,1) = positions(i,1) + v_self*cos(phi(i))*dt + sqrt(2*D_T*dt)*real(w_x,8)
                positions(i+1,2) = positions(i,2) + v_self*sin(phi(i))*dt + sqrt(2*D_T*dt)*real(w_y,8)
                phi(i+1) = phi(i) + omega*dt + sqrt(2*D_R*dt)*real(w_phi,8)
                
                if (system .ne. 0) then
                        if (system .eq. 1) then
                                call square_boundary_conditions(i+1, positions, L)
                        else if (system .eq. 2) then
                                call circle_boundary_conditions(i+1, positions, phi, L, dt, v_self)
                        else
                                print*, 'System type not valid! Refer to parameters.nml file to correct it. Terminating run.'
                                stop
                        end if
                end if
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

        if (abs(positions(i,1)) .gt. L/2) then
                positions(i,1) = sign(positions(i,1), real(1,8))*(L - abs(positions(i,1)))
        end if

        if (abs(positions(i,2)) .gt. L/2) then
                positions(i,2) = sign(positions(i,2), real(1,8))*(L - abs(positions(i,2)))
        end if
end subroutine

subroutine circle_boundary_conditions(i, positions, phi, L, dt, v_self)
    implicit none
    integer(8), intent(in) :: i
    real(8), intent(inout), allocatable :: positions(:,:), phi(:)
    real(8), intent(in) :: L, dt, v_self
    
    real(8) :: r, r_prev, f, discriminant
    real(8) :: dx, dy, vx, vy
    real(8) :: nx, ny, dot_product
    real(8) :: x_wall, y_wall, remaining_time
    real(8) :: dx_remaining, dy_remaining
    real(8) :: a, b, c
    
    r = sqrt(positions(i,1)**2 + positions(i,2)**2)
    
    if (r .le. L) return
    
    dx = positions(i,1) - positions(i-1,1)
    dy = positions(i,2) - positions(i-1,2)
    
    a = dx**2 + dy**2
    b = 2.0d0 * (positions(i-1,1)*dx + positions(i-1,2)*dy)
    c = positions(i-1,1)**2 + positions(i-1,2)**2 - L**2
    
    discriminant = b**2 - 4.0d0*a*c
    
    if (discriminant .lt. 0.0d0) then
        positions(i,1) = positions(i,1) * L / r
        positions(i,2) = positions(i,2) * L / r
        return
    end if
    
    f = (-b - sqrt(discriminant)) / (2.0d0*a)
    if (f .lt. 0.0d0 .or. f .gt. 1.0d0) then
        f = (-b + sqrt(discriminant)) / (2.0d0*a)
    end if
    f = max(0.0d0, min(f, 1.0d0))
    
    x_wall = positions(i-1,1) + f * dx
    y_wall = positions(i-1,2) + f * dy
    
    r = sqrt(x_wall**2 + y_wall**2)
    nx = x_wall / r
    ny = y_wall / r
    
    vx = dx / dt
    vy = dy / dt
    
    dot_product = vx * nx + vy * ny
    vx = vx - 2.0d0 * dot_product * nx
    vy = vy - 2.0d0 * dot_product * ny
    
    remaining_time = (1.0d0 - f) * dt
    dx_remaining = vx * remaining_time
    dy_remaining = vy * remaining_time
    
    positions(i,1) = x_wall + dx_remaining
    positions(i,2) = y_wall + dy_remaining
    
    r = sqrt(positions(i,1)**2 + positions(i,2)**2)
    if (r .gt. L) then
        positions(i,1) = positions(i,1) * L / r
        positions(i,2) = positions(i,2) * L / r
    end if
end subroutine circle_boundary_conditions
