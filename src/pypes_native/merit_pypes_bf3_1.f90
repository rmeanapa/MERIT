! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_bf3_1
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 6
    integer, parameter :: idx1(4,64) = reshape([ &
        4, 4, 5, 0, 5, 5, 0, 0, 1, 4, 4, 5, 1, 4, 6, 0, 6, 6, &
        0, 0, 1, 4, 4, 0, 2, 2, 2, 2, 1, 2, 2, 0, 3, 5, 0, 0, &
        5, 5, 5, 0, 4, 6, 6, 6, 3, 5, 6, 6, 3, 3, 0, 0, 1, 1, &
        1, 0, 4, 6, 0, 0, 3, 3, 4, 4, 1, 4, 5, 6, 4, 4, 4, 4, &
        4, 4, 0, 0, 3, 3, 4, 6, 4, 4, 4, 6, 1, 1, 4, 4, 3, 5, &
        5, 5, 2, 2, 6, 6, 3, 4, 4, 5, 5, 6, 6, 0, 2, 2, 5, 5, &
        4, 4, 6, 6, 2, 2, 4, 4, 2, 2, 4, 6, 2, 2, 3, 3, 2, 2, &
        3, 5, 3, 4, 6, 0, 1, 5, 5, 5, 3, 4, 4, 0, 5, 5, 6, 6, &
        3, 3, 5, 0, 1, 5, 6, 6, 1, 1, 2, 2, 3, 3, 3, 0, 5, 5, &
        5, 5, 3, 6, 6, 0, 2, 2, 0, 0, 1, 1, 5, 5, 3, 5, 5, 0, &
        3, 4, 5, 6, 1, 1, 4, 6, 1, 5, 5, 0, 1, 3, 4, 4, 1, 1, &
        3, 3, 1, 1, 3, 5, 1, 3, 4, 6, 4, 4, 5, 5, 1, 3, 3, 3, &
        4, 5, 6, 0, 3, 3, 5, 5, 3, 3, 6, 6, 1, 3, 3, 5, 6, 6, &
        6, 6, 3, 3, 3, 5, 1, 3, 5, 0, 1, 3, 3, 0, 1, 3, 6, 6, &
        3, 3, 3, 3], [4,64])
    real(wp), parameter :: c1(64) = [ &
        3.37339000000000000e-01_wp, 4.48823000000000027e-01_wp, -9.31830999999999965e-01_wp, &
        1.17866300000000002e+00_wp, 4.48823000000000027e-01_wp, -1.36781749999999995e+01_wp, &
        1.46469999999999989e-01_wp, -4.25057000000000018e-01_wp, -4.71870999999999985e-01_wp, &
        -1.31088000000000010e-01_wp, -3.17139000000000004e-01_wp, -3.17139000000000004e-01_wp, &
        3.50987200000000010e+00_wp, -5.37520699999999962e+00_wp, -4.71870999999999985e-01_wp, &
        1.06136339999999993e+01_wp, 1.42171599999999998e+00_wp, 5.30681699999999967e+00_wp, &
        3.50987200000000010e+00_wp, -1.31768999999999997e-01_wp, -1.31768999999999997e-01_wp, &
        2.23439930000000011e+01_wp, -3.17139000000000004e-01_wp, 4.90941999999999990e-01_wp, &
        -1.31768999999999997e-01_wp, 3.93264000000000002e-01_wp, 4.90941999999999990e-01_wp, &
        2.71880999999999984e-01_wp, 1.65910000000000016e-02_wp, -3.01464000000000010e-01_wp, &
        1.65910000000000016e-02_wp, -3.01464000000000010e-01_wp, 6.74678000000000000e-01_wp, &
        3.03337000000000023e-01_wp, 8.60046600000000083e+00_wp, 2.67656000000000005e-01_wp, &
        -3.37339000000000000e-01_wp, -9.10011000000000014e-01_wp, 4.52629999999999977e-01_wp, &
        -2.86682199999999998e+00_wp, 1.33828000000000003e-01_wp, -2.92022999999999977e-01_wp, &
        3.40183999999999986e-01_wp, 9.54971000000000014e-01_wp, 2.92022999999999977e-01_wp, &
        8.01761999999999975e-01_wp, -1.52935599999999994e+00_wp, -7.74233999999999978e-01_wp, &
        -2.84919720000000005e+01_wp, 2.23439930000000011e+01_wp, -1.52935599999999994e+00_wp, &
        -1.86366199999999993e+00_wp, -1.29000000000000004e-01_wp, 9.49732400000000077e+00_wp, &
        -5.84045999999999954e-01_wp, 2.71880999999999984e-01_wp, -1.29000000000000004e-01_wp, &
        9.31830999999999965e-01_wp, 1.33828000000000003e-01_wp, -1.31768999999999997e-01_wp, &
        1.17866300000000002e+00_wp, -1.36781749999999995e+01_wp, 7.10857999999999990e-01_wp, &
        5.30681699999999967e+00_wp]
    integer, parameter :: idx2(4,6) = reshape([ &
        1, 6, 6, 0, 1, 1, 0, 0, 4, 5, 5, 6, 1, 3, 5, 5, 1, 1, &
        6, 6, 1, 1, 1, 1], [4,6])
    real(wp), parameter :: c2(6) = [ &
        -7.74233999999999978e-01_wp, 4.52634199999999964e+00_wp, -3.17139000000000004e-01_wp, &
        -7.10857999999999990e-01_wp, 9.54971000000000014e-01_wp, 4.18162099999999981e+00_wp]

    contains

    !> @brief Evaluate energy and derivatives in released normal coordinates.
    pure subroutine polynomial( q, energy, gradient )
        real(wp), intent(in)  :: q(nq)
        real(wp), intent(out) :: energy, gradient(nq)
        energy = 0.0_wp
        gradient = 0.0_wp
        call accumulate(q, idx1, c1, energy, gradient)
        call accumulate(q, idx2, c2, energy, gradient)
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
        real(wp), intent(in) :: q(7)
        real(wp), intent(out) :: energy, gradient(7)
        real(wp) :: v(nq), dv(nq), jac(7,nq)
        real(wp) :: u1
        real(wp) :: u2
        real(wp) :: u3
        real(wp) :: u4
        real(wp) :: u5
        real(wp) :: u6
        real(wp) :: u7
        u1 = q(1)
        u2 = q(2)
        u3 = q(3)
        u4 = q(4)
        u5 = q(5)
        u6 = q(6)
        u7 = q(7)
        jac = 0.0_wp
        v(1) = 0.305520605173677e0_wp*u1 + 0.305520605173677e0_wp*u2 + &
            0.305520605173677e0_wp*u3 - 2.27383630017642e0_wp
        v(2) = u7
        v(3) = 0.43207138342105e0_wp*u1 - 0.216035691710525e0_wp*u2 - &
            0.216035691710525e0_wp*u3
        v(4) = 0.374184794290916e0_wp*u2 - 0.374184794290916e0_wp*u3
        v(5) = 0.816496580927726e0_wp*u4 - 0.408248290463863e0_wp*u5 - &
            0.408248290463863e0_wp*u6
        v(6) = 0.707106781186547e0_wp*u5 - 0.707106781186547e0_wp*u6
        jac(1,1) = 0.305520605173677e0_wp
        jac(1,3) = 0.43207138342105e0_wp
        jac(2,1) = 0.305520605173677e0_wp
        jac(2,3) = -0.216035691710525e0_wp
        jac(2,4) = 0.374184794290916e0_wp
        jac(3,1) = 0.305520605173677e0_wp
        jac(3,3) = -0.216035691710525e0_wp
        jac(3,4) = -0.374184794290916e0_wp
        jac(4,5) = 0.816496580927726e0_wp
        jac(5,5) = -0.408248290463863e0_wp
        jac(5,6) = 0.707106781186547e0_wp
        jac(6,5) = -0.408248290463863e0_wp
        jac(6,6) = -0.707106781186547e0_wp
        jac(7,2) = 1
        call polynomial(v,energy,dv)
        energy = energy*2.29371247947993212e-01_wp
        gradient = matmul(jac,dv)*2.29371247947993212e-01_wp
    end subroutine evaluate_native
end module merit_pypes_bf3_1
