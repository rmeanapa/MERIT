! System:                        X2
! Functional form:               Buckingham exp-6
! Common name:                   X2_DiNT_BUCK
! Reference:                     Jasper, Oana and Truhlar, DiNT pot/BUCK.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              2
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     None
! Notes:                         Two-site Buckingham exp-6 benchmark. X is a model site.

!> @brief Evaluate the DiNT Buckingham exp-6 model for two sites.
module merit_x2_dint_buck_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the Buckingham exp-6 PES and analytic derivatives in eV and eV per angstrom.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_geometry, only: cartesian_distance
        use merit_units,    only: bohr_to_angstrom, hartree_to_electronvolt
        use merit_status,   only: merit_status_t, status_invalid_input, status_derivative_unavailable
        real(wp), intent(in)  :: x(2,3)
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: p(1), g(1,2,3), d(1,1,2,3)
        type(merit_status_t), optional, intent(out) :: status
        real(wp), parameter :: scale      = 0.529177249_wp/bohr_to_angstrom
        real(wp), parameter :: conversion = hartree_to_electronvolt/219474.63067_wp
        real(wp)            :: r, direction(3)
        real(wp), parameter :: amp = 10._wp**8.038880348205566_wp, decay = 0.28997161984443665_wp
        real(wp)            :: repulsion, attraction, slope
        if( present(status) ) call status%clear()
        p = 0; g = 0; d = 0
        if( igrad < 0 .or. igrad > 1 )then
            if( present(status) ) call status%set(status_derivative_unavailable, 'Only first derivatives available')
            return
        endif
        r = cartesian_distance(x(1,:), x(2,:))
        if( r <= 0 )then
            if( present(status) ) call status%set(status_invalid_input, 'Coincident model sites')
            return
        endif
        direction  = (x(1,:)-x(2,:))/r*scale
        r          = r*scale
        repulsion  = amp*exp(-r/decay)
        attraction = (9.735404968261719_wp/r)**6
        p          = conversion*(repulsion-attraction)
        slope      = conversion*(6*attraction/r-repulsion/decay)
        if( igrad == 0 ) return
        g(1,1,:) = slope*direction
        g(1,2,:) = -g(1,1,:)
    end subroutine evaluate
end module merit_x2_dint_buck_pes

!> @brief Expose X2_DiNT_BUCK through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,            only: wp
    use merit_x2_dint_buck_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 2, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
