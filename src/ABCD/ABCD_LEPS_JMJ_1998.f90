! System:                        ABCD
! Functional form:               London-Eyring-Polanyi-Sato
! Common name:                   published Model II spring-coupled exchange benchmark
! Reference:                     H. Jonsson, G. Mills and K. W. Jacobsen, doi:10.1142/9789812839664_0016
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              4
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     None
! Notes:                         Fix A and C 3.742 angstrom apart on x. Use Bx-Dx for the oscillator coordinate.

!> @brief Evaluate the published Model II spring-coupled exchange benchmark.
module merit_abcd_leps_jmj_1998_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the energy in eV and its Cartesian gradient in eV per angstrom.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_abc_exchange, only: spring_exchange
        use merit_status,       only: merit_status_t
        real(wp), intent(in)  :: x(4,3)
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: p(1), g(1,4,3), d(1,1,4,3)
        type(merit_status_t), optional, intent(out) :: status
        ! Core pair order is AB,AC,BC. Appendix A.2 assigns b = 0.80 to BC.
        real(wp), parameter :: scale(3) = [4.746_wp/1.05_wp, 3.445_wp/1.05_wp, 4.746_wp/1.80_wp]
        real(wp), parameter :: coupling = 1.154_wp, spring = 0.2025_wp
        call spring_exchange(x, igrad, scale, coupling, spring, p, g, d, status)
    end subroutine evaluate
end module merit_abcd_leps_jmj_1998_pes

!> @brief Expose the published Model II spring-coupled exchange benchmark through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                  only: wp
    use merit_abcd_leps_jmj_1998_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 4, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
