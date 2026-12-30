! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_hobr_1
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 3
    integer, parameter :: idx1(7,38) = reshape([ &
        1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 0, 0, 0, 1, 1, 2, 3, &
        0, 0, 0, 1, 2, 2, 2, 0, 0, 0, 1, 1, 1, 2, 0, 0, 0, 1, &
        1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 0, 0, 1, 1, 3, 3, 0, &
        0, 0, 1, 1, 3, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 2, 3, &
        3, 0, 0, 0, 0, 2, 3, 3, 3, 0, 0, 0, 2, 3, 0, 0, 0, 0, &
        0, 2, 2, 2, 0, 0, 0, 0, 1, 1, 2, 2, 0, 0, 0, 1, 2, 3, &
        0, 0, 0, 0, 1, 2, 0, 0, 0, 0, 0, 1, 2, 3, 3, 0, 0, 0, &
        1, 1, 1, 1, 1, 0, 0, 3, 3, 3, 3, 3, 3, 0, 2, 2, 2, 3, &
        0, 0, 0, 1, 3, 3, 3, 0, 0, 0, 3, 3, 3, 3, 3, 0, 0, 3, &
        3, 3, 3, 0, 0, 0, 2, 2, 2, 2, 2, 2, 0, 3, 3, 3, 0, 0, &
        0, 0, 3, 3, 0, 0, 0, 0, 0, 2, 2, 2, 2, 0, 0, 0, 2, 2, &
        3, 3, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 3, 0, 0, &
        0, 1, 1, 2, 0, 0, 0, 0, 2, 2, 3, 0, 0, 0, 0, 1, 2, 2, &
        0, 0, 0, 0, 1, 2, 2, 3, 0, 0, 0, 1, 3, 0, 0, 0, 0, 0, &
        1, 3, 3, 0, 0, 0, 0, 2, 2, 0, 0, 0, 0, 0], [7,38])
    real(wp), parameter :: c1(38) = [ &
        1.31608000000000003e-01_wp, 2.61533999999999989e-01_wp, 1.76999999999999993e-04_wp, &
        7.18900000000000008e-03_wp, 6.07000000000000009e-04_wp, -6.25060000000000060e-02_wp, &
        -3.11659999999999993e-02_wp, -1.15560000000000003e-02_wp, -2.08399999999999992e-03_wp, &
        2.59846000000000021e-01_wp, -2.71139999999999992e-02_wp, 1.16229999999999997e-02_wp, &
        4.02640000000000012e-02_wp, -1.05867000000000003e-01_wp, -9.77199999999999944e-03_wp, &
        -9.49700000000000023e-03_wp, -8.98999999999999973e-03_wp, 7.88499999999999965e-03_wp, &
        -1.84628999999999988e-01_wp, 4.06700000000000030e-03_wp, 1.06580000000000008e-02_wp, &
        8.22799999999999920e-03_wp, 2.16499999999999982e-03_wp, 6.42099999999999962e-03_wp, &
        1.10259999999999993e-02_wp, 1.48700000000000004e-03_wp, 5.48729999999999982e-02_wp, &
        6.08389999999999972e-02_wp, 4.56099999999999995e-03_wp, -3.21326999999999974e-01_wp, &
        -1.05509999999999996e-02_wp, 6.37900000000000012e-03_wp, -3.44529999999999975e-02_wp, &
        -1.86900000000000000e-03_wp, 3.47899999999999989e-03_wp, 4.90300000000000024e-03_wp, &
        -5.73599999999999978e-03_wp, 1.10495999999999997e-01_wp]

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
        v(1) = u1 - 1.82216e0_wp
        v(2) = u2 - 3.46418e0_wp
        v(3) = u3
        jac(1,1) = 1
        jac(2,2) = 1
        jac(3,3) = 1
        call polynomial(v,energy,dv)
        energy = energy*1.00000000000000000e+00_wp
        gradient = matmul(jac,dv)*1.00000000000000000e+00_wp
    end subroutine evaluate_native
end module merit_pypes_hobr_1
