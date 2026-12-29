! System:                        HC2O4m
! Functional form:               transfer-learning PhysNet with D3(BJ) dispersion
! Common name:                   hydrogen oxalate CCSD(T) PhysNet
! Reference:                     Andreichev et al., arXiv:2508.06419; MMunibas/oxalate
! Number of derivatives:         1
! Gradient method:               numerical centered Cartesian difference
! Number of bodies:              7
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     none; checkpoint and D3 tables embedded in Fortran
! Notes:                         Native atom order C,C,O,O,O,O,H; energy in eV.

!> @brief Evaluate the self-contained CCSD(T) transfer-learning PhysNet hydrogen-oxalate PES.
module merit_hc2o4m_physnet_ccsdt_2025_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the seven-atom Cartesian energy and optional numerical gradient.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_hc2o4m_physnet_runtime, only: evaluate_physnet
        use merit_status,                 only: merit_status_t
        type(merit_status_t), intent(out), optional :: status
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(7,3)
        real(wp), intent(out) :: p(1), g(1,7,3), d(1,1,7,3)
        call evaluate_physnet(x, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_hc2o4m_physnet_ccsdt_2025_pes

!> @brief Expose the hydrogen-oxalate PhysNet fit through MERIT's Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                         only: wp
    use merit_hc2o4m_physnet_ccsdt_2025_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 7, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
