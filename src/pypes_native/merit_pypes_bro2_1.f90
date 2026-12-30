! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_bro2_1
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
        7.22099999999999999e-03_wp, 1.86166999999999999e-01_wp, -2.38408100000000012e+00_wp, &
        -1.47354000000000013e-01_wp, 3.97796599999999989e+00_wp, 7.04560000000000047e-02_wp, &
        7.04560000000000047e-02_wp, -2.44064300000000012e+00_wp, -2.37669999999999999e-02_wp, &
        1.52070000000000000e-02_wp, 2.02309999999999990e-02_wp, 7.22099999999999999e-03_wp, &
        1.70198899999999997e+00_wp, -2.44064300000000012e+00_wp, -1.76879999999999989e-02_wp, &
        -1.85530000000000000e-02_wp, 5.98033400000000004e+00_wp, 2.70210000000000006e-01_wp, &
        4.90840000000000026e-02_wp, -3.59280000000000016e-02_wp, -3.63471799999999989e+00_wp, &
        -2.52700000000000008e-02_wp, -1.06525999999999996e-01_wp, -2.38408100000000012e+00_wp, &
        -1.47354000000000013e-01_wp, 6.07900000000000020e-03_wp, 8.94099999999999930e-03_wp, &
        4.30000000000000000e-03_wp, 4.98900000000000038e-03_wp, 4.71270000000000022e-02_wp, &
        -3.75580000000000011e-02_wp, 2.02309999999999990e-02_wp, 2.67957999999999974e-01_wp, &
        -3.63471799999999989e+00_wp, 8.31084000000000045e-01_wp, -1.26763999999999988e-01_wp, &
        1.86166999999999999e-01_wp, -2.37669999999999999e-02_wp, 3.97796599999999989e+00_wp, &
        -2.52700000000000008e-02_wp, 2.67957999999999974e-01_wp, -1.26763999999999988e-01_wp, &
        1.70198899999999997e+00_wp, 1.52070000000000000e-02_wp, -1.85530000000000000e-02_wp, &
        -1.06525999999999996e-01_wp, -1.50340000000000005e-02_wp]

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
        tmp0 = exp(-0.46373709028842547e0_wp*u1)
        tmp1 = exp(-0.46373709028842547e0_wp*u2)
        v(1) = 0.693144797948291e0_wp - 2.93346301656203e0_wp*tmp0
        v(2) = 0.693144797948291e0_wp - 2.93346301656203e0_wp*tmp1
        v(3) = u3
        jac(1,1) = 1.36035560376918e0_wp*tmp0
        jac(2,2) = 1.36035560376918e0_wp*tmp1
        jac(3,3) = 1
        call polynomial(v,energy,dv)
        energy = energy*1.00000000000000000e+00_wp
        gradient = matmul(jac,dv)*1.00000000000000000e+00_wp
    end subroutine evaluate_native
end module merit_pypes_bro2_1
