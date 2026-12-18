! System:                        C2Nm
! Functional form:               quartic force field
! Common name:                   C2Nm_Cyclic_QFF
! Reference:                     C. M. R. Rocha et al., PES_REPOSITORY, QFF_c_C2N_MINUS_TQ.f
! Number of derivatives:         0
! Gradient method:               none
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     None
! Notes:                         Local spectroscopic potential, relative to its isomer minimum.

!> @brief Evaluate the quartic force field model for the C2N anion.
module merit_c2nm_cyclic_qff_pes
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
        b        = cartesian_distance(x(2,:), x(3,:))
        opposite = cartesian_distance(x(1,:), x(2,:))
        if( min(a, b) <= 0 )then
            if( present(status) ) call status%set(status_invalid_input, 'Undefined bond angle')
            return
        endif
        cosine = max(-1._wp, min(1._wp, (a*a+b*b-opposite**2)/(2*a*b)))
        a      = a-1.35666380120678376_wp
        b      = b-1.35666380120678376_wp
        q      = [(a+b)/sqrt(2._wp), acos(cosine)-(64.7456862504041055_wp*acos(-1._wp)/180._wp), (a-b)/sqrt(2._wp)]
        value  = value + 2.70792445192339670e+00_wp*q(3)**2
        value  = value + 3.08621243778309884e+00_wp*q(3)**4
        value  = value - 1.01304976859877849e+00_wp*q(2)**1*q(3)**2
        value  = value + 3.04732613209953884e+00_wp*q(2)**2
        value  = value - 1.03971336912390395e+01_wp*q(2)**2*q(3)**2
        value  = value - 7.75585718178232497e+00_wp*q(2)**3
        value  = value + 1.31764864499161956e+01_wp*q(2)**4
        value  = value - 1.33519973764141220e+01_wp*q(1)**1*q(3)**2
        value  = value + 3.70148748695581409e+00_wp*q(1)**1*q(2)**1
        value  = value - 9.47918416518915308e+00_wp*q(1)**1*q(2)**1*q(3)**2
        value  = value - 1.16954735519925794e+01_wp*q(1)**1*q(2)**2
        value  = value + 1.99173462401525363e+01_wp*q(1)**1*q(2)**3
        value  = value + 4.30091865579677979e+00_wp*q(1)**2
        value  = value + 2.57854452183850817e+01_wp*q(1)**2*q(3)**2
        value  = value - 5.82184474721916168e+00_wp*q(1)**2*q(2)**1
        value  = value + 1.36000130060108528e+01_wp*q(1)**2*q(2)**2
        value  = value - 6.20640841580192770e+00_wp*q(1)**3
        value  = value + 4.87991702885491119e+00_wp*q(1)**3*q(2)**1
        value  = value + 5.58311917229797050e+00_wp*q(1)**4
        p      = value*0.22937104486906_wp*hartree_to_electronvolt
    end subroutine evaluate
end module merit_c2nm_cyclic_qff_pes

!> @brief Expose C2Nm_Cyclic_QFF through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,               only: wp
    use merit_c2nm_cyclic_qff_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
