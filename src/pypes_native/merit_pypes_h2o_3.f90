! Native normal-mode Taylor expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_h2o_3
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 3
    integer, parameter :: idx1(6,50) = reshape([ &
        1, 1, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 1, 1, 1, 1, 0, 0, &
        1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, &
        1, 1, 1, 1, 2, 0, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 3, 3, &
        1, 1, 1, 2, 0, 0, 1, 1, 1, 2, 2, 0, 1, 1, 1, 2, 2, 2, &
        1, 1, 1, 2, 3, 3, 1, 1, 1, 3, 3, 0, 1, 1, 2, 0, 0, 0, &
        1, 1, 2, 2, 0, 0, 1, 1, 2, 2, 2, 0, 1, 1, 2, 2, 2, 2, &
        1, 1, 2, 2, 3, 3, 1, 1, 2, 3, 3, 0, 1, 1, 3, 3, 0, 0, &
        1, 1, 3, 3, 3, 3, 1, 2, 2, 0, 0, 0, 1, 2, 2, 2, 0, 0, &
        1, 2, 2, 2, 2, 0, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 3, 3, &
        1, 2, 2, 3, 3, 0, 1, 2, 3, 3, 0, 0, 1, 2, 3, 3, 3, 3, &
        1, 3, 0, 0, 0, 0, 1, 3, 3, 0, 0, 0, 1, 3, 3, 3, 3, 0, &
        2, 2, 0, 0, 0, 0, 2, 2, 2, 0, 0, 0, 2, 2, 2, 2, 0, 0, &
        2, 2, 2, 2, 2, 0, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, &
        2, 2, 2, 3, 3, 0, 2, 2, 3, 0, 0, 0, 2, 2, 3, 3, 0, 0, &
        2, 2, 3, 3, 3, 3, 2, 3, 0, 0, 0, 0, 2, 3, 3, 0, 0, 0, &
        2, 3, 3, 3, 3, 0, 3, 3, 0, 0, 0, 0, 3, 3, 3, 0, 0, 0, &
        3, 3, 3, 3, 0, 0, 3, 3, 3, 3, 3, 3], [6,50])
    real(wp), parameter :: c1(50) = [ &
        2.83455623956499989e-05_wp, 1.32413569583666669e-07_wp, -7.05196239083333237e-10_wp, &
        -3.12887804845833306e-11_wp, -3.20861478670833336e-13_wp, 3.31181399990000009e-12_wp, &
        -1.34654291402916675e-10_wp, 8.28858460275000076e-12_wp, 1.19377013970416652e-11_wp, &
        -1.02061901829999991e-08_wp, 3.88254999009166635e-10_wp, -1.08296330752777779e-11_wp, &
        -3.38228066606666643e-11_wp, 4.61628401065833328e-10_wp, 7.03549734234999985e-07_wp, &
        -4.62023290092499982e-08_wp, 1.20237776205833337e-09_wp, -2.34183088129166687e-11_wp, &
        -1.59435055107499994e-10_wp, 4.15316340000000001e-09_wp, -5.67473419762499985e-08_wp, &
        -2.73728327797916660e-11_wp, -2.67475214190499999e-07_wp, 9.55650494109999917e-09_wp, &
        -2.28834852452083346e-10_wp, 4.38852983696666681e-12_wp, 4.59529674593333365e-11_wp, &
        -1.79971377654999993e-09_wp, 5.57584080284999982e-08_wp, 2.91289550635416671e-11_wp, &
        -1.01643953671000006e-20_wp, -9.51997256130000023e-07_wp, -3.77998812277083326e-10_wp, &
        1.52826510540999996e-04_wp, -3.20520783998333324e-06_wp, 4.37638822450000013e-08_wp, &
        -5.36891317744999958e-10_wp, 6.61180510055555626e-12_wp, 1.12564802699583340e-10_wp, &
        -5.77349370337500032e-09_wp, 3.73223892383999994e-20_wp, 2.71320405764999987e-07_wp, &
        1.19596061915416667e-10_wp, 4.74338450462000013e-20_wp, -9.88863363220000025e-06_wp, &
        -3.03405413324999994e-09_wp, 1.61709741865500000e-04_wp, -3.95943786541666629e-20_wp, &
        4.68862569937500016e-08_wp, 8.29707246365277889e-12_wp]

    contains

    !> @brief Evaluate energy and derivatives in released normal coordinates.
    pure subroutine evaluate_native( q, energy, gradient )
        real(wp), intent(in)  :: q(nq)
        real(wp), intent(out) :: energy, gradient(nq)
        energy = 0.0_wp
        gradient = 0.0_wp
        call accumulate(q, idx1, c1, energy, gradient)
    end subroutine evaluate_native

    !> @brief Accumulate monomials without division at zero displacement.
    pure subroutine accumulate( q, idx, c, energy, gradient )
        real(wp), intent(in)    :: q(:), c(:)
        integer, intent(in)     :: idx(:,:)
        real(wp), intent(inout) :: energy, gradient(:)
        real(wp) :: term, factors(size(idx,1))
        integer :: i, j, k
        do i = 1, size(c)
            factors = 1.0_wp
            do j = 1, size(idx,1)
                k = idx(j,i)
                if( k == 0 ) exit
                factors(j) = q(k)
            enddo
            energy = energy + c(i)*product(factors)
            do j = 1, size(idx,1)
                k = idx(j,i)
                if( k == 0 ) exit
                term = c(i)*product(factors(:j-1))*product(factors(j+1:))
                gradient(k) = gradient(k) + term
            enddo
        enddo
    end subroutine accumulate
end module merit_pypes_h2o_3
