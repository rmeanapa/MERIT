! System:                        H2O
! Functional form:               Morse pair terms and damped symmetrized polynomial
! Common name:                   Partridge-Schwenke empirical water monomer
! Reference:                     H. Partridge and D. W. Schwenke, J. Chem. Phys. 106, 4618 (1997), doi:10.1063/1.473987
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     none, released coefficients embedded
! Notes:                         O-H-H geometry in angstrom; pot_nasa energy zero.

!> @brief Evaluate the ground-state Partridge-Schwenke water monomer and its Cartesian gradient.
module merit_h2o_ps_1997_pes
    use merit_kinds,            only: wp
    use merit_ps_water_monomer, only: monomer_evaluate => evaluate
    use merit_status,           only: merit_status_t
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the isolated water energy and optional analytic Cartesian gradient.
    subroutine evaluate( x, igrad, p, g, d, status )
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(3,3)
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        type(merit_status_t), intent(out), optional :: status
        call monomer_evaluate(x, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_h2o_ps_1997_pes

!> @brief Expose H2O_PS_1997 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_h2o_ps_1997_pes, only: evaluate
    use merit_kinds,           only: wp
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
