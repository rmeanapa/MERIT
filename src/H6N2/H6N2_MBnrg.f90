! System:                        H6N2
! Functional form:               Flexible monomers, switched two-body PIP, dispersion and induced dipoles
! Common name:                   MB-nrg nh3 nh3 dimer
! Reference:                     doi:10.1063/5.0063198
! Number of derivatives:         1
! Gradient method:               numerical (fourth-order Cartesian differences)
! Number of bodies:              8
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     none, all parameters embedded
! Notes:                         Gas phase, N-H-H-H-N-H-H-H in angstrom, total energy in eV.

module merit_h6n2_mbnrg_pes
    use merit_kinds,        only: wp
    use merit_mbx_neutral,  only: evaluate_dimer, ammonia
    use merit_mbx_fit_nh3,  only: mon1 => fit
    use merit_mbx_fit_nh3,  only: mon2 => fit
    use merit_mbx_fit_h6n2, only: pair => fit
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the nh3 nh3 total and optional frozen-monomer interaction energy.
    subroutine evaluate( x, igrad, p, g, d, interaction )
        integer, intent(in)             :: igrad
        real(wp), intent(in)            :: x(8,3)
        real(wp), intent(out)           :: p(1), g(1,8,3), d(1,1,8,3)
        real(wp), intent(out), optional :: interaction
        real(wp), parameter             :: c6(4)   = [243.7007_wp, 98.6092_wp, 98.6092_wp, 39.9906_wp]
        real(wp), parameter             :: beta(4) = [3.11493_wp, 3.4174_wp, 3.4174_wp, 3.78007_wp]
        call evaluate_dimer(x, igrad, p, g, d, interaction, 4, [ammonia, ammonia], c6, beta, mon1, mon2, pair)
    end subroutine evaluate
end module merit_h6n2_mbnrg_pes

!> @brief Evaluate the nh3 nh3 dimer through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_h6n2_mbnrg_pes, only: evaluate
    use merit_kinds,          only: wp
    implicit none
    integer, parameter    :: natoms = 8, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
