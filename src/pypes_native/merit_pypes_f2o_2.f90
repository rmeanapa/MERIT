! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_f2o_2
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
        9.19216568186315419e-02_wp, 1.85037170770859413e-17_wp, -2.65926189048512618e-03_wp, &
        1.50629462015445300e-03_wp, 1.02177057051097905e-02_wp, 8.61988386476036234e-04_wp, &
        -4.30706652574752887e-03_wp, -1.63558104544727495e-02_wp, 1.92424347546359294e-02_wp, &
        -3.38882780545687323e-02_wp, 3.47119780292212618e-02_wp, 8.61988386476036234e-04_wp, &
        1.50629462015445300e-03_wp, -1.63558104544727495e-02_wp, 1.90225620503308990e-02_wp, &
        1.44094415417543587e-01_wp, -2.16121707855675416e-02_wp, -1.43385988181870594e-01_wp, &
        -9.82076733989081796e-02_wp, 9.19216568186315419e-02_wp, 1.85037170770859413e-17_wp, &
        -2.65926189048512618e-03_wp, 1.02177057051097905e-02_wp, 1.92424347546359294e-02_wp, &
        -3.38882780545687323e-02_wp, -2.16121707855675416e-02_wp, -1.43385988181870594e-01_wp, &
        -9.82076733989081796e-02_wp, 1.81706925728313012e-01_wp, 9.90827973592666167e-02_wp, &
        1.91209212669015499e-01_wp]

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
        v(3) = u3 + 0.226651307436855e0_wp
        jac(1,1) = 1
        jac(2,2) = 1
        jac(3,3) = 1
        call polynomial(v,energy,dv)
        energy = energy*1.00000000000000000e+00_wp
        gradient = matmul(jac,dv)*1.00000000000000000e+00_wp
    end subroutine evaluate_native
end module merit_pypes_f2o_2
