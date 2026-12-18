! System:                        C2H6
! Functional form:               Valence tight binding
! Common name:                   C2H6_DiNT_TB101WM
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/tb101WM.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              8
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         Ordered C2H6 tight binding.

!> @brief Evaluate C2H6_DiNT_TB101WM in C, C, H, H, H, H, H, H order.
module merit_c2h6_dint_tb101wm_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Evaluate C2H6_DiNT_TB101WM with analytic tight-binding derivatives.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_dint_hydrocarbon, only: hydrocarbon
        use merit_status,           only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(8,3)
        real(wp), intent(out) :: p(1), g(1,8,3), d(1,1,8,3)
        type(merit_status_t), optional, intent(out) :: status
        call hydrocarbon(x, 2, .false., igrad, p, g, d, status)
    end subroutine evaluate
end module merit_c2h6_dint_tb101wm_pes

!> @brief Expose C2H6_DiNT_TB101WM through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                 only: wp
    use merit_c2h6_dint_tb101wm_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 8, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
