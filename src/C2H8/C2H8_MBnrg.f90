! System:                        C2H8
! Functional form:               Flexible monomers, switched two-body PIP, dispersion and induced dipoles
! Common name:                   MB-nrg ch4 ch4 dimer
! Reference:                     doi:10.1021/acs.jpcb.0c08728
! Number of derivatives:         1
! Gradient method:               numerical (fourth-order Cartesian differences)
! Number of bodies:              10
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     none, all parameters embedded
! Notes:                         Gas phase, C-H-H-H-H-C-H-H-H-H in angstrom, total energy in eV.

module merit_c2h8_mbnrg_pes
    use merit_kinds,        only: wp
    use merit_mbx_neutral,  only: evaluate_dimer, methane
    use merit_mbx_fit_ch4,  only: mon1 => fit
    use merit_mbx_fit_ch4,  only: mon2 => fit
    use merit_mbx_fit_c2h8, only: pair => fit
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the ch4 ch4 total and optional frozen-monomer interaction energy.
    subroutine evaluate( x, igrad, p, g, d, interaction )
        integer, intent(in)             :: igrad
        real(wp), intent(in)            :: x(10,3)
        real(wp), intent(out)           :: p(1), g(1,10,3), d(1,1,10,3)
        real(wp), intent(out), optional :: interaction
        real(wp), parameter             :: c6(4)   = [303.247_wp, 104.10825_wp, 104.10825_wp, 36.78116875_wp]
        real(wp), parameter             :: beta(4) = [3.37925_wp, 3.25885_wp, 3.25885_wp, 4.05972_wp]
        call evaluate_dimer(x, igrad, p, g, d, interaction, 5, [methane, methane], c6, beta, mon1, mon2, pair)
    end subroutine evaluate
end module merit_c2h8_mbnrg_pes

!> @brief Evaluate the ch4 ch4 dimer through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_c2h8_mbnrg_pes, only: evaluate
    use merit_kinds,          only: wp
    implicit none
    integer, parameter    :: natoms = 10, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
