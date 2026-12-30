! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_pf2_1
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
        -1.71000000000000006e-02_wp, 3.34629999999999997e-02_wp, 4.94790000000000021e-02_wp, &
        1.18359999999999993e-02_wp, 1.94725000000000009e-01_wp, 3.46100000000000010e-03_wp, &
        4.40899999999999972e-03_wp, 3.46100000000000010e-03_wp, 4.40899999999999972e-03_wp, &
        -1.19373999999999994e-01_wp, -1.22620000000000003e-02_wp, -5.30000000000000002e-03_wp, &
        -1.71000000000000006e-02_wp, 2.46999999999999997e-01_wp, -1.19373999999999994e-01_wp, &
        2.79800000000000014e-03_wp, 1.46049999999999999e-02_wp, -2.37470000000000007e-02_wp, &
        4.53999999999999976e-03_wp, -3.00689999999999985e-02_wp, 2.24899999999999996e-02_wp, &
        1.15049999999999996e-02_wp, -2.66176999999999997e-01_wp, -2.83309999999999985e-02_wp, &
        4.94790000000000021e-02_wp, 1.18359999999999993e-02_wp, 1.05220000000000001e-02_wp, &
        1.19319999999999999e-02_wp, 5.35099999999999985e-03_wp, 8.81499999999999992e-03_wp, &
        4.62289999999999993e-02_wp, 4.28900000000000028e-03_wp, -5.30000000000000002e-03_wp, &
        2.40760000000000002e-02_wp, -2.66176999999999997e-01_wp, 4.09549999999999984e-02_wp, &
        1.05220000000000001e-02_wp, -1.20459999999999994e-02_wp, 3.34629999999999997e-02_wp, &
        9.80100000000000068e-03_wp, 1.94725000000000009e-01_wp, 9.80100000000000068e-03_wp, &
        2.40760000000000002e-02_wp, -1.20459999999999994e-02_wp, 2.46999999999999997e-01_wp, &
        -1.22620000000000003e-02_wp, 1.46049999999999999e-02_wp, -2.83309999999999985e-02_wp, &
        2.79800000000000014e-03_wp]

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
        v(1) = u1 - 2.843014e0_wp
        v(2) = u2 - 2.843014e0_wp
        v(3) = u3
        jac(1,1) = 1
        jac(2,2) = 1
        jac(3,3) = 1
        call polynomial(v,energy,dv)
        energy = energy*1.00000000000000000e+00_wp
        gradient = matmul(jac,dv)*1.00000000000000000e+00_wp
    end subroutine evaluate_native
end module merit_pypes_pf2_1
