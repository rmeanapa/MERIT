! System:                        C2O4
! Functional form:               Flexible monomers, switched two-body PIP, dispersion and induced dipoles
! Common name:                   MB-nrg co2 co2 dimer
! Reference:                     doi:10.1021/acs.jctc.9b01175
! Number of derivatives:         1
! Gradient method:               numerical (fourth-order Cartesian differences)
! Number of bodies:              6
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     none, all parameters embedded
! Notes:                         Gas phase, C-O-O-C-O-O in angstrom, total energy in eV.

module merit_c2o4_mbnrg_pes
    use merit_kinds,        only: wp
    use merit_mbx_neutral,  only: evaluate_dimer, carbon_dioxide
    use merit_mbx_fit_co2,  only: mon1 => fit
    use merit_mbx_fit_co2,  only: mon2 => fit
    use merit_mbx_fit_c2o4, only: pair => fit
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the co2 co2 total and optional frozen-monomer interaction energy.
    subroutine evaluate( x, igrad, p, g, d, interaction )
        integer, intent(in)             :: igrad
        real(wp), intent(in)            :: x(6,3)
        real(wp), intent(out)           :: p(1), g(1,6,3), d(1,1,6,3)
        real(wp), intent(out), optional :: interaction
        real(wp), parameter             :: c6(4)   = [321.00932864_wp, 219.55020747_wp, 219.55020747_wp, 170.09525896_wp]
        real(wp), parameter             :: beta(4) = [3.43054_wp, 3.82894_wp, 3.82894_wp, 3.92759_wp]
        call evaluate_dimer(x, igrad, p, g, d, interaction, 3, [carbon_dioxide, carbon_dioxide], c6, beta, mon1, mon2, pair)
    end subroutine evaluate
end module merit_c2o4_mbnrg_pes

!> @brief Evaluate the co2 co2 dimer through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_c2o4_mbnrg_pes, only: evaluate
    use merit_kinds,          only: wp
    implicit none
    integer, parameter    :: natoms = 6, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
