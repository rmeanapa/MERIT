! System:                        HOO
! Functional form:               Exponential distance polynomial
! Common name:                   HOO_DiNT
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/ho2m.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               numerical
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         HO2 dissociation into H + O2 and OH + O. Preserve oxygen order.

!> @brief Evaluate HOO_DiNT in H,O,O order.
module merit_hoo_dint_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the DiNT energy and optional numerical Cartesian derivatives.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_hoo_dint_fit, only: evaluate_dint
        use merit_status,       only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(3,3)
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        type(merit_status_t), optional, intent(out) :: status
        call evaluate_dint(x, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_hoo_dint_pes

!> @brief Expose HOO_DiNT through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,        only: wp
    use merit_hoo_dint_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
