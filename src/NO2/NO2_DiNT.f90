! System:                        NO2
! Functional form:               Polynomial in exponential distances with two modified Morse terms
! Common name:                   DiNT NO2
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/no2.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               numerical
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded DiNT coefficients
! Notes:                         NO2 dissociation to NO + O only. Preserve oxygen order. Not valid for N + O2.

!> @brief Evaluate the ordered O,O,N dissociation fit with the published radial difference stencil.
module merit_no2_dint_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Evaluate the isolated sixth-degree NO2 target.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_no2_dint_fit, only: evaluate_no2
        use merit_status,       only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(3,3)
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        type(merit_status_t), optional, intent(out) :: status
        call evaluate_no2(x, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_no2_dint_pes

!> @brief Expose NO2_DiNT through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,        only: wp
    use merit_no2_dint_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
