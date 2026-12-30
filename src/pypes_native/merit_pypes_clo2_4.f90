! Native normal-mode Taylor expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_clo2_4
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
        2.15477621582999987e-06_wp, 4.02427453620000026e-09_wp, 3.10941269611250004e-12_wp, &
        -3.81542982269166688e-14_wp, -2.56488593441666674e-16_wp, -6.74185063111666591e-16_wp, &
        -2.33890307252916659e-13_wp, 1.12663292261250004e-15_wp, 2.78265330049999992e-15_wp, &
        -2.14894588058333351e-11_wp, -2.30808293962499971e-13_wp, 2.15151269737777787e-15_wp, &
        8.31787012392499911e-15_wp, -2.59905647924166638e-13_wp, 3.17699769748000003e-10_wp, &
        -1.18529632175999992e-10_wp, 6.56008406887500018e-13_wp, -2.49678704181249966e-15_wp, &
        -3.34261886379999986e-14_wp, 4.50337143397500016e-12_wp, -2.70575317317500007e-10_wp, &
        -9.75032353995833355e-15_wp, 1.61066877387999998e-08_wp, -1.85318299413333331e-10_wp, &
        9.08374167354166622e-13_wp, -3.26888672204166664e-15_wp, -2.95914083786666662e-14_wp, &
        4.15516538267500027e-12_wp, -3.00405142662500016e-10_wp, 2.90154055347083308e-15_wp, &
        1.07307013767500005e-08_wp, -5.83583804241666662e-13_wp, 9.56928060949999961e-06_wp, &
        -5.70719301848333365e-08_wp, 1.83669049995416675e-10_wp, -4.56137774018333352e-13_wp, &
        7.48532527963888862e-16_wp, 2.06811676367708338e-14_wp, -7.25972256583333385e-12_wp, &
        1.62598730836500007e-09_wp, 3.70333208056250037e-14_wp, -2.31264795117999999e-07_wp, &
        -5.64901303783333411e-12_wp, 1.32033505267000007e-05_wp, 3.92235847716250026e-10_wp, &
        2.50278833643055556e-15_wp]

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
end module merit_pypes_clo2_4
