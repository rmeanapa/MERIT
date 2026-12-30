! Native internal-coordinate expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_hof_2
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
        1.66868749077562689e-01_wp, 3.70074341541718826e-17_wp, 1.27051626719993406e-02_wp, &
        5.51369024786547025e-03_wp, 4.00796306438514459e-03_wp, 4.49840502436405030e-03_wp, &
        -6.77297794504562803e-03_wp, 5.87634812926147911e-03_wp, 2.59647705470592407e-03_wp, &
        -1.34176323096798708e-02_wp, -6.17247586574125318e-03_wp, -7.28932379127547429e-03_wp, &
        4.06506796939089341e-03_wp, -1.17540978917933994e-02_wp, 9.45859135030841132e-03_wp, &
        1.17853905491586905e-02_wp, 2.66618431637096398e-03_wp, -1.36929717429601205e-02_wp, &
        -1.17270524312051497e-02_wp, 1.11625169532567403e-01_wp, -3.70074341541718826e-17_wp, &
        -4.97131565550867904e-03_wp, 2.13219708275439596e-02_wp, 3.26379167852269697e-02_wp, &
        -1.60918745771734990e-02_wp, -6.01245744207398111e-02_wp, -9.71453783012737049e-02_wp, &
        -3.00581537288105993e-02_wp, 1.16637536171945097e-01_wp, 7.26276658226507072e-03_wp, &
        3.33671751282806975e-02_wp]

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
        v(3) = u3 + 0.136753006542691e0_wp
        jac(1,1) = 1
        jac(2,2) = 1
        jac(3,3) = 1
        call polynomial(v,energy,dv)
        energy = energy*1.00000000000000000e+00_wp
        gradient = matmul(jac,dv)*1.00000000000000000e+00_wp
    end subroutine evaluate_native
end module merit_pypes_hof_2
