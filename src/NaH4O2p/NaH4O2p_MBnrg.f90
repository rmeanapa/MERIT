! System:                        NaH4O2p
! Functional form:               Flexible water monomers, two- and three-body PIPs, dispersion and induced dipoles
! Common name:                   MB-nrg Na(+) dihydrate
! Reference:                     Riera, Brown and Paesani, J. Phys. Chem. A 122, 5811 (2018), doi:10.1021/acs.jpca.8b04106
! Number of derivatives:         1
! Gradient method:               numerical (fourth-order Cartesian differences)
! Number of bodies:              7
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     none, all parameters embedded
! Notes:                         Gas phase, O-H-H-O-H-H-Na in angstrom, total energy in eV.

module merit_nah4o2p_mbnrg_pes
    use merit_kinds,                         only: wp
    use merit_mbx_dihydrate,                 only: evaluate_dihydrate
    use merit_mbx_na_dihydrate_coefficients, only: coeff, k, r0, switch_r
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the Na(+)-water total and optional explicit three-body energy.
    subroutine evaluate( x, igrad, p, g, d, explicit_three_body )
        integer, intent(in)             :: igrad
        real(wp), intent(in)            :: x(7,3)
        real(wp), intent(out)           :: p(1), g(1,7,3), d(1,1,7,3)
        real(wp), intent(out), optional :: explicit_three_body
        call evaluate_dihydrate(11, coeff, k, r0, switch_r, x, igrad, p, g, d, explicit_three_body)
    end subroutine evaluate
end module merit_nah4o2p_mbnrg_pes

!> @brief Evaluate the Na(+) dihydrate through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_nah4o2p_mbnrg_pes, only: evaluate
    use merit_kinds,             only: wp
    implicit none
    integer, parameter    :: natoms = 7, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
