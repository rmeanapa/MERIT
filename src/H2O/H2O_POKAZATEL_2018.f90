! System:                        H2O
! Functional form:               Switched lower and upper spectroscopic polynomials
! Common name:                   POKAZATEL (provisional)
! Reference:                     O. L. Polyansky et al., doi:10.1093/mnras/sty1877
! Number of derivatives:         1
! Gradient method:               numerical
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     embedded HOT_WAT supplement coefficients
! Notes:                         Original 2018 evaluator unavailable for independent comparison.
!                                Uses the POKAZATEL component distributed in HOT_WAT with its fitted energy zero.

!> @brief Evaluate the provisional H2-16O POKAZATEL spectroscopic fit.
module merit_h2o_pokazatel_2018_pes
    use merit_kinds,             only: wp
    use merit_h2o_spectroscopic, only: evaluate_water, published_bohr_length
    use merit_h2o_pokazatel_fit, only: pokazatel_wavenumber
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Evaluate the POKAZATEL energy and optional Cartesian gradient.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_status, only: merit_status_t
        integer, parameter    :: natoms = 3, nstates = 1
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(natoms,3)
        real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
        type(merit_status_t), intent(out), optional :: status
        call evaluate_water(energy_hartree, x, igrad, p, g, d, status)
    end subroutine evaluate

    !> @brief Convert the released polynomial's inverse centimeters to hartree.
    pure function energy_hartree( r1, r2, angle ) result( energy )
        real(wp), intent(in) :: r1, r2, angle
        real(wp)             :: energy
        energy = pokazatel_wavenumber(r1*published_bohr_length, r2*published_bohr_length, angle)/219474.634_wp
    end function energy_hartree
end module merit_h2o_pokazatel_2018_pes

!> @brief Expose H2O_POKAZATEL_2018 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_h2o_pokazatel_2018_pes, only: evaluate
    use merit_kinds,                  only: wp
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
