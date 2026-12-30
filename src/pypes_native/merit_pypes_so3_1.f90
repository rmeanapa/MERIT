! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_so3_1
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 6
    integer, parameter :: idx1(4,64) = reshape([ &
        1, 1, 0, 0, 2, 2, 0, 0, 3, 3, 0, 0, 4, 3, 0, 0, 4, 4, &
        0, 0, 5, 5, 0, 0, 6, 5, 0, 0, 6, 6, 0, 0, 1, 1, 1, 0, &
        2, 2, 1, 0, 3, 3, 1, 0, 4, 3, 1, 0, 4, 4, 1, 0, 3, 3, &
        3, 0, 4, 3, 3, 0, 4, 4, 3, 0, 4, 4, 4, 0, 5, 5, 1, 0, &
        5, 5, 4, 0, 6, 5, 1, 0, 6, 6, 1, 0, 6, 6, 3, 0, 5, 5, &
        3, 0, 6, 5, 3, 0, 6, 5, 4, 0, 6, 6, 4, 0, 1, 1, 1, 1, &
        2, 2, 1, 1, 2, 2, 2, 2, 3, 3, 1, 1, 4, 3, 1, 1, 4, 4, &
        1, 1, 3, 3, 2, 2, 4, 3, 2, 2, 4, 4, 2, 2, 3, 3, 3, 1, &
        4, 3, 3, 1, 4, 4, 3, 1, 4, 4, 4, 1, 3, 3, 3, 3, 4, 3, &
        3, 3, 4, 4, 3, 3, 4, 4, 4, 3, 4, 4, 4, 4, 6, 6, 3, 3, &
        6, 5, 4, 3, 5, 5, 1, 1, 5, 5, 2, 2, 5, 5, 3, 1, 5, 5, &
        3, 3, 5, 5, 4, 1, 5, 5, 4, 3, 5, 5, 4, 4, 5, 5, 5, 5, &
        6, 5, 1, 1, 6, 5, 2, 2, 6, 5, 3, 1, 6, 5, 4, 1, 6, 5, &
        4, 4, 6, 5, 5, 5, 6, 5, 3, 3, 6, 6, 1, 1, 6, 6, 2, 2, &
        6, 6, 3, 1], [4,64])
    real(wp), parameter :: c1(64) = [ &
        1.26311538170000004e+00_wp, 2.47669225000000000e-02_wp, 1.24780462569999995e+00_wp, &
        -8.33555730000000022e-02_wp, 1.46232748200000012e-01_wp, 1.24780462569999995e+00_wp, &
        -8.33555730000000022e-02_wp, 1.46232748200000012e-01_wp, -1.74957896590000006e+00_wp, &
        -4.59278908000000027e-02_wp, -4.94953945920000038e+00_wp, 2.41256998400000006e-01_wp, &
        -2.33901971600000008e-01_wp, -1.14591585999999990e+00_wp, -7.47849639999999954e-02_wp, &
        8.74879333000000009e-02_wp, -3.59328093000000001e-02_wp, -4.94953945920000038e+00_wp, &
        7.47849639999999954e-02_wp, 2.41256998400000006e-01_wp, -2.33901971600000008e-01_wp, &
        -8.74879333000000009e-02_wp, 3.43774757999999991e+00_wp, 1.49569927999999991e-01_wp, &
        -1.74975866600000002e-01_wp, 1.07798427899999993e-01_wp, 1.40578322320000004e+00_wp, &
        3.01554337000000013e-02_wp, 1.76877770000000004e-03_wp, 7.73570150160000036e+00_wp, &
        -2.52646259500000026e-01_wp, 1.63726099300000011e-01_wp, -2.31466401999999988e-02_wp, &
        -2.77168510000000007e-02_wp, 2.07535322000000008e-02_wp, 3.58703384030000016e+00_wp, &
        1.80244796900000004e-01_wp, -1.08354925000000005e-01_wp, 6.09816197999999976e-02_wp, &
        1.95059186580000010e+00_wp, 1.87166430999999994e-02_wp, 4.87261786000000030e-02_wp, &
        -6.65844861000000066e-02_wp, 2.97167919999999988e-02_wp, -9.30413080000000031e-02_wp, &
        2.83534973199999984e-01_wp, 7.73570150160000036e+00_wp, -2.31466401999999988e-02_wp, &
        -1.07611015209000005e+01_wp, 3.90118373160000020e+00_wp, -1.80244796900000004e-01_wp, &
        1.87166430999999994e-02_wp, -9.30413080000000031e-02_wp, 1.95059186580000010e+00_wp, &
        -2.52646259500000026e-01_wp, -2.77168510000000007e-02_wp, -3.60489593800000008e-01_wp, &
        2.16709850000000009e-01_wp, -6.65844861000000066e-02_wp, 1.87166430999999994e-02_wp, &
        1.87166430999999994e-02_wp, 1.63726099300000011e-01_wp, 2.07535322000000008e-02_wp, &
        1.08354925000000005e-01_wp]
    integer, parameter :: idx2(4,6) = reshape([ &
        6, 6, 4, 1, 6, 6, 4, 3, 6, 6, 4, 4, 6, 6, 5, 5, 6, 6, &
        6, 5, 6, 6, 6, 6], [4,6])
    real(wp), parameter :: c2(6) = [ &
        -1.82944859399999993e-01_wp, -6.65844861000000066e-02_wp, 5.94335839999999976e-02_wp, &
        4.87261786000000030e-02_wp, -6.65844861000000066e-02_wp, 2.97167919999999988e-02_wp]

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
        real(wp), intent(in) :: q(9)
        real(wp), intent(out) :: energy, gradient(9)
        real(wp) :: v(nq), dv(nq), jac(9,nq)
        real(wp) :: u1
        real(wp) :: u2
        real(wp) :: u3
        real(wp) :: u4
        real(wp) :: u5
        real(wp) :: u6
        real(wp) :: u7
        real(wp) :: u8
        real(wp) :: u9
        u1 = q(1)
        u2 = q(2)
        u3 = q(3)
        u4 = q(4)
        u5 = q(5)
        u6 = q(6)
        u7 = q(7)
        u8 = q(8)
        u9 = q(9)
        jac = 0.0_wp
        v(1) = 0.305520605173677e0_wp*u1 + 0.305520605173677e0_wp*u2 + &
            0.305520605173677e0_wp*u3 - 2.46980872790008e0_wp
        v(2) = u7 + u8 + u9
        v(3) = 0.43207138342105e0_wp*u1 - 0.216035691710525e0_wp*u2 - &
            0.216035691710525e0_wp*u3
        v(4) = 0.816496580927726e0_wp*u4 - 0.408248290463863e0_wp*u5 - &
            0.408248290463863e0_wp*u6
        v(5) = 0.374184794290916e0_wp*u2 - 0.374184794290916e0_wp*u3
        v(6) = 0.707106781186547e0_wp*u5 - 0.707106781186547e0_wp*u6
        jac(1,1) = 0.305520605173677e0_wp
        jac(1,3) = 0.43207138342105e0_wp
        jac(2,1) = 0.305520605173677e0_wp
        jac(2,3) = -0.216035691710525e0_wp
        jac(2,5) = 0.374184794290916e0_wp
        jac(3,1) = 0.305520605173677e0_wp
        jac(3,3) = -0.216035691710525e0_wp
        jac(3,5) = -0.374184794290916e0_wp
        jac(4,4) = 0.816496580927726e0_wp
        jac(5,4) = -0.408248290463863e0_wp
        jac(5,6) = 0.707106781186547e0_wp
        jac(6,4) = -0.408248290463863e0_wp
        jac(6,6) = -0.707106781186547e0_wp
        jac(7,2) = 1
        jac(8,2) = 1
        jac(9,2) = 1
        call polynomial(v,energy,dv)
        energy = energy*1.00000000000000000e+00_wp
        gradient = matmul(jac,dv)*1.00000000000000000e+00_wp
    end subroutine evaluate_native
end module merit_pypes_so3_1
