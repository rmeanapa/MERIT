! Native normal-mode Taylor expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_pf2_2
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
        1.78466947794500010e-06_wp, 4.21897030458333338e-09_wp, 1.26416395809583338e-11_wp, &
        -2.57727951920000025e-14_wp, -3.98245703083333301e-16_wp, -8.15412288371666701e-16_wp, &
        -2.72873102578333329e-13_wp, 2.12601061335416665e-15_wp, 2.66560369635416641e-15_wp, &
        -2.79836842805000029e-11_wp, -1.75100928471666666e-13_wp, 4.80190479347222266e-15_wp, &
        2.97369881045833331e-15_wp, 1.63349709572500013e-13_wp, 5.28208703985000026e-09_wp, &
        -1.13971280323749998e-10_wp, 8.09212338743333319e-13_wp, 2.68066652972916686e-16_wp, &
        -2.44462594138750006e-14_wp, 3.62839892080000009e-12_wp, -2.10592109096000012e-10_wp, &
        -3.94690531670833364e-15_wp, 1.77633594163499994e-08_wp, -1.78422360533333342e-10_wp, &
        9.75198464870833372e-13_wp, -2.19587703987499970e-15_wp, -1.34116417756666664e-14_wp, &
        1.65635251373250006e-12_wp, -4.61831417183499970e-11_wp, 8.32099078733333243e-15_wp, &
        -4.42643475587000021e-09_wp, -5.75771064516666724e-13_wp, 1.09947668113000006e-05_wp, &
        -5.00981823278333305e-08_wp, 1.34915041097083330e-10_wp, -2.24515576483333335e-13_wp, &
        3.48204053086111108e-16_wp, 1.67624922650416688e-14_wp, -6.19967824348333330e-12_wp, &
        1.29366135449250008e-09_wp, 2.16983207620833321e-14_wp, -1.85883522349499994e-07_wp, &
        -3.35420227731666641e-12_wp, 1.18930579297999996e-05_wp, 2.21297023899166672e-10_wp, &
        1.03349261941249986e-15_wp]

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
end module merit_pypes_pf2_2
