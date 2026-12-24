! System:                        ABCD
! Functional form:               London-Eyring-Polanyi-Sato
! Common name:                   i-PI spring-coupled exchange benchmark
! Reference:                     H. Jonsson, G. Mills and K. W. Jacobsen, doi:10.1142/9789812839664_0016
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              4
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     None
! Notes:                         A,B,C on the x axis and auxiliary D in the xy plane.

!> @brief Evaluate the i-PI spring-coupled exchange benchmark.
module merit_abcd_leps_ipi_m2_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the energy in eV and its Cartesian gradient in eV per angstrom.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_abc_exchange, only: exchange_energy
        use merit_status,       only: merit_status_t, status_invalid_input
        use merit_geometry,     only: all_pair_distances
        real(wp), intent(in)  :: x(4,3)
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: p(1), g(1,4,3), d(1,1,4,3)
        type(merit_status_t), optional, intent(out) :: status
        ! Core pair order is AB,AC,BC. The original 1.154 literal rounds to binary32 first.
        real(wp), parameter :: scale(3) = [4.746_wp/1.05_wp, 3.445_wp/1.80_wp, 4.746_wp/1.05_wp]
        real(wp), parameter :: coupling = 1.1540000438690185546875_wp, spring = 0.2025_wp
        real(wp)            :: abc(3,3), grad(1,3,3), nac(1,1,3,3), r(3)
        real(wp)            :: displacement, slope, ab(3), ac(3)
        type(merit_status_t) :: result
        g   = 0; d = 0
        abc = x(:3,:)
        call exchange_energy(abc, igrad, scale, p, grad, nac, result)
        if( present(status) ) status = result
        if( result%code == status_invalid_input ) return
        call all_pair_distances(abc, r)
        displacement = r(1)-r(2)/2+(x(2,1)-x(4,1))/coupling
        p            = p+2*spring*displacement**2
        if( igrad == 1 )then
            slope    = 4*spring*displacement
            ab       = slope*(x(2,:)-x(1,:))/r(1)
            ac       = slope*(x(3,:)-x(1,:))/(2*r(2))
            g(1,1,:) = grad(1,1,:)-ab+ac
            g(1,2,:) = grad(1,2,:)+ab
            g(1,3,:) = grad(1,3,:)-ac
            g(1,2,1) = g(1,2,1)+slope/coupling
            g(1,4,1) = -slope/coupling
        endif
    end subroutine evaluate
end module merit_abcd_leps_ipi_m2_pes

!> @brief Expose the i-PI spring-coupled exchange benchmark through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                only: wp
    use merit_abcd_leps_ipi_m2_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 4, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
