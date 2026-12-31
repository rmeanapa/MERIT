! System:                        CH6O
! Functional form:               Flexible monomers, switched two-body PIP, dispersion and induced dipoles
! Common name:                   MB-nrg h2o ch4 dimer
! Reference:                     doi:10.1021/acs.jpcb.0c08728
! Number of derivatives:         1
! Gradient method:               numerical (fourth-order Cartesian differences)
! Number of bodies:              8
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     none, all parameters embedded
! Notes:                         Gas phase, O-H-H-C-H-H-H-H in angstrom, total energy in eV.

module merit_ch6o_mbnrg_pes
    use merit_kinds,        only: wp
    use merit_mbx_neutral,  only: evaluate_dimer, water, methane, mon1 => water_fit
    use merit_mbx_fit_ch4,  only: mon2 => fit
    use merit_mbx_fit_ch6o, only: pair => fit
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the h2o ch4 total and optional frozen-monomer interaction energy.
    subroutine evaluate( x, igrad, p, g, d, interaction )
        integer, intent(in)             :: igrad
        real(wp), intent(in)            :: x(8,3)
        real(wp), intent(out)           :: p(1), g(1,8,3), d(1,1,8,3)
        real(wp), intent(out), optional :: interaction
        real(wp), parameter             :: c6(4)   = [222.003_wp, 80.628_wp, 105.979_wp, 37.176_wp]
        real(wp), parameter             :: beta(4) = [2.87176_wp, 3.79757_wp, 3.68542_wp, 4.01558_wp]
        call evaluate_dimer(x, igrad, p, g, d, interaction, 3, [water, methane], c6, beta, mon1, mon2, pair)
    end subroutine evaluate
end module merit_ch6o_mbnrg_pes

!> @brief Evaluate the h2o ch4 dimer through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_ch6o_mbnrg_pes, only: evaluate
    use merit_kinds,          only: wp
    implicit none
    integer, parameter    :: natoms = 8, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
