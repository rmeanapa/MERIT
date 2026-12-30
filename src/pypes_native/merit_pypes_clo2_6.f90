! Native normal-mode Taylor expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_clo2_6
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
        2.62245996843000002e-06_wp, 3.75351306550000018e-09_wp, -1.44732751274166683e-12_wp, &
        -6.87797258789166639e-14_wp, -2.35548373180555577e-16_wp, 1.65529198075833328e-16_wp, &
        -1.50052717002083336e-13_wp, 4.41138750335416689e-15_wp, 6.35319328972916630e-15_wp, &
        -4.62783258108333296e-11_wp, -1.26650339502499996e-13_wp, 5.98468747605555534e-15_wp, &
        6.90032491204166667e-15_wp, 3.06150653429999967e-13_wp, -2.26651737636499994e-09_wp, &
        -1.56216420131500010e-10_wp, 1.90875160154999999e-12_wp, -5.36267221229166738e-15_wp, &
        -6.08669333941250059e-14_wp, 7.63908072800000052e-12_wp, -4.34094550375000004e-10_wp, &
        -1.30504349482916657e-14_wp, 1.29553185679000005e-08_wp, -2.16831932481666644e-10_wp, &
        1.09663059972083329e-12_wp, -4.46485320444166652e-15_wp, -2.68432884130000020e-14_wp, &
        3.90265647960000009e-12_wp, -1.48073834153499999e-10_wp, 1.21265742477916669e-14_wp, &
        -2.61591441578500002e-09_wp, -5.70275019554166697e-13_wp, 1.09652886506000000e-05_wp, &
        -7.20794495435000081e-08_wp, 2.48238436530833351e-10_wp, -5.56743046615833419e-13_wp, &
        1.44287713290277765e-16_wp, 1.50877971522291687e-14_wp, -1.19903970989166667e-11_wp, &
        2.17897668920499981e-09_wp, 2.57082250264583310e-14_wp, -3.13127873193000016e-07_wp, &
        -7.60246609600000032e-12_wp, 1.75645048313000000e-05_wp, 5.12047174312499933e-10_wp, &
        1.59434830684722221e-15_wp]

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
end module merit_pypes_clo2_6
