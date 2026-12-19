! System:                        X2
! Functional form:               Exponential spin-orbit crossing
! Common name:                   X2_DiNT_1DSO_DPEM
! Reference:                     Jasper, Oana and Truhlar, DiNT pot/1dso.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              2
! Number of electronic surfaces: 2
! Interface:                     DPEM
! Data file:                     None
! Notes:                         Two-site Exponential spin-orbit crossing benchmark. X is a model site.

!> @brief Evaluate the DiNT Exponential spin-orbit crossing model for two sites.
module merit_x2_dint_1dso_dpem_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the Exponential spin-orbit crossing DPEM and analytic derivatives in eV and eV per angstrom.
    subroutine evaluate( x, igrad, u, ug, status )
        use merit_geometry,     only: cartesian_distance
        use merit_units,        only: bohr_to_angstrom, hartree_to_electronvolt
        use merit_legacy_units, only: published_hartree_to_kcal_mol
        use merit_status,       only: merit_status_t, status_invalid_input, status_derivative_unavailable
        real(wp), intent(in)  :: x(2,3)
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: u(2,2), ug(2,2,2,3)
        type(merit_status_t), optional, intent(out) :: status
        real(wp), parameter :: scale      = 0.52917706_wp/bohr_to_angstrom
        real(wp), parameter :: conversion = hartree_to_electronvolt/published_hartree_to_kcal_mol
        real(wp)            :: r, direction(3)
        real(wp)            :: slope(2)
        integer             :: i
        if( present(status) ) call status%clear()
        u = 0; ug = 0
        if( igrad < 0 .or. igrad > 1 )then
            if( present(status) ) call status%set(status_derivative_unavailable, 'Only first derivatives available')
            return
        endif
        r = cartesian_distance(x(1,:), x(2,:))
        if( r <= 0 )then
            if( present(status) ) call status%set(status_invalid_input, 'Coincident model sites')
            return
        endif
        direction = (x(1,:)-x(2,:))/r*scale
        r         = r*scale
        slope     = [185._wp*exp(4._wp-r), -44._wp*exp(4.45_wp-r)]*conversion
        u(1,1)    = 45._wp*conversion-slope(1)
        u(2,2)    = -slope(2)
        u(1,2)    = 78.7699966430664_wp*hartree_to_electronvolt/219474.63067_wp
        u(2,1)    = u(1,2)
        if( igrad == 0 ) return
        do i=1, 2
            ug(i,i,1,:) = slope(i)*direction
            ug(i,i,2,:) = -ug(i,i,1,:)
        enddo
    end subroutine evaluate
end module merit_x2_dint_1dso_dpem_pes

!> @brief Expose X2_DiNT_1DSO_DPEM through MERIT's Python-facing DPEM entry point.
subroutine dpem( x, igrad, u, ug )
    use merit_x2_dint_1dso_dpem_pes, only: evaluate
    use merit_kinds,                 only: wp
    implicit none
    integer, parameter    :: natoms = 2, nstates = 2
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: u(nstates,nstates), ug(nstates,nstates,natoms,3)
    call evaluate(x, igrad, u, ug)
end subroutine dpem
