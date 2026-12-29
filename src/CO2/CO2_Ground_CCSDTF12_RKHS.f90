! System:                        CO2
! Functional form:               reproducing-kernel Hilbert-space interpolation
! Common name:                   CO2 ground-state CCSD(T)-F12 RKHS
! Reference:                     MMunibas/co2.asw release a83f1e45e013185c28c027b023653f0d94114784
! Number of derivatives:         1
! Gradient method:               analytic fast-RKHS derivative and Cartesian chain rule
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     none; released grid and coefficients are embedded
! Notes:                         Atom order O,C,O; original absolute energy zero retained.

!> @brief Evaluate the singlet ground-state CO2 RKHS fit for CO plus O geometries.
module merit_co2_ground_ccsdtf12_rkhs_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the published energy in eV and optional Cartesian gradient in eV per angstrom.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_co2_ground_asw_runtime, only: evaluate_co2_ground_asw
        use merit_status,                 only: merit_status_t
        type(merit_status_t), intent(out), optional :: status
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(3,3)
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        call evaluate_co2_ground_asw(x, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_co2_ground_ccsdtf12_rkhs_pes

!> @brief Expose the ground-state CO2 fit through MERIT's Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                        only: wp
    use merit_co2_ground_ccsdtf12_rkhs_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
