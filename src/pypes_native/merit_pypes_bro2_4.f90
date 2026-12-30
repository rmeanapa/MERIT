! Native normal-mode Taylor expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_bro2_4
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 3
    integer, parameter :: idx1(6,46) = reshape([ &
        1, 1, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 1, 1, 1, 1, 0, 0, &
        1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, &
        1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 3, 0, 1, 1, 1, 1, 3, 3, &
        1, 1, 1, 2, 2, 0, 1, 1, 1, 2, 2, 3, 1, 1, 1, 3, 0, 0, &
        1, 1, 1, 3, 3, 0, 1, 1, 1, 3, 3, 3, 1, 1, 2, 2, 0, 0, &
        1, 1, 2, 2, 2, 2, 1, 1, 2, 2, 3, 0, 1, 1, 2, 2, 3, 3, &
        1, 1, 3, 0, 0, 0, 1, 1, 3, 3, 0, 0, 1, 1, 3, 3, 3, 0, &
        1, 1, 3, 3, 3, 3, 1, 2, 2, 0, 0, 0, 1, 2, 2, 2, 2, 0, &
        1, 2, 2, 2, 2, 3, 1, 2, 2, 3, 0, 0, 1, 2, 2, 3, 3, 0, &
        1, 2, 2, 3, 3, 3, 1, 3, 3, 0, 0, 0, 1, 3, 3, 3, 0, 0, &
        1, 3, 3, 3, 3, 0, 1, 3, 3, 3, 3, 3, 2, 2, 0, 0, 0, 0, &
        2, 2, 2, 2, 0, 0, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 0, &
        2, 2, 2, 2, 3, 3, 2, 2, 3, 0, 0, 0, 2, 2, 3, 3, 0, 0, &
        2, 2, 3, 3, 3, 0, 2, 2, 3, 3, 3, 3, 3, 3, 0, 0, 0, 0, &
        3, 3, 3, 0, 0, 0, 3, 3, 3, 3, 0, 0, 3, 3, 3, 3, 3, 0, &
        3, 3, 3, 3, 3, 3], [6,46])
    real(wp), parameter :: c1(46) = [ &
        4.69949171184499982e-07_wp, 1.23669540801000001e-09_wp, 1.58109203342916657e-12_wp, &
        -1.30870027087500008e-15_wp, -7.25451310840277807e-18_wp, 5.10880601185833335e-17_wp, &
        1.22829369502708328e-16_wp, 3.90519296383333337e-14_wp, 2.50500638979166668e-16_wp, &
        -7.28517977974166744e-14_wp, -8.43817254133333324e-16_wp, 8.72078341916666646e-12_wp, &
        1.86760634604166678e-14_wp, -9.21128672269444340e-17_wp, -2.51164259457500005e-11_wp, &
        -1.25098280452291660e-15_wp, -4.79629564962500020e-13_wp, -3.41605795046250019e-15_wp, &
        -1.46806729865999992e-09_wp, -3.02116688050000018e-11_wp, -1.72955592991666682e-13_wp, &
        -4.76568563333333268e-16_wp, 2.96740507532999985e-09_wp, 2.27333756329166691e-14_wp, &
        5.52455723391666628e-16_wp, 7.10116846710000063e-11_wp, 4.51475900457500013e-13_wp, &
        2.39210105893333361e-15_wp, 3.13442772180999989e-09_wp, 2.54478370026666641e-11_wp, &
        1.29907117827083331e-13_wp, 4.26032038318333311e-16_wp, 2.07108270199000003e-06_wp, &
        1.12551212898333335e-10_wp, 4.68523267468055543e-16_wp, 1.11008688901249994e-12_wp, &
        6.31317790518750055e-15_wp, 3.57544421258999985e-08_wp, 3.13519992070000019e-10_wp, &
        1.19661614133333328e-12_wp, 4.02437693008333358e-15_wp, 4.27465695991999992e-06_wp, &
        2.05926394063333335e-08_wp, 6.14553024537499921e-11_wp, 1.07469554124999996e-13_wp, &
        1.95050678306944467e-16_wp]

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
end module merit_pypes_bro2_4
