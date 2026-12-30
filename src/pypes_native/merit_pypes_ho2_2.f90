! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_ho2_2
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
        7.31666666666999976e-01_wp, 2.08324999999999996e+01_wp, -1.85450000000000004e+00_wp, &
        -5.41999999999999982e-02_wp, 5.74094499999999952e-01_wp, -6.79961666667000042e+00_wp, &
        6.49349999999999983e-01_wp, -6.91999999999999976e-02_wp, -1.14224999999999999e+00_wp, &
        -1.30673833333000005e+01_wp, -1.35529999999999995e+00_wp, 6.35000000000000009e-01_wp, &
        4.19500000000000028e+00_wp, -1.31499999999999995e+00_wp, 1.41500000000000004e+00_wp, &
        -8.79166666667000052e-02_wp, -1.75766666666999999e-01_wp, 4.00000000000000008e-02_wp, &
        -9.69999999999999973e-01_wp, -1.27500000000000002e-01_wp, 7.03500000000000014e-01_wp, &
        5.04906200000000016e+00_wp, 4.55000000000000016e-01_wp, -1.31550000000000000e-01_wp, &
        -1.41999999999999993e+00_wp, -8.05499999999999966e-02_wp, 3.93336000000000019e-01_wp, &
        2.78566799999999981e+00_wp, 2.30000000000000010e-01_wp, -2.43333333333000001e-01_wp, &
        1.05099999999999998e+01_wp]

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
        v(1) = 0.52917721092e0_wp*u1 - 1.0148e0_wp
        v(2) = 0.52917721092e0_wp*u2 - 1.2129e0_wp
        v(3) = u3 - 1.91312520628106e0_wp
        jac(1,1) = 0.52917721092e0_wp
        jac(2,2) = 0.52917721092e0_wp
        jac(3,3) = 1
        call polynomial(v,energy,dv)
        energy = energy*2.29371247947993212e-01_wp
        gradient = matmul(jac,dv)*2.29371247947993212e-01_wp
    end subroutine evaluate_native
end module merit_pypes_ho2_2
