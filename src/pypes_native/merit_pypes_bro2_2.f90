! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_bro2_2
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
        -1.92349999999999986e-02_wp, -3.43222000000000027e-01_wp, 8.74436999999999998e+00_wp, &
        2.91912999999999978e-01_wp, 4.63518200000000036e+00_wp, -4.42420700000000000e+00_wp, &
        -4.42420700000000000e+00_wp, 1.48958799999999991e+00_wp, -1.62817999999999991e-01_wp, &
        3.35540000000000005e-02_wp, 2.97779999999999989e-02_wp, -1.92349999999999986e-02_wp, &
        8.69847000000000037e-01_wp, 1.48958799999999991e+00_wp, -1.46780000000000001e-02_wp, &
        -3.12170000000000017e-02_wp, -1.54681899999999994e+00_wp, 2.64589000000000019e-01_wp, &
        1.47442999999999991e-01_wp, 6.52329999999999965e-01_wp, -1.63946100000000006e+00_wp, &
        -2.21289999999999994e-02_wp, -8.63960000000000006e-02_wp, 8.74436999999999998e+00_wp, &
        2.91912999999999978e-01_wp, 1.88499999999999996e-03_wp, 4.12400000000000006e-03_wp, &
        1.29499999999999993e-03_wp, 9.22999999999999992e-04_wp, 2.56989999999999996e-02_wp, &
        -8.30680000000000029e-02_wp, 2.97779999999999989e-02_wp, 7.00429999999999942e-02_wp, &
        -1.63946100000000006e+00_wp, 5.40746799999999972e+00_wp, -1.04053499999999999e+00_wp, &
        -3.43222000000000027e-01_wp, -1.62817999999999991e-01_wp, 4.63518200000000036e+00_wp, &
        -2.21289999999999994e-02_wp, 7.00429999999999942e-02_wp, -1.04053499999999999e+00_wp, &
        8.69847000000000037e-01_wp, 3.35540000000000005e-02_wp, -3.12170000000000017e-02_wp, &
        -8.63960000000000006e-02_wp, -1.46780000000000001e-02_wp]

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
        tmp0 = exp(-0.43069093290078725e0_wp*u1)
        tmp1 = exp(-0.43069093290078725e0_wp*u2)
        v(1) = 0.691037246907608e0_wp - 2.93743997799397e0_wp*tmp0
        v(2) = 0.691037246907608e0_wp - 2.93743997799397e0_wp*tmp1
        v(3) = u3
        jac(1,1) = 1.26512876446229e0_wp*tmp0
        jac(2,2) = 1.26512876446229e0_wp*tmp1
        jac(3,3) = 1
        call polynomial(v,energy,dv)
        energy = energy*1.00000000000000000e+00_wp
        gradient = matmul(jac,dv)*1.00000000000000000e+00_wp
    end subroutine evaluate_native
end module merit_pypes_bro2_2
