subroutine mean_squared_displacement(positions, time, msd)
        implicit none
        real(8), intent(in), allocatable :: positions(:,:), time(:)
        real(8), intent(inout), allocatable :: msd(:)
        integer :: j, m, n_points
        real(8) :: msd_temp, diff2
        
        n_points = size(time)

        do m = 1, n_points - 1 
                msd_temp = 0
                do j = 1, n_points - m
                        diff2 = sum((positions(j+m,:)-positions(j,:))**2) 
                        msd_temp = msd_temp + diff2
                end do
                msd(m) = msd_temp/real(n_points-m,8)
        end do
end subroutine
