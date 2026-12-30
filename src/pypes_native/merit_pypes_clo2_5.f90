! Native normal-mode Taylor expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_clo2_5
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
        8.61513243669999992e-07_wp, 2.75735291371666697e-09_wp, 4.39736246087500001e-12_wp, &
        -3.53269921677499989e-15_wp, -4.09495104148611124e-17_wp, 2.70304869602499976e-16_wp, &
        1.84142468976875011e-16_wp, 9.71223947545833386e-14_wp, 2.45288970274999994e-16_wp, &
        -1.91733451224166651e-13_wp, -2.28771539644166664e-15_wp, 1.87673085115000019e-11_wp, &
        -5.22211527044999999e-15_wp, -1.72654209414999992e-16_wp, -4.07132951717500016e-11_wp, &
        -3.37888576214583334e-15_wp, -7.19260745712499970e-13_wp, -4.80004140844999988e-15_wp, &
        -5.51143622310000003e-10_wp, -4.36511586077499997e-11_wp, -2.41489132831666637e-13_wp, &
        -5.56568872412499938e-16_wp, 7.40746393495000007e-09_wp, -5.22056623204166676e-14_wp, &
        2.59827989552916682e-15_wp, 1.77874933679499999e-10_wp, 1.25324066891499992e-12_wp, &
        9.30724324949999901e-15_wp, 7.56835896179999923e-09_wp, 7.53591430568333327e-11_wp, &
        3.90306936220000030e-13_wp, 1.43806114842500009e-15_wp, 1.82407977562000000e-06_wp, &
        2.36831427703749989e-10_wp, 1.50266297990277773e-15_wp, 2.53364757529583342e-12_wp, &
        2.08830497983333310e-14_wp, 5.29567490270000008e-08_wp, 4.90799077542499999e-10_wp, &
        1.95979651421666654e-12_wp, 1.16177574861458324e-14_wp, 5.38740042435000008e-06_wp, &
        2.92726559268333334e-08_wp, 9.14671448587500005e-11_wp, 1.34392201163333332e-13_wp, &
        4.14536923898611128e-16_wp]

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
end module merit_pypes_clo2_5
