! System:                        WaterCluster
! Functional form:               Flexible-water many-body expansion through four-body order
! Common name:                   q-AQUA v1
! Reference:                     Yu et al., doi:10.1021/acs.jpclett.2c00966
! Number of derivatives:         1
! Gradient method:               Numerical monomer and charge derivatives with analytic many-body terms
! Number of bodies:              variable
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded q-AQUA v1 polynomial coefficients
! Notes:                         O,H,H triples for 2–32 intact water monomers. Coordinates in angstrom.

!> @brief Evaluate the q-AQUA flexible-water potential including intramolecular distortion.
module merit_watercluster_qaqua_2022_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return energy in eV and Cartesian gradients in eV/angstrom.
    subroutine evaluate( x, natoms, igrad, p, g, d )
        use merit_qaqua,                   only: cluster => evaluate
        use merit_units,                   only: hartree_to_electronvolt
        use, intrinsic :: ieee_arithmetic, only: ieee_value, ieee_quiet_nan
        integer, intent(in)   :: natoms, igrad
        real(wp), intent(in)  :: x(10000,3)
        real(wp), intent(out) :: p(1), g(1,natoms,3), d(1,1,natoms,3)
        integer               :: ierr
        p = ieee_value(0.0_wp, ieee_quiet_nan)
        g = 0.0_wp
        d = 0.0_wp
        if( natoms < 6 .or. natoms > 96 .or. mod(natoms, 3) /= 0 .or. igrad < 0 .or. igrad > 2 ) return
        call cluster(x(:natoms,:), p(1), g(1,:,:), ierr)
        p = p*hartree_to_electronvolt
        g = g*hartree_to_electronvolt
        if( igrad == 0 ) g = 0.0_wp
    end subroutine evaluate
end module merit_watercluster_qaqua_2022_pes

!> @brief Expose q-AQUA for water clusters through the Python-facing PES entry point.
subroutine pes( x, natoms, igrad, p, g, d )
    use merit_kinds,                       only: wp
    use merit_watercluster_qaqua_2022_pes, only: evaluate
    implicit none
    integer, parameter    :: nstates = 1
    integer, intent(in)   :: natoms, igrad
    real(wp), intent(in)  :: x(10000,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, natoms, igrad, p, g, d)
end subroutine pes
