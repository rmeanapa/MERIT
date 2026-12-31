! System:                        CH2O3
! Functional form:               Flexible monomers, switched two-body PIP, dispersion and induced dipoles
! Common name:                   MB-nrg h2o co2 dimer
! Reference:                     doi:10.1021/acs.jctc.9b01175
! Number of derivatives:         1
! Gradient method:               numerical (fourth-order Cartesian differences)
! Number of bodies:              6
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     none, all parameters embedded
! Notes:                         Gas phase, O-H-H-C-O-O in angstrom, total energy in eV.

module merit_ch2o3_mbnrg_pes
    use merit_kinds,         only: wp
    use merit_mbx_neutral,   only: evaluate_dimer, water, carbon_dioxide, mon1 => water_fit
    use merit_mbx_fit_co2,   only: mon2 => fit
    use merit_mbx_fit_ch2o3, only: pair => fit
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the h2o co2 total and optional frozen-monomer interaction energy.
    subroutine evaluate( x, igrad, p, g, d, interaction )
        integer, intent(in)             :: igrad
        real(wp), intent(in)            :: x(6,3)
        real(wp), intent(out)           :: p(1), g(1,6,3), d(1,1,6,3)
        real(wp), intent(out), optional :: interaction
        real(wp), parameter             :: c6(4)   = [223.8723_wp, 176.5128_wp, 106.2522_wp, 77.9633_wp]
        real(wp), parameter             :: beta(4) = [3.54868_wp, 3.87591_wp, 3.1436_wp, 3.71826_wp]
        call evaluate_dimer(x, igrad, p, g, d, interaction, 3, [water, carbon_dioxide], c6, beta, mon1, mon2, pair)
    end subroutine evaluate
end module merit_ch2o3_mbnrg_pes

!> @brief Evaluate the h2o co2 dimer through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_ch2o3_mbnrg_pes, only: evaluate
    use merit_kinds,           only: wp
    implicit none
    integer, parameter    :: natoms = 6, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
