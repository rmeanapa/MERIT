! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_clo2_1
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 3
    integer, parameter :: idx1(6,47) = reshape([ &
        2, 2, 3, 0, 0, 0, 1, 2, 2, 3, 0, 0, 1, 1, 1, 1, 1, 1, &
        1, 1, 1, 3, 0, 0, 1, 1, 1, 1, 0, 0, 1, 2, 2, 2, 0, 0, &
        1, 1, 1, 2, 0, 0, 2, 2, 2, 2, 2, 0, 1, 2, 2, 3, 3, 0, &
        1, 1, 3, 3, 3, 0, 1, 1, 3, 3, 0, 0, 1, 1, 3, 0, 0, 0, &
        1, 1, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0, 2, 3, 3, 3, 0, 0, &
        2, 3, 0, 0, 0, 0, 1, 1, 2, 2, 3, 0, 1, 2, 3, 3, 0, 0, &
        1, 2, 3, 0, 0, 0, 1, 2, 0, 0, 0, 0, 2, 2, 2, 0, 0, 0, &
        2, 3, 3, 3, 3, 0, 2, 3, 3, 0, 0, 0, 2, 2, 2, 2, 2, 2, &
        2, 2, 2, 3, 0, 0, 3, 3, 3, 3, 3, 0, 3, 3, 3, 3, 0, 0, &
        3, 3, 3, 3, 3, 3, 3, 3, 3, 0, 0, 0, 3, 3, 0, 0, 0, 0, &
        1, 2, 3, 3, 3, 0, 2, 2, 3, 3, 0, 0, 1, 1, 1, 3, 3, 0, &
        1, 1, 1, 0, 0, 0, 1, 1, 2, 2, 0, 0, 1, 1, 2, 0, 0, 0, &
        1, 1, 2, 3, 0, 0, 1, 1, 2, 3, 3, 0, 2, 2, 2, 2, 0, 0, &
        1, 3, 3, 3, 3, 0, 2, 2, 2, 3, 3, 0, 1, 2, 2, 0, 0, 0, &
        2, 2, 0, 0, 0, 0, 2, 2, 3, 3, 3, 0, 1, 3, 0, 0, 0, 0, &
        1, 3, 3, 0, 0, 0, 1, 3, 3, 3, 0, 0], [6,47])
    real(wp), parameter :: c1(47) = [ &
        -1.26219999999999995e-02_wp, 1.41887000000000013e-01_wp, -3.91905999999999999e+00_wp, &
        8.42350000000000043e-02_wp, 2.59484199999999987e+00_wp, -7.31082000000000010e-01_wp, &
        -7.31082000000000010e-01_wp, -1.92340000000000000e+00_wp, -2.89237999999999995e-01_wp, &
        -1.37380000000000002e-02_wp, -4.95249999999999996e-02_wp, -1.26219999999999995e-02_wp, &
        1.73757399999999995e+00_wp, -1.92340000000000000e+00_wp, -1.53119999999999992e-02_wp, &
        -1.36399999999999998e-03_wp, 1.20914999999999995e+00_wp, 2.37839999999999996e-01_wp, &
        -4.02240000000000028e-02_wp, -9.70769999999999966e-02_wp, -3.49128099999999986e+00_wp, &
        -1.78129999999999990e-02_wp, -1.05867000000000003e-01_wp, -3.91905999999999999e+00_wp, &
        8.42350000000000043e-02_wp, 9.66999999999999978e-03_wp, 1.05100000000000002e-02_wp, &
        5.20900000000000009e-03_wp, 8.59599999999999947e-03_wp, 5.31039999999999984e-02_wp, &
        -4.81950000000000017e-02_wp, -4.95249999999999996e-02_wp, 9.04999999999999971e-02_wp, &
        -3.49128099999999986e+00_wp, 1.72530199999999989e+00_wp, -1.52855999999999992e-01_wp, &
        1.41887000000000013e-01_wp, -2.89237999999999995e-01_wp, 2.59484199999999987e+00_wp, &
        -1.78129999999999990e-02_wp, 9.04999999999999971e-02_wp, -1.52855999999999992e-01_wp, &
        1.73757399999999995e+00_wp, -1.37380000000000002e-02_wp, -1.36399999999999998e-03_wp, &
        -1.05867000000000003e-01_wp, -1.53119999999999992e-02_wp]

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
        real(wp) :: tmp0
        real(wp) :: tmp1
        u1 = q(1)
        u2 = q(2)
        u3 = q(3)
        jac = 0.0_wp
        tmp0 = exp(-0.57263372711333393e0_wp*u1)
        tmp1 = exp(-0.57263372711333393e0_wp*u2)
        v(1) = 0.627431296273058e0_wp - 3.08847949818709e0_wp*tmp0
        v(2) = 0.627431296273058e0_wp - 3.08847949818709e0_wp*tmp1
        v(3) = u3
        jac(1,1) = 1.76856752615999e0_wp*tmp0
        jac(2,2) = 1.76856752615999e0_wp*tmp1
        jac(3,3) = 1
        call polynomial(v,energy,dv)
        energy = energy*1.00000000000000000e+00_wp
        gradient = matmul(jac,dv)*1.00000000000000000e+00_wp
    end subroutine evaluate_native
end module merit_pypes_clo2_1
