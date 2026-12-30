! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_sif3_1
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 6
    integer, parameter :: idx1(4,64) = reshape([ &
        4, 4, 5, 0, 5, 5, 0, 0, 1, 4, 4, 5, 1, 4, 6, 0, 6, 6, &
        0, 0, 1, 4, 4, 0, 2, 2, 2, 2, 1, 2, 2, 0, 3, 5, 0, 0, &
        5, 5, 5, 0, 4, 6, 6, 6, 3, 5, 6, 6, 3, 3, 0, 0, 1, 1, &
        1, 0, 4, 6, 0, 0, 3, 3, 4, 4, 1, 4, 5, 6, 4, 4, 4, 4, &
        4, 4, 0, 0, 3, 3, 4, 6, 4, 4, 4, 6, 1, 1, 4, 4, 3, 5, &
        5, 5, 2, 2, 6, 6, 3, 4, 4, 5, 5, 6, 6, 0, 2, 2, 5, 5, &
        4, 4, 6, 6, 2, 2, 4, 4, 2, 2, 4, 6, 2, 2, 3, 3, 2, 2, &
        3, 5, 3, 4, 6, 0, 1, 5, 5, 5, 3, 4, 4, 0, 5, 5, 6, 6, &
        3, 3, 5, 0, 1, 5, 6, 6, 1, 1, 2, 2, 3, 3, 3, 0, 5, 5, &
        5, 5, 4, 5, 6, 0, 2, 2, 0, 0, 1, 1, 5, 5, 3, 5, 5, 0, &
        3, 4, 5, 6, 1, 1, 4, 6, 1, 5, 5, 0, 1, 3, 4, 4, 1, 1, &
        3, 3, 1, 1, 3, 5, 1, 3, 4, 6, 4, 4, 5, 5, 1, 3, 3, 3, &
        3, 6, 6, 0, 3, 3, 5, 5, 3, 3, 6, 6, 1, 3, 3, 5, 6, 6, &
        6, 6, 3, 3, 3, 5, 1, 3, 5, 0, 1, 3, 3, 0, 1, 3, 6, 6, &
        3, 3, 3, 3], [4,64])
    real(wp), parameter :: c1(64) = [ &
        8.35629999999999984e-02_wp, 2.75106999999999990e-01_wp, -2.39343000000000000e-01_wp, &
        3.43104000000000020e-01_wp, 2.75106999999999990e-01_wp, -1.35750729999999997e+01_wp, &
        8.93899999999999972e-02_wp, -2.02450999999999992e-01_wp, -1.64944000000000007e-01_wp, &
        -7.00839999999999935e-02_wp, -1.16134000000000001e-01_wp, -1.16134000000000001e-01_wp, &
        3.98841799999999980e+00_wp, -4.71703799999999962e+00_wp, -1.64944000000000007e-01_wp, &
        1.01579780000000000e+01_wp, 3.46552000000000027e-01_wp, 5.07898899999999998e+00_wp, &
        3.98841799999999980e+00_wp, 2.56049999999999993e-02_wp, 2.56049999999999993e-02_wp, &
        2.01555600000000013e+01_wp, -1.16134000000000001e-01_wp, 2.68668000000000018e-01_wp, &
        2.56049999999999993e-02_wp, 2.10251999999999994e-01_wp, 2.68668000000000018e-01_wp, &
        8.46729999999999983e-02_wp, -3.97549999999999987e-02_wp, -1.37330000000000008e-01_wp, &
        -3.97549999999999987e-02_wp, -1.37330000000000008e-01_wp, 1.67125999999999997e-01_wp, &
        1.05703000000000005e-01_wp, 9.45915600000000012e+00_wp, 1.34175999999999990e-01_wp, &
        -8.35629999999999984e-02_wp, -3.17108999999999974e-01_wp, 5.21710000000000021e-02_wp, &
        -3.15305200000000019e+00_wp, 6.70879999999999949e-02_wp, -2.41214000000000012e-01_wp, &
        2.44998999999999995e-01_wp, 2.71772999999999987e-01_wp, 1.20607000000000006e-01_wp, &
        3.43000000000000027e-01_wp, -2.51010000000000011e-01_wp, -3.30631999999999981e-01_wp, &
        -2.84225430000000010e+01_wp, 2.01555600000000013e+01_wp, -2.51010000000000011e-01_wp, &
        -4.78686000000000000e-01_wp, -8.69999999999999940e-02_wp, 9.47418099999999974e+00_wp, &
        -1.20607000000000006e-01_wp, 8.46729999999999983e-02_wp, -8.69999999999999940e-02_wp, &
        2.39343000000000000e-01_wp, 6.70879999999999949e-02_wp, 2.56049999999999993e-02_wp, &
        3.43104000000000020e-01_wp, -1.35750729999999997e+01_wp, 1.73276000000000013e-01_wp, &
        5.07898899999999998e+00_wp]
    integer, parameter :: idx2(4,6) = reshape([ &
        1, 6, 6, 0, 1, 1, 0, 0, 4, 5, 5, 6, 1, 3, 5, 5, 1, 1, &
        6, 6, 1, 1, 1, 1], [4,6])
    real(wp), parameter :: c2(6) = [ &
        -3.30631999999999981e-01_wp, 4.12504100000000040e+00_wp, -1.16134000000000001e-01_wp, &
        -1.73276000000000013e-01_wp, 2.71772999999999987e-01_wp, 3.39332700000000020e+00_wp]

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
        real(wp), intent(in) :: q(7)
        real(wp), intent(out) :: energy, gradient(7)
        real(wp) :: v(nq), dv(nq), jac(7,nq)
        real(wp) :: u1
        real(wp) :: u2
        real(wp) :: u3
        real(wp) :: u4
        real(wp) :: u5
        real(wp) :: u6
        real(wp) :: u7
        u1 = q(1)
        u2 = q(2)
        u3 = q(3)
        u4 = q(4)
        u5 = q(5)
        u6 = q(6)
        u7 = q(7)
        jac = 0.0_wp
        v(1) = 0.305520605173677e0_wp*u1 + 0.305520605173677e0_wp*u2 + &
            0.305520605173677e0_wp*u3 - 2.64362914759238e0_wp
        v(2) = u7
        v(3) = 0.43207138342105e0_wp*u1 - 0.216035691710525e0_wp*u2 - &
            0.216035691710525e0_wp*u3
        v(4) = 0.374184794290916e0_wp*u2 - 0.374184794290916e0_wp*u3
        v(5) = 0.816496580927726e0_wp*u4 - 0.408248290463863e0_wp*u5 - &
            0.408248290463863e0_wp*u6
        v(6) = 0.707106781186547e0_wp*u5 - 0.707106781186547e0_wp*u6
        jac(1,1) = 0.305520605173677e0_wp
        jac(1,3) = 0.43207138342105e0_wp
        jac(2,1) = 0.305520605173677e0_wp
        jac(2,3) = -0.216035691710525e0_wp
        jac(2,4) = 0.374184794290916e0_wp
        jac(3,1) = 0.305520605173677e0_wp
        jac(3,3) = -0.216035691710525e0_wp
        jac(3,4) = -0.374184794290916e0_wp
        jac(4,5) = 0.816496580927726e0_wp
        jac(5,5) = -0.408248290463863e0_wp
        jac(5,6) = 0.707106781186547e0_wp
        jac(6,5) = -0.408248290463863e0_wp
        jac(6,6) = -0.707106781186547e0_wp
        jac(7,2) = 1
        call polynomial(v,energy,dv)
        energy = energy*2.29371247947993212e-01_wp
        gradient = matmul(jac,dv)*2.29371247947993212e-01_wp
    end subroutine evaluate_native
end module merit_pypes_sif3_1
