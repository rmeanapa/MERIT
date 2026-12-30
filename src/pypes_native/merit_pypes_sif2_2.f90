! Native normal-mode Taylor expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_sif2_2
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 3
    integer, parameter :: idx1(6,46) = reshape([ &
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
        1, 3, 3, 0, 0, 0, 1, 3, 3, 3, 3, 0, 2, 2, 0, 0, 0, 0, &
        2, 2, 2, 0, 0, 0, 2, 2, 2, 2, 0, 0, 2, 2, 2, 2, 2, 0, &
        2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 2, 2, 2, 3, 3, 0, &
        2, 2, 3, 3, 0, 0, 2, 2, 3, 3, 3, 3, 2, 3, 3, 0, 0, 0, &
        2, 3, 3, 3, 3, 0, 3, 3, 0, 0, 0, 0, 3, 3, 3, 3, 0, 0, &
        3, 3, 3, 3, 3, 3], [6,46])
    real(wp), parameter :: c1(46) = [ &
        1.24792794128000006e-06_wp, 3.02346517066666652e-09_wp, 9.12182663595833385e-12_wp, &
        -1.78973228986666679e-14_wp, -2.85550804688888916e-16_wp, -6.97831784529166609e-16_wp, &
        -1.90155013328333327e-13_wp, 1.16340060303958325e-15_wp, 1.58336429532916678e-15_wp, &
        -1.48380882744999980e-11_wp, -1.61846932748333356e-13_wp, 3.13564300244444453e-15_wp, &
        2.28540898363333317e-15_wp, 1.07573518172500012e-13_wp, 4.14185109438500004e-09_wp, &
        -7.29056927899999988e-11_wp, 5.06137628714166607e-13_wp, 2.02157524896249992e-16_wp, &
        -1.42378858767500002e-14_wp, 2.30064978667499980e-12_wp, -1.32715334690250003e-10_wp, &
        -2.24482452449999988e-15_wp, 1.38575609360499999e-08_wp, -1.27538428266999998e-10_wp, &
        6.02877793812499989e-13_wp, -1.51563876695833333e-15_wp, -9.02965678566666622e-15_wp, &
        1.34788235782749992e-12_wp, -3.44582109111000022e-11_wp, 5.63720755762500053e-15_wp, &
        -3.12101068209499981e-09_wp, -4.47544035420833303e-13_wp, 7.82854376735000051e-06_wp, &
        -3.42141100591666673e-08_wp, 8.98900445512499999e-11_wp, -1.67669678522499990e-13_wp, &
        2.25745791702777799e-16_wp, 1.11173711597291675e-14_wp, -4.05214170615000012e-12_wp, &
        8.87796930520000008e-10_wp, 1.45653381747708316e-14_wp, -1.28260487903500006e-07_wp, &
        -2.19532805380416666e-12_wp, 8.12280519419999927e-06_wp, 1.43466998240833334e-10_wp, &
        5.87269604290277766e-16_wp]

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
end module merit_pypes_sif2_2
