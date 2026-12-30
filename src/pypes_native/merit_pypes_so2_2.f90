! Native normal-mode Taylor expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_so2_2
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
        2.80619401998000010e-06_wp, 3.70972106521666670e-09_wp, 1.82032400414166662e-12_wp, &
        -7.79190338357500036e-14_wp, -3.69113394409722232e-16_wp, 1.21432498551666664e-16_wp, &
        -3.02767094043333341e-13_wp, 4.57732860720833330e-15_wp, 5.69644260224999958e-15_wp, &
        -3.12772471278333333e-11_wp, -1.92091530787500007e-13_wp, 6.87314617877777754e-15_wp, &
        3.78346201565833340e-15_wp, 3.06769860113333351e-13_wp, 7.14506743730000037e-09_wp, &
        -2.12742652444999995e-10_wp, 1.60460267222500007e-12_wp, -2.65574221835416639e-15_wp, &
        -5.65984160741250005e-14_wp, 7.43900807702500026e-12_wp, -4.36252421977499997e-10_wp, &
        -1.15876677427083342e-14_wp, 2.12583144894499997e-08_wp, -2.37119094736666695e-10_wp, &
        1.46079063614166648e-12_wp, -4.20639465205000027e-15_wp, -2.65571495544166647e-14_wp, &
        3.02986123832500006e-12_wp, -1.06845719781000000e-10_wp, 1.23451898500416682e-14_wp, &
        -4.00292811445499999e-09_wp, -1.09181709705416672e-12_wp, 1.40071133964000003e-05_wp, &
        -7.55437216480000025e-08_wp, 2.30814615246250024e-10_wp, -4.17583956417499970e-13_wp, &
        4.67452629127777750e-16_wp, 2.55161832420833349e-14_wp, -1.03167717660000000e-11_wp, &
        2.21552108037750007e-09_wp, 3.97873178210416626e-14_wp, -3.22498506606500011e-07_wp, &
        -6.90466335233333323e-12_wp, 1.94513406307999987e-05_wp, 4.87768212599999943e-10_wp, &
        2.61644883856944449e-15_wp]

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
end module merit_pypes_so2_2
