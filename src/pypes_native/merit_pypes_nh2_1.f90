! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_nh2_1
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 3
    integer, parameter :: idx1(4,31) = reshape([ &
        2, 2, 2, 3, 2, 2, 2, 2, 1, 2, 2, 0, 3, 3, 0, 0, 1, 1, &
        1, 0, 1, 1, 2, 0, 2, 3, 3, 0, 2, 2, 2, 0, 2, 2, 3, 0, &
        1, 2, 3, 0, 1, 2, 2, 3, 1, 2, 2, 2, 1, 1, 3, 0, 2, 2, &
        3, 3, 1, 1, 2, 3, 1, 1, 1, 3, 1, 1, 3, 3, 1, 1, 2, 2, &
        1, 3, 3, 0, 3, 3, 3, 0, 2, 3, 3, 3, 1, 2, 0, 0, 2, 3, &
        0, 0, 2, 2, 0, 0, 1, 3, 3, 3, 3, 3, 3, 3, 1, 3, 0, 0, &
        1, 2, 3, 3, 1, 1, 0, 0, 1, 1, 1, 2, 1, 1, 1, 1], [4,31])
    real(wp), parameter :: c1(31) = [ &
        -3.11666666666999992e-01_wp, 9.89541666667000008e+00_wp, -4.13999999999999993e-02_wp, &
        3.34347000000000005e-01_wp, -6.93598333333000028e+00_wp, -4.13999999999999993e-02_wp, &
        -9.51499999999999985e-02_wp, -6.93598333333000028e+00_wp, -1.43000000000000002e-02_wp, &
        -5.28800000000000048e-01_wp, -5.99999999999999978e-02_wp, -8.00000000000000017e-02_wp, &
        -1.43000000000000002e-02_wp, -9.75000000000000033e-02_wp, -5.99999999999999978e-02_wp, &
        -3.11666666666999992e-01_wp, -9.75000000000000033e-02_wp, 5.00000000000000028e-02_wp, &
        -9.51499999999999985e-02_wp, -1.00933333333000003e-01_wp, 8.50000000000000061e-02_wp, &
        -6.25379999999999964e-02_wp, 2.75517999999999985e-01_wp, 3.09375899999999993e+00_wp, &
        8.50000000000000061e-02_wp, -3.29166666666999980e-02_wp, 2.75517999999999985e-01_wp, &
        2.04999999999999988e-01_wp, 3.09375899999999993e+00_wp, -8.00000000000000017e-02_wp, &
        9.89541666667000008e+00_wp]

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
        v(1) = 0.52917721092e0_wp*u1 - 1.02705e0_wp
        v(2) = 0.52917721092e0_wp*u2 - 1.02705e0_wp
        v(3) = u3 - 1.78237037470941e0_wp
        jac(1,1) = 0.52917721092e0_wp
        jac(2,2) = 0.52917721092e0_wp
        jac(3,3) = 1
        call polynomial(v,energy,dv)
        energy = energy*2.29371247947993212e-01_wp
        gradient = matmul(jac,dv)*2.29371247947993212e-01_wp
    end subroutine evaluate_native
end module merit_pypes_nh2_1
