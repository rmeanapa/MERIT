! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_so2_1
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
        -1.38659999999999999e-02_wp, 2.55939999999999987e-02_wp, 6.44880000000000037e-02_wp, &
        7.06600000000000023e-03_wp, 2.83258999999999983e-01_wp, -2.74200000000000008e-03_wp, &
        4.02999999999999973e-03_wp, -2.74200000000000008e-03_wp, 4.02999999999999973e-03_wp, &
        -1.68667000000000011e-01_wp, -1.11990000000000006e-02_wp, -2.58600000000000019e-03_wp, &
        -1.38659999999999999e-02_wp, 3.25307000000000013e-01_wp, -1.68667000000000011e-01_wp, &
        -8.58000000000000039e-04_wp, 1.54059999999999996e-02_wp, -2.25680000000000013e-02_wp, &
        1.87230000000000001e-02_wp, -2.32750000000000005e-02_wp, -4.40999999999999986e-04_wp, &
        9.59600000000000036e-03_wp, -3.86595999999999995e-01_wp, -3.35849999999999968e-02_wp, &
        6.44880000000000037e-02_wp, 7.06600000000000023e-03_wp, 9.63900000000000000e-03_wp, &
        1.00050000000000000e-02_wp, 5.32499999999999987e-03_wp, 1.11690000000000001e-02_wp, &
        5.92179999999999998e-02_wp, 2.96999999999999998e-03_wp, -2.58600000000000019e-03_wp, &
        1.85409999999999985e-02_wp, -3.86595999999999995e-01_wp, 3.36769999999999986e-02_wp, &
        9.63900000000000000e-03_wp, -1.00599999999999995e-02_wp, 2.55939999999999987e-02_wp, &
        1.57279999999999989e-02_wp, 2.83258999999999983e-01_wp, 1.57279999999999989e-02_wp, &
        1.85409999999999985e-02_wp, -1.00599999999999995e-02_wp, 3.25307000000000013e-01_wp, &
        -1.11990000000000006e-02_wp, 1.54059999999999996e-02_wp, -3.35849999999999968e-02_wp, &
        -8.58000000000000039e-04_wp]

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
        v(1) = u1 - 2.724402e0_wp
        v(2) = u2 - 2.724402e0_wp
        v(3) = u3
        jac(1,1) = 1
        jac(2,2) = 1
        jac(3,3) = 1
        call polynomial(v,energy,dv)
        energy = energy*1.00000000000000000e+00_wp
        gradient = matmul(jac,dv)*1.00000000000000000e+00_wp
    end subroutine evaluate_native
end module merit_pypes_so2_1
