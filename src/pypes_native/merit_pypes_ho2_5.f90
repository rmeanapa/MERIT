! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_ho2_5
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 3
    integer, parameter :: idx1(4,31) = reshape([ &
        1, 1, 0, 0, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, &
        1, 3, 1, 1, 2, 0, 1, 1, 2, 2, 1, 1, 2, 3, 1, 1, 3, 0, &
        1, 1, 3, 3, 1, 2, 0, 0, 1, 2, 2, 0, 1, 2, 2, 2, 1, 2, &
        2, 3, 1, 2, 3, 0, 1, 2, 3, 3, 1, 3, 0, 0, 1, 3, 3, 0, &
        1, 3, 3, 3, 2, 2, 0, 0, 2, 2, 2, 0, 2, 2, 2, 2, 2, 2, &
        2, 3, 2, 2, 3, 0, 2, 2, 3, 3, 2, 3, 0, 0, 2, 3, 3, 0, &
        2, 3, 3, 3, 3, 3, 0, 0, 3, 3, 3, 0, 3, 3, 3, 3], [4,31])
    real(wp), parameter :: c1(31) = [ &
        1.07240340431077899e-01_wp, -3.70074341541718826e-17_wp, 5.35120603054223265e-03_wp, &
        1.29365499424328005e-02_wp, 1.65568706642744805e-03_wp, 1.67996279053671503e-02_wp, &
        -1.27699533264015105e-02_wp, 2.18098107931000290e-02_wp, 6.84582555600794698e-03_wp, &
        -1.37923529355916605e-02_wp, 1.42813634672036803e-02_wp, -1.88761785851222601e-02_wp, &
        1.48315563821547992e-03_wp, -8.41262603384984077e-03_wp, 2.08913100134398280e-03_wp, &
        -4.00867636004266920e-02_wp, 8.03544364685140552e-03_wp, -1.54513731173799903e-02_wp, &
        -4.37989069198755077e-02_wp, 1.72899535163653389e-01_wp, 1.48029736616687506e-16_wp, &
        5.64660929915714906e-03_wp, 1.69293094770691793e-02_wp, 1.61751122496272305e-02_wp, &
        -5.49549480060487761e-03_wp, -6.61889609385241801e-02_wp, -1.01568813413375494e-01_wp, &
        2.17508256952084512e-02_wp, 1.48403173269166688e-01_wp, -7.90811563269385245e-03_wp, &
        2.93149965724846008e-02_wp]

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
        v(3) = u3 + 0.335681747794011e0_wp
        jac(1,1) = 1
        jac(2,2) = 1
        jac(3,3) = 1
        call polynomial(v,energy,dv)
        energy = energy*1.00000000000000000e+00_wp
        gradient = matmul(jac,dv)*1.00000000000000000e+00_wp
    end subroutine evaluate_native
end module merit_pypes_ho2_5
