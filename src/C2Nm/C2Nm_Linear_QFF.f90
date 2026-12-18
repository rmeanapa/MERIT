! System:                        C2Nm
! Functional form:               quartic force field
! Common name:                   C2Nm_Linear_QFF
! Reference:                     C. M. R. Rocha et al., PES_REPOSITORY, QFF_l_C2N_MINUS_TQ.f
! Number of derivatives:         0
! Gradient method:               none
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     None
! Notes:                         Local spectroscopic potential, relative to its isomer minimum.

!> @brief Evaluate the quartic force field model for the C2N anion.
module merit_c2nm_linear_qff_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the quartic force field PES energy in eV.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_geometry, only: cartesian_distance
        use merit_units,    only: hartree_to_electronvolt
        use merit_status,   only: merit_status_t, status_invalid_input, status_derivative_unavailable
        real(wp), intent(in)  :: x(3,3)
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        type(merit_status_t), optional, intent(out) :: status
        real(wp) :: a, b, opposite, cosine, q(3), value
        if( present(status) ) call status%clear()
        p = 0; g = 0; d = 0
        if( igrad /= 0 )then
            if( present(status) ) call status%set(status_derivative_unavailable, 'Energy only')
            return
        endif
        value    = 0
        a        = cartesian_distance(x(1,:), x(3,:))
        b        = cartesian_distance(x(1,:), x(2,:))
        opposite = cartesian_distance(x(2,:), x(3,:))
        if( min(a, b) <= 0 )then
            if( present(status) ) call status%set(status_invalid_input, 'Undefined bond angle')
            return
        endif
        cosine = max(-1._wp, min(1._wp, (a*a+b*b-opposite**2)/(2*a*b)))
        a      = a-1.20370612208376171_wp
        b      = b-1.35938671502126041_wp
        q      = [a, b, sin(acos(cosine)-acos(-1._wp))]
        value  = value + 2.07072614070413802e-01_wp*q(3)**2
        value  = value + 9.01787407354172760e-02_wp*q(3)**4
        value  = value - 2.42210782692515281e-01_wp*q(2)**1*q(3)**2
        value  = value + 2.74568496349317837e+00_wp*q(2)**2
        value  = value - 1.86683179337122557e-01_wp*q(2)**2*q(3)**2
        value  = value - 6.44067029083846165e+00_wp*q(2)**3
        value  = value + 8.66130998964011845e+00_wp*q(2)**4
        value  = value - 4.37459351096482041e-01_wp*q(1)**1*q(3)**2
        value  = value + 2.08392850543503405e+00_wp*q(1)**1*q(2)**1
        value  = value + 1.21406951840330568e+00_wp*q(1)**1*q(2)**1*q(3)**2
        value  = value - 3.45434779526179758e+00_wp*q(1)**1*q(2)**2
        value  = value + 2.72653510840947000e+00_wp*q(1)**1*q(2)**3
        value  = value + 6.18215099970336190e+00_wp*q(1)**2
        value  = value - 7.55514953596582439e-02_wp*q(1)**2*q(3)**2
        value  = value + 1.23803785421947143e+00_wp*q(1)**2*q(2)**1
        value  = value - 4.44750601281529878e+00_wp*q(1)**2*q(2)**2
        value  = value - 1.57185532519409037e+01_wp*q(1)**3
        value  = value + 3.51854497075201289e+00_wp*q(1)**3*q(2)**1
        value  = value + 2.07361795368328679e+01_wp*q(1)**4
        p      = value*0.22937104486906_wp*hartree_to_electronvolt
    end subroutine evaluate
end module merit_c2nm_linear_qff_pes

!> @brief Expose C2Nm_Linear_QFF through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,               only: wp
    use merit_c2nm_linear_qff_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
