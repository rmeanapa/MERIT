! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_h2o_2
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 3
    integer, parameter :: idx1(4,29) = reshape([ &
        1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 3, 1, 1, &
        2, 0, 1, 1, 2, 2, 1, 1, 2, 3, 1, 1, 3, 0, 1, 1, 3, 3, &
        1, 2, 0, 0, 1, 2, 2, 0, 1, 2, 2, 2, 1, 2, 2, 3, 1, 2, &
        3, 0, 1, 2, 3, 3, 1, 3, 0, 0, 1, 3, 3, 0, 1, 3, 3, 3, &
        2, 2, 0, 0, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 3, 0, 2, 2, &
        3, 3, 2, 3, 0, 0, 2, 3, 3, 0, 2, 3, 3, 3, 3, 3, 0, 0, &
        3, 3, 3, 0, 3, 3, 3, 3], [4,29])
    real(wp), parameter :: c1(29) = [ &
        1.81173380456205901e-01_wp, 1.47340244832495602e-02_wp, -2.56190126849282704e-03_wp, &
        -1.89096127198266298e-03_wp, -2.85549879571706184e-03_wp, -1.06029480198725204e-03_wp, &
        7.88865527310866552e-03_wp, -1.07679664407319894e-02_wp, -9.45527584431803125e-03_wp, &
        -4.31181142761459957e-03_wp, -2.85549879571706184e-03_wp, -2.56190126849282704e-03_wp, &
        7.88865527310866552e-03_wp, 2.20663383708916694e-02_wp, 9.60791137113048074e-03_wp, &
        -2.65813069078550714e-02_wp, -1.32287590757079708e-02_wp, -1.39299770339500403e-02_wp, &
        1.81173380456205901e-01_wp, 1.47340244832495602e-02_wp, -1.89096127198266298e-03_wp, &
        -1.07679664407319894e-02_wp, -9.45527584431803125e-03_wp, -2.65813069078550714e-02_wp, &
        -1.32287590757079708e-02_wp, -1.39299770339500403e-02_wp, 8.61542664127587648e-02_wp, &
        6.49741813605228969e-03_wp, 1.84787281744532884e-02_wp]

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
        v(1) = u1
        v(2) = u2
        v(3) = u3 + 0.248691577661e0_wp
        jac(1,1) = 1
        jac(2,2) = 1
        jac(3,3) = 1
        call polynomial(v,energy,dv)
        energy = energy*1.00000000000000000e+00_wp
        gradient = matmul(jac,dv)*1.00000000000000000e+00_wp
    end subroutine evaluate_native
end module merit_pypes_h2o_2
