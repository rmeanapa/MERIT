! System:                        CsH2Op
! Functional form:               Flexible water, switched two-body PIP, dispersion and induced dipoles
! Common name:                   MB-nrg Cs(+) + water dimer
! Reference:                     Riera et al., J. Chem. Phys. 147, 161715 (2017), doi:10.1063/1.4993213
! Number of derivatives:         1
! Gradient method:               numerical (interaction), analytic (water monomer)
! Number of bodies:              4
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     none, all parameters embedded
! Notes:                         Gas phase, O-H-H-Cs in angstrom, total energy in eV.

module merit_csh2op_mbnrg_pes
    use merit_kinds,                 only: wp
    use merit_mbx_ion_water,         only: evaluate_dimer
    use merit_mbx_alkali_polynomial, only: alkali_short_range
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the Cs(+)-water total and optional frozen-monomer interaction energy.
    subroutine evaluate( x, igrad, p, g, d, interaction )
        integer, intent(in)             :: igrad
        real(wp), intent(in)            :: x(4,3)
        real(wp), intent(out)           :: p(1), g(1,4,3), d(1,1,4,3)
        real(wp), intent(out), optional :: interaction
        call evaluate_dimer(alkali_short_range, 55, x, igrad, p, g, d, interaction)
    end subroutine evaluate
end module merit_csh2op_mbnrg_pes

!> @brief Evaluate the Cs(+)-water dimer through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_csh2op_mbnrg_pes, only: evaluate
    use merit_kinds,            only: wp
    implicit none
    integer, parameter    :: natoms = 4, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
