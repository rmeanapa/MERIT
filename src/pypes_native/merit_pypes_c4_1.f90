! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_c4_1
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 6
    integer, parameter :: idx1(4,49) = reshape([ &
        5, 5, 0, 0, 1, 2, 6, 6, 2, 2, 3, 3, 6, 6, 0, 0, 1, 4, &
        4, 0, 1, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 5, 5, 0, &
        3, 3, 0, 0, 1, 1, 1, 0, 2, 6, 6, 0, 2, 2, 5, 5, 4, 4, &
        0, 0, 3, 3, 5, 5, 2, 3, 3, 0, 4, 4, 4, 4, 2, 2, 6, 6, &
        2, 4, 4, 0, 1, 2, 5, 5, 3, 3, 4, 4, 1, 1, 6, 6, 2, 2, &
        2, 0, 1, 2, 4, 4, 2, 2, 4, 4, 1, 1, 2, 2, 1, 1, 4, 4, &
        1, 1, 2, 0, 1, 1, 3, 3, 1, 1, 5, 5, 5, 5, 5, 5, 4, 4, &
        5, 5, 3, 5, 6, 0, 1, 5, 5, 0, 1, 2, 0, 0, 2, 2, 0, 0, &
        2, 3, 5, 6, 1, 1, 1, 2, 5, 5, 6, 6, 4, 4, 6, 6, 6, 6, &
        6, 6, 3, 3, 6, 6, 1, 3, 3, 0, 3, 3, 3, 3, 1, 6, 6, 0, &
        1, 2, 3, 3, 1, 1, 0, 0, 1, 3, 5, 6, 1, 1, 1, 1], [4,49])
    real(wp), parameter :: c1(49) = [ &
        1.90757350000000003e+00_wp, -1.44999999999999990e-01_wp, 2.60000000000000009e-01_wp, &
        2.36518400000000018e+00_wp, -6.02499999999999980e-02_wp, -1.70166666666999999e+00_wp, &
        6.63333333333000041e-01_wp, -1.67625000000000002e+00_wp, 3.43650000000000011e-01_wp, &
        3.68822499999999998e-01_wp, -2.60395000000000021e+00_wp, 1.19050000000000003e-01_wp, &
        -1.40999999999999992e+00_wp, 3.41740000000000030e-02_wp, 2.66999999999999993e+00_wp, &
        -8.94700000000000051e-01_wp, 1.79166666666999985e-02_wp, 2.04999999999999988e-01_wp, &
        1.86150000000000010e-01_wp, 8.00000000000000017e-02_wp, -9.24999999999999989e-02_wp, &
        8.98000000000000043e+00_wp, 5.87266666667000004e-01_wp, -4.45000000000000007e-01_wp, &
        4.75000000000000006e-02_wp, 1.50499999999999989e+00_wp, 5.00000000000000028e-02_wp, &
        5.60599999999999987e-01_wp, 1.48500000000000010e+00_wp, 9.44250000000000078e+00_wp, &
        1.73583333333000001e+00_wp, -1.17499999999999993e-01_wp, 7.98519999999999985e+00_wp, &
        -7.13774999999999959e+00_wp, -5.03133999999999970e-01_wp, 8.85224000000000011e-01_wp, &
        -4.32000000000000028e+00_wp, -4.03333333332999977e-01_wp, 1.00024999999999995e+01_wp, &
        -5.00000000000000028e-02_wp, 1.23208333333000009e+00_wp, 2.36249999999999982e+00_wp, &
        -1.98815000000000008e+00_wp, 4.39583333332999981e-01_wp, -7.31045000000000034e+00_wp, &
        2.35000000000000009e+00_wp, 2.75654099999999991e+00_wp, -2.01999999999999993e+01_wp, &
        1.50750000000000006e+00_wp]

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
        real(wp), intent(in) :: q(12)
        real(wp), intent(out) :: energy, gradient(12)
        real(wp) :: v(nq), dv(nq), jac(12,nq)
        real(wp) :: u1
        real(wp) :: u2
        real(wp) :: u3
        real(wp) :: u4
        real(wp) :: u5
        real(wp) :: u6
        real(wp) :: u7
        real(wp) :: u8
        real(wp) :: u9
        real(wp) :: u10
        real(wp) :: u11
        real(wp) :: u12
        real(wp) :: tmp0
        real(wp) :: tmp1
        real(wp) :: tmp2
        real(wp) :: tmp3
        real(wp) :: tmp4
        u1 = q(1)
        u2 = q(2)
        u3 = q(3)
        u4 = q(4)
        u5 = q(5)
        u6 = q(6)
        u7 = q(7)
        u8 = q(8)
        u9 = q(9)
        u10 = q(10)
        u11 = q(11)
        u12 = q(12)
        if (abs(u9-(0.00000000000000000e+00_wp)) > acos(-1.0_wp)) &
            u9 = u9 - sign(2.0_wp*acos(-1.0_wp),u9-(0.00000000000000000e+00_wp))
        if (abs(u10-(0.00000000000000000e+00_wp)) > acos(-1.0_wp)) &
            u10 = u10 - sign(2.0_wp*acos(-1.0_wp),u10-(0.00000000000000000e+00_wp))
        if (abs(u11-(0.00000000000000000e+00_wp)) > acos(-1.0_wp)) &
            u11 = u11 - sign(2.0_wp*acos(-1.0_wp),u11-(0.00000000000000000e+00_wp))
        if (abs(u12-(0.00000000000000000e+00_wp)) > acos(-1.0_wp)) &
            u12 = u12 - sign(2.0_wp*acos(-1.0_wp),u12-(0.00000000000000000e+00_wp))
        jac = 0.0_wp
        tmp0 = 0.26458860546e0_wp*u1
        tmp1 = 0.26458860546e0_wp*u2
        tmp2 = 0.26458860546e0_wp*u3
        tmp3 = 0.26458860546e0_wp*u4
        tmp4 = tmp0 - tmp3
        v(1) = tmp0 + tmp1 + tmp2 + tmp3 - 2.8878e0_wp
        v(2) = 0.5e0_wp*u5 - 0.5e0_wp*u6 + 0.5e0_wp*u7 - 0.5e0_wp*u8 - 0.94762771994568e0_wp
        v(3) = 0.707106781186547e0_wp*u5 - 0.707106781186547e0_wp*u7
        v(4) = -0.5e0_wp*u10 + 0.5e0_wp*u11 - 0.5e0_wp*u12 + 0.5e0_wp*u9
        v(5) = -tmp1 + tmp2 + tmp4
        v(6) = tmp1 - tmp2 + tmp4
        jac(1,1) = 0.26458860546e0_wp
        jac(1,5) = 0.26458860546e0_wp
        jac(1,6) = 0.26458860546e0_wp
        jac(2,1) = 0.26458860546e0_wp
        jac(2,5) = -0.26458860546e0_wp
        jac(2,6) = 0.26458860546e0_wp
        jac(3,1) = 0.26458860546e0_wp
        jac(3,5) = 0.26458860546e0_wp
        jac(3,6) = -0.26458860546e0_wp
        jac(4,1) = 0.26458860546e0_wp
        jac(4,5) = -0.26458860546e0_wp
        jac(4,6) = -0.26458860546e0_wp
        jac(5,2) = 0.5e0_wp
        jac(5,3) = 0.707106781186547e0_wp
        jac(6,2) = -0.5e0_wp
        jac(7,2) = 0.5e0_wp
        jac(7,3) = -0.707106781186547e0_wp
        jac(8,2) = -0.5e0_wp
        jac(9,4) = 0.5e0_wp
        jac(10,4) = -0.5e0_wp
        jac(11,4) = 0.5e0_wp
        jac(12,4) = -0.5e0_wp
        call polynomial(v,energy,dv)
        energy = energy*2.29371247947993212e-01_wp
        gradient = matmul(jac,dv)*2.29371247947993212e-01_wp
    end subroutine evaluate_native
end module merit_pypes_c4_1
