! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_po2_1
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 3
    integer, parameter :: idx1(6,49) = reshape([ &
        2, 2, 3, 0, 0, 0, 1, 2, 2, 3, 0, 0, 1, 1, 1, 1, 1, 1, &
        1, 1, 1, 3, 0, 0, 1, 1, 1, 1, 0, 0, 1, 2, 2, 2, 3, 0, &
        1, 2, 2, 2, 0, 0, 1, 1, 1, 2, 3, 0, 1, 1, 1, 2, 0, 0, &
        2, 2, 2, 2, 2, 0, 1, 1, 3, 3, 3, 0, 1, 1, 3, 3, 0, 0, &
        1, 1, 3, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0, &
        2, 3, 3, 3, 0, 0, 2, 3, 0, 0, 0, 0, 1, 1, 2, 2, 3, 0, &
        1, 1, 2, 2, 0, 0, 1, 2, 3, 0, 0, 0, 1, 2, 0, 0, 0, 0, &
        3, 3, 3, 3, 3, 0, 2, 2, 2, 0, 0, 0, 2, 3, 3, 0, 0, 0, &
        2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 0, 0, 1, 1, 1, 2, 2, 0, &
        3, 3, 3, 3, 0, 0, 3, 3, 3, 3, 3, 3, 3, 3, 3, 0, 0, 0, &
        3, 3, 0, 0, 0, 0, 1, 2, 3, 3, 3, 0, 2, 2, 3, 3, 0, 0, &
        1, 1, 1, 3, 3, 0, 1, 1, 1, 0, 0, 0, 1, 2, 3, 3, 0, 0, &
        1, 1, 2, 2, 2, 0, 1, 1, 2, 0, 0, 0, 1, 1, 2, 3, 0, 0, &
        1, 1, 2, 3, 3, 0, 2, 2, 2, 2, 0, 0, 1, 2, 2, 3, 3, 0, &
        2, 2, 2, 3, 3, 0, 1, 2, 2, 0, 0, 0, 2, 2, 0, 0, 0, 0, &
        2, 2, 3, 3, 3, 0, 1, 3, 0, 0, 0, 0, 1, 3, 3, 0, 0, 0, &
        1, 3, 3, 3, 0, 0], [6,49])
    real(wp), parameter :: c1(49) = [ &
        -1.28339999999999999e-02_wp, 1.65299999999999996e-02_wp, 4.14170000000000024e-02_wp, &
        3.86399999999999981e-03_wp, 2.06103000000000008e-01_wp, -1.66899999999999991e-03_wp, &
        1.14799999999999993e-03_wp, -1.66899999999999991e-03_wp, 1.14799999999999993e-03_wp, &
        -1.15243999999999999e-01_wp, -6.81999999999999967e-03_wp, -5.26699999999999998e-03_wp, &
        -1.28339999999999999e-02_wp, 2.66735000000000000e-01_wp, -1.15243999999999999e-01_wp, &
        5.74999999999999990e-04_wp, 1.30240000000000009e-02_wp, -1.59060000000000000e-02_wp, &
        3.70699999999999979e-03_wp, -2.22210000000000012e-02_wp, 1.66369999999999990e-02_wp, &
        6.88900000000000016e-03_wp, -2.93177999999999994e-01_wp, -1.84679999999999983e-02_wp, &
        4.14170000000000024e-02_wp, 3.86399999999999981e-03_wp, 4.61099999999999965e-03_wp, &
        8.57699999999999955e-03_wp, 3.20799999999999991e-03_wp, 1.12300000000000004e-02_wp, &
        4.81969999999999968e-02_wp, -1.17300000000000000e-03_wp, -5.26699999999999998e-03_wp, &
        7.80599999999999957e-03_wp, -2.93177999999999994e-01_wp, 1.38899999999999996e-02_wp, &
        4.61099999999999965e-03_wp, -8.54199999999999925e-03_wp, 1.65299999999999996e-02_wp, &
        3.83199999999999990e-03_wp, 2.06103000000000008e-01_wp, 3.83199999999999990e-03_wp, &
        7.80599999999999957e-03_wp, -8.54199999999999925e-03_wp, 2.66735000000000000e-01_wp, &
        -6.81999999999999967e-03_wp, 1.30240000000000009e-02_wp, -1.84679999999999983e-02_wp, &
        5.74999999999999990e-04_wp]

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
        v(1) = u1 - 2.846568e0_wp
        v(2) = u2 - 2.846568e0_wp
        v(3) = u3
        jac(1,1) = 1
        jac(2,2) = 1
        jac(3,3) = 1
        call polynomial(v,energy,dv)
        energy = energy*1.00000000000000000e+00_wp
        gradient = matmul(jac,dv)*1.00000000000000000e+00_wp
    end subroutine evaluate_native
end module merit_pypes_po2_1
