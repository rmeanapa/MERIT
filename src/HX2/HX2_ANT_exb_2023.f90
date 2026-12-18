! System:                        HX2
! Functional form:               Two-state analytic benchmark Hamiltonian
! Common name:                   ANT HX2exb adiabatic surfaces
! Reference:                     ANT 2023.B, doi:10.5281/zenodo.10011563
! Number of derivatives:         1
! Nonadiabatic coupling:         available
! Gradient method:               numerical
! Number of bodies:              3
! Number of electronic surfaces: 2
! Interface:                     PES
! Data file:                     None; immutable fit parameters in merit_hx2_models
! Notes:                         H,X,X placeholder atom order. Exponential-barrier benchmark; not a fitted chemical PES.

!> @brief Evaluate the exponential-barrier benchmark from the ANT H-X-X test family.
module merit_hx2_ant_exb_2023_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return ANT H-X-X energies, gradients and derivative couplings.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_hx2_models, only: evaluate_hx2_adiabatic, hx2_exb
        use merit_status,     only: merit_status_t
        integer, parameter    :: natoms = 3, nstates = 2
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(natoms,3)
        real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
        type(merit_status_t), intent(out), optional :: status
        call evaluate_hx2_adiabatic(x, hx2_exb, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_hx2_ant_exb_2023_pes

!> @brief Expose HX2_ANT_exb_2023 through MERIT's Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_hx2_ant_exb_2023_pes, only: evaluate
    use merit_kinds,                only: wp
    implicit none
    integer, parameter    :: natoms = 3, nstates = 2
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
