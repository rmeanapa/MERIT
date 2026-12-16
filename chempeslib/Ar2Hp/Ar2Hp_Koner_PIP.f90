! System:                        Ar2Hp
! Functional form:               Pair fits plus a three-body permutationally invariant polynomial
! Common name:                   Koner Ar2H+
! Reference:                     Debasish Koner, Ar2HplusPES
! Number of derivatives:         1
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Koner coeff.dat embedded during preparation
! Notes:                         Atom order H, Ar, Ar. Zero at the released ArH+ + Ar asymptote.

module chempeslib_ar2hp_koner_pip_pes
    use chempeslib_kinds,     only: wp
    use chempeslib_ar2hp_fit, only: ar2hpes
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Evaluate the interaction energy and Cartesian derivatives of Ar2H+.
    subroutine evaluate( x, igrad, p, g, d, status )
        use chempeslib_geometry, only: all_pair_distances, all_pair_distances_and_jacobian
        use chempeslib_units,    only: angstrom_to_bohr, electronvolt_to_kilocalorie_per_mole
        use chempeslib_status,   only: chempeslib_status_t, status_invalid_input, status_derivative_unavailable, &
            status_numerical_error
        use, intrinsic :: ieee_arithmetic, only: ieee_is_finite, ieee_quiet_nan, ieee_value
        integer, parameter    :: natoms = 3, nstates = 1
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(natoms,3)
        real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
        type(chempeslib_status_t), intent(out), optional :: status
        type(chempeslib_status_t) :: checked
        real(wp) :: r(3), energy, radial(3), jacobian(3,9)
        call all_pair_distances(x, r)
        call checked%clear()
        if( igrad < 0 .or. igrad > 1 )then
            call checked%set(status_derivative_unavailable, 'Ar2H+ supplies energy and first derivatives')
        elseif( .not. all(ieee_is_finite(r)) .or. minval(r) <= tiny(1.0_wp) )then
            call checked%set(status_invalid_input, 'Ar2H+ requires three distinct finite positions')
        endif
        if( present(status) ) status = checked
        if( checked%failed() )then
            p = ieee_value(0.0_wp, ieee_quiet_nan); g = p(1); d = p(1)
            return
        endif
        r = r*angstrom_to_bohr
        call ar2hpes(r(1), r(2), r(3), energy, radial)
        p = energy/electronvolt_to_kilocalorie_per_mole; g = 0; d = 0
        if( igrad == 1 )then
            ! Below four bohr the original clamps the energy but still returns the fitted slope.
            call all_pair_distances_and_jacobian(x, r, jacobian)
            g(1,:,:) = transpose(reshape(matmul(radial, jacobian), [3, 3]))*angstrom_to_bohr/ &
                & electronvolt_to_kilocalorie_per_mole
        endif
        if( .not. all(ieee_is_finite(p)) .or. .not. all(ieee_is_finite(g)) )then
            if( present(status) ) call status%set(status_numerical_error, 'Nonfinite result outside fit domain')
            p = ieee_value(0.0_wp, ieee_quiet_nan); g = p(1); d = p(1)
        endif
    end subroutine evaluate
end module chempeslib_ar2hp_koner_pip_pes

!> @brief Expose Ar2Hp_Koner_PIP through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use chempeslib_ar2hp_koner_pip_pes, only: evaluate
    use chempeslib_kinds,               only: wp
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
