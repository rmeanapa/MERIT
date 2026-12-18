! System:                        C2Nm
! Functional form:               quartic force field
! Common name:                   C2Nm_Linear_MORSE_SINE
! Reference:                     C. M. R. Rocha et al., PES_REPOSITORY, MORSE_SINE_l_C2N_MINUS_TQ.f
! Number of derivatives:         0
! Gradient method:               none
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     None
! Notes:                         Local spectroscopic potential, relative to its isomer minimum.

!> @brief Evaluate the quartic force field model for the C2N anion.
module merit_c2nm_linear_morse_sine_pes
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
        a      = 1-exp(-3.686726871667795_wp*a)
        b      = 1-exp(-3.4013268258694649_wp*b)
        q      = [a, b, sin(acos(cosine)-acos(-1._wp))]
        value  = value + 2.07072614070413802e-01_wp*q(3)**2
        value  = value + 9.01787407354172760e-02_wp*q(3)**4
        value  = value - 7.12106760368727831e-02_wp*q(2)**1*q(3)**2
        value  = value + 2.37330730892507613e-01_wp*q(2)**2
        value  = value - 5.17418052339062989e-02_wp*q(2)**2*q(3)**2
        value  = value + 7.36543647597437401e-02_wp*q(2)**3
        value  = value + 3.67514109118706259e-02_wp*q(2)**4
        value  = value - 1.18657922413054950e-01_wp*q(1)**1*q(3)**2
        value  = value + 1.66185637165770922e-01_wp*q(1)**1*q(2)**1
        value  = value + 9.68175808110437602e-02_wp*q(1)**1*q(2)**1*q(3)**2
        value  = value + 2.10338370579740133e-03_wp*q(1)**1*q(2)**2
        value  = value - 6.79997087102768988e-03_wp*q(1)**1*q(2)**3
        value  = value + 4.54838982894761878e-01_wp*q(1)**2
        value  = value - 6.48875063321988077e-02_wp*q(1)**2*q(3)**2
        value  = value + 1.09872390521440710e-01_wp*q(1)**2*q(2)**1
        value  = value - 1.38423305663865487e-02_wp*q(1)**2*q(2)**2
        value  = value + 1.41156925725960530e-01_wp*q(1)**3
        value  = value + 1.02818689170441596e-01_wp*q(1)**3*q(2)**1
        value  = value + 5.86571012707392189e-02_wp*q(1)**4
        p      = value*0.22937104486906_wp*hartree_to_electronvolt
    end subroutine evaluate
end module merit_c2nm_linear_morse_sine_pes

!> @brief Expose C2Nm_Linear_MORSE_SINE through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                      only: wp
    use merit_c2nm_linear_morse_sine_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
