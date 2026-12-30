! Native normal-mode Taylor expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_po2_2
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
        2.23102467423499981e-06_wp, 2.69212215276666672e-09_wp, 4.86513097333333330e-12_wp, &
        -3.24830801254999998e-14_wp, -3.16397189654166670e-16_wp, -3.41409250522499996e-16_wp, &
        -2.53214411434583355e-13_wp, 2.64037432512500010e-15_wp, 3.68212309389583317e-15_wp, &
        -1.13113096266499991e-11_wp, -2.59681748375833301e-13_wp, 4.33446942280555591e-15_wp, &
        1.86605294122499990e-15_wp, 2.00418646345833336e-13_wp, 1.01334874286000000e-08_wp, &
        -1.77273081106999987e-10_wp, 9.84931586708333458e-13_wp, -1.72353687174166680e-15_wp, &
        -3.89318351399999989e-14_wp, 5.21455850947500040e-12_wp, -3.17054141614999983e-10_wp, &
        -7.83181925327083234e-15_wp, 2.03903490453000016e-08_wp, -1.87321796498333340e-10_wp, &
        9.59127027316666599e-13_wp, -2.72905762597499998e-15_wp, -1.79909700900833334e-14_wp, &
        1.96910584069750008e-12_wp, -5.48249481779999986e-11_wp, 8.80996285999999957e-15_wp, &
        -4.18841699801000008e-09_wp, -7.99820028025000038e-13_wp, 1.19257916983000000e-05_wp, &
        -5.70031359941666641e-08_wp, 1.61238092027916661e-10_wp, -3.04809382344166673e-13_wp, &
        3.04249592163888888e-16_wp, 1.68005125137291657e-14_wp, -7.23296709145833344e-12_wp, &
        1.66398698606500007e-09_wp, 2.64878470789583332e-14_wp, -2.48495981384000019e-07_wp, &
        -4.86556465799999932e-12_wp, 1.56487497345000010e-05_wp, 3.57956620053749949e-10_wp, &
        1.71843753355555567e-15_wp]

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
end module merit_pypes_po2_2
