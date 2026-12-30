! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_sif2_1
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
        -1.13580000000000000e-02_wp, 2.21349999999999984e-02_wp, 2.91229999999999996e-02_wp, &
        7.46799999999999981e-03_wp, 1.22266000000000000e-01_wp, 5.12699999999999961e-03_wp, &
        3.63100000000000011e-03_wp, 5.12699999999999961e-03_wp, 3.63100000000000011e-03_wp, &
        -7.11480000000000029e-02_wp, -8.97799999999999987e-03_wp, -3.87000000000000018e-03_wp, &
        -1.13580000000000000e-02_wp, 1.65345999999999993e-01_wp, -7.11480000000000029e-02_wp, &
        2.36300000000000008e-03_wp, 1.03669999999999995e-02_wp, 8.07800000000000011e-03_wp, &
        1.28600000000000003e-03_wp, -2.44070000000000016e-02_wp, 1.88560000000000012e-02_wp, &
        8.86799999999999915e-03_wp, -1.72770000000000007e-01_wp, -1.79840000000000000e-02_wp, &
        2.91229999999999996e-02_wp, 7.46799999999999981e-03_wp, 7.21299999999999979e-03_wp, &
        8.44400000000000012e-03_wp, 4.13999999999999958e-03_wp, 6.20499999999999958e-03_wp, &
        3.37929999999999967e-02_wp, 1.96700000000000000e-03_wp, -3.87000000000000018e-03_wp, &
        1.59229999999999997e-02_wp, -1.72770000000000007e-01_wp, 2.55860000000000011e-02_wp, &
        7.21299999999999979e-03_wp, -7.08999999999999995e-03_wp, 2.21349999999999984e-02_wp, &
        6.61099999999999969e-03_wp, 1.22266000000000000e-01_wp, 6.61099999999999969e-03_wp, &
        1.59229999999999997e-02_wp, -7.08999999999999995e-03_wp, 1.65345999999999993e-01_wp, &
        -8.97799999999999987e-03_wp, 1.03669999999999995e-02_wp, -1.79840000000000000e-02_wp, &
        2.36300000000000008e-03_wp]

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
        v(1) = u1 - 3.023579e0_wp
        v(2) = u2 - 3.023579e0_wp
        v(3) = u3
        jac(1,1) = 1
        jac(2,2) = 1
        jac(3,3) = 1
        call polynomial(v,energy,dv)
        energy = energy*1.00000000000000000e+00_wp
        gradient = matmul(jac,dv)*1.00000000000000000e+00_wp
    end subroutine evaluate_native
end module merit_pypes_sif2_1
