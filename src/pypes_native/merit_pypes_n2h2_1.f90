! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_n2h2_1
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 6
    integer, parameter :: idx1(4,64) = reshape([ &
        5, 5, 0, 0, 2, 2, 4, 4, 2, 2, 5, 6, 2, 2, 3, 3, 5, 6, &
        0, 0, 6, 6, 0, 0, 1, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, &
        1, 5, 5, 0, 2, 5, 5, 0, 3, 5, 5, 0, 2, 3, 0, 0, 1, 3, &
        0, 0, 3, 3, 0, 0, 1, 1, 1, 0, 2, 2, 5, 5, 1, 1, 6, 6, &
        5, 6, 6, 6, 4, 4, 0, 0, 2, 5, 6, 0, 1, 5, 6, 0, 3, 5, &
        6, 0, 1, 2, 6, 6, 4, 4, 4, 4, 1, 6, 6, 0, 2, 6, 6, 0, &
        3, 6, 6, 0, 1, 2, 5, 6, 2, 3, 4, 4, 1, 2, 4, 4, 1, 2, &
        5, 5, 3, 3, 4, 4, 1, 2, 2, 0, 2, 2, 2, 0, 2, 2, 3, 0, &
        1, 2, 3, 0, 1, 1, 5, 5, 2, 2, 2, 3, 1, 2, 2, 3, 1, 1, &
        3, 0, 1, 1, 4, 4, 1, 1, 1, 3, 1, 1, 3, 3, 1, 4, 4, 0, &
        2, 4, 4, 0, 3, 4, 4, 0, 1, 1, 2, 0, 1, 3, 3, 0, 2, 3, &
        3, 0, 3, 3, 3, 0, 5, 5, 5, 5, 2, 2, 6, 6, 1, 1, 2, 3, &
        4, 4, 5, 5, 5, 5, 5, 6, 2, 3, 5, 5, 1, 3, 5, 5, 3, 3, &
        5, 5, 1, 3, 4, 4, 1, 3, 5, 6, 2, 3, 5, 6, 1, 2, 0, 0, &
        2, 2, 0, 0], [4,64])
    real(wp), parameter :: c1(64) = [ &
        3.01902550000000014e+00_wp, 1.08974999999999992e-02_wp, -2.43269999999999986e-01_wp, &
        2.94499999999999984e-01_wp, 3.93570000000000031e-03_wp, 5.36718800000000051e-01_wp, &
        -1.30661500000000008e+00_wp, 2.72571333332999988e+00_wp, 1.66880229166999996e+01_wp, &
        -1.45666399999999996e+01_wp, 6.80130000000000012e-01_wp, -1.16949999999999998e-01_wp, &
        9.71288099999999988e-01_wp, 2.04841300000000004e-01_wp, 6.62796750000000046e-01_wp, &
        -4.85965000000000025e+00_wp, -1.59152249999999995e+00_wp, -1.44745000000000013e-01_wp, &
        -8.06533333333000063e-02_wp, 2.40654200000000013e-01_wp, -2.97600000000000017e-02_wp, &
        -8.22999999999999982e-02_wp, 1.44490000000000007e-01_wp, 1.05065000000000006e-01_wp, &
        -1.18816666666999998e-02_wp, -4.66350000000000028e-02_wp, -9.26130000000000009e-01_wp, &
        -3.97000000000000020e-01_wp, -2.38029999999999992e-01_wp, 1.65234999999999993e-01_wp, &
        1.65234999999999993e-01_wp, -9.24249999999999933e-02_wp, -9.70074999999999965e-02_wp, &
        -1.77767499999999989e+00_wp, -1.22188949999999998e+01_wp, -1.03504499999999999e+00_wp, &
        -6.24299999999999966e-01_wp, 2.91684550000000016e+01_wp, 3.04528333333000001e-01_wp, &
        4.58430000000000004e-01_wp, -6.66499999999999992e-03_wp, -6.73625000000000057e-02_wp, &
        -1.88196666666999995e-01_wp, -2.64199999999999990e-01_wp, -4.37050000000000008e-02_wp, &
        -2.75490000000000013e-01_wp, -7.01200000000000018e-02_wp, 6.55490000000000017e-01_wp, &
        -1.38655000000000000e-01_wp, -6.79945000000000022e-01_wp, -2.11650000000000005e-01_wp, &
        4.91939375000000023e+00_wp, 8.35759999999999947e-01_wp, -1.57384999999999997e-01_wp, &
        -8.89375000000000027e-02_wp, 8.37066666666999998e-02_wp, 3.01259999999999972e-01_wp, &
        -7.11945000000000050e-01_wp, -2.57877499999999982e-01_wp, 1.00249999999999992e-02_wp, &
        1.40399999999999997e-01_wp, -8.57119999999999993e-01_wp, 4.36542199999999991e-01_wp, &
        5.41059634999999961e+00_wp]
    integer, parameter :: idx2(4,16) = reshape([ &
        1, 1, 1, 2, 5, 5, 6, 6, 4, 4, 5, 6, 4, 4, 6, 6, 2, 3, &
        6, 6, 1, 3, 6, 6, 6, 6, 6, 6, 3, 3, 6, 6, 2, 3, 3, 3, &
        1, 3, 3, 3, 3, 3, 3, 3, 1, 2, 3, 3, 1, 1, 0, 0, 3, 3, &
        5, 6, 1, 1, 5, 6, 1, 1, 1, 1], [4,16])
    real(wp), parameter :: c2(16) = [ &
        -1.02818333333000000e-01_wp, -8.48000000000000004e-02_wp, 3.31349999999999978e-02_wp, &
        -1.05944999999999998e-01_wp, 3.33959999999999979e-01_wp, 1.81804999999999994e-01_wp, &
        2.50683333333000004e-02_wp, -1.59132500000000010e-01_wp, 3.29380000000000006e-01_wp, &
        1.06083333332999998e-02_wp, 2.40150000000000016e-02_wp, 6.49384999999999990e-01_wp, &
        2.98016965000000011e+00_wp, 3.25245000000000006e-01_wp, -2.23220000000000002e-01_wp, &
        4.87981083332999965e+00_wp]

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
        real(wp), intent(in) :: q(6)
        real(wp), intent(out) :: energy, gradient(6)
        real(wp) :: v(nq), dv(nq), jac(6,nq)
        real(wp) :: u1
        real(wp) :: u2
        real(wp) :: u3
        real(wp) :: u4
        real(wp) :: u5
        real(wp) :: u6
        real(wp) :: tmp0
        real(wp) :: tmp1
        real(wp) :: tmp2
        real(wp) :: tmp3
        u1 = q(1)
        u2 = q(2)
        u3 = q(3)
        u4 = q(4)
        u5 = q(5)
        u6 = q(6)
        if (abs(u6-(3.14159265358979312e+00_wp)) > acos(-1.0_wp)) &
            u6 = u6 - sign(2.0_wp*acos(-1.0_wp),u6-(3.14159265358979312e+00_wp))
        jac = 0.0_wp
        tmp0 = 0.374184794290916e0_wp*u1
        tmp1 = 0.374184794290916e0_wp*u3
        tmp2 = 0.707106781186547e0_wp*u4
        tmp3 = 0.707106781186547e0_wp*u5
        v(1) = tmp0 + tmp1 - 1.45798347212854e0_wp
        v(2) = 0.52917721092e0_wp*u2 - 1.25358e0_wp
        v(3) = tmp2 + tmp3 - 2.60967538982525e0_wp
        v(4) = u6 - 3.14159265358979e0_wp
        v(5) = tmp0 - tmp1
        v(6) = tmp2 - tmp3
        jac(1,1) = 0.374184794290916e0_wp
        jac(1,5) = 0.374184794290916e0_wp
        jac(2,2) = 0.52917721092e0_wp
        jac(3,1) = 0.374184794290916e0_wp
        jac(3,5) = -0.374184794290916e0_wp
        jac(4,3) = 0.707106781186547e0_wp
        jac(4,6) = 0.707106781186547e0_wp
        jac(5,3) = 0.707106781186547e0_wp
        jac(5,6) = -0.707106781186547e0_wp
        jac(6,4) = 1
        call polynomial(v,energy,dv)
        energy = energy*2.29371247947993212e-01_wp
        gradient = matmul(jac,dv)*2.29371247947993212e-01_wp
    end subroutine evaluate_native
end module merit_pypes_n2h2_1
