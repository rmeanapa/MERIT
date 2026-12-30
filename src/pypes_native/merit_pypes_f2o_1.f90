! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_f2o_1
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 3
    integer, parameter :: idx1(4,31) = reshape([ &
        2, 2, 2, 3, 2, 2, 2, 2, 1, 2, 2, 0, 1, 2, 3, 0, 3, 3, &
        0, 0, 1, 1, 1, 0, 1, 1, 2, 0, 1, 1, 3, 0, 2, 3, 3, 0, &
        2, 2, 2, 0, 2, 2, 3, 0, 1, 2, 2, 3, 1, 2, 2, 2, 1, 1, &
        2, 3, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 0, 2, 3, 3, 3, &
        1, 2, 3, 3, 1, 1, 3, 3, 2, 3, 0, 0, 2, 2, 0, 0, 1, 3, &
        3, 3, 1, 3, 3, 0, 1, 1, 2, 2, 1, 3, 0, 0, 1, 2, 0, 0, &
        1, 1, 0, 0, 1, 1, 1, 3, 1, 1, 1, 2, 1, 1, 1, 1], [4,31])
    real(wp), parameter :: c1(31) = [ &
        6.51666666667000016e-01_wp, 6.20875000000000021e+00_wp, -8.73999999999999999e-01_wp, &
        -4.26999999999999991e-01_wp, 7.51499999999999946e-01_wp, -4.87083333333000024e+00_wp, &
        -8.73999999999999999e-01_wp, -6.74499999999999988e-01_wp, -1.38799999999999990e+00_wp, &
        -4.87083333333000024e+00_wp, -6.74499999999999988e-01_wp, 1.33499999999999996e+00_wp, &
        7.83333333333000037e-01_wp, 1.33499999999999996e+00_wp, 9.05000000000000027e-01_wp, &
        6.49166666666999959e-01_wp, -5.73999999999999955e-01_wp, 1.19166666666999999e+00_wp, &
        3.20000000000000018e+00_wp, 9.05000000000000027e-01_wp, 2.10999999999999993e-01_wp, &
        2.11850000000000005e+00_wp, 1.19166666666999999e+00_wp, -1.38799999999999990e+00_wp, &
        4.27499999999999991e-01_wp, 2.10999999999999993e-01_wp, 8.00000000000000044e-01_wp, &
        2.11850000000000005e+00_wp, 6.51666666667000016e-01_wp, 7.83333333333000037e-01_wp, &
        6.20875000000000021e+00_wp]

    contains

    !> @brief Evaluate energy and derivatives in released normal coordinates.
    pure subroutine polynomial( q, energy, gradient )
        real(wp), intent(in)  :: q(nq)
        real(wp), intent(out) :: energy, gradient(nq)
        energy = 0.0_wp
        gradient = 0.0_wp
        call accumulate(q, idx1, c1, energy, gradient)
    end subroutine polynomial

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
    !> @brief Evaluate hartree energy and derivatives in native PyPES internal coordinates.
    pure subroutine evaluate_native( q, energy, gradient )
        real(wp), intent(in) :: q(3)
        real(wp), intent(out) :: energy, gradient(3)
        real(wp) :: v(nq), dv(nq), jac(3,nq)
        real(wp) :: u1
        real(wp) :: u2
        real(wp) :: u3
        u1 = q(1)
        u2 = q(2)
        u3 = q(3)
        jac = 0.0_wp
        v(1) = 0.52917721092e0_wp*u1 - 1.4036e0_wp
        v(2) = 0.52917721092e0_wp*u2 - 1.4036e0_wp
        v(3) = u3 - 1.79943445880615e0_wp
        jac(1,1) = 0.52917721092e0_wp
        jac(2,2) = 0.52917721092e0_wp
        jac(3,3) = 1
        call polynomial(v,energy,dv)
        energy = energy*2.29371247947993212e-01_wp
        gradient = matmul(jac,dv)*2.29371247947993212e-01_wp
    end subroutine evaluate_native
end module merit_pypes_f2o_1
