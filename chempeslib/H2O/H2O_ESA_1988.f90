! System:                        H2O
! Functional form:               Damped three-distance polynomial joined to an angularly interpolated Morse tail
! Common name:                   Engel-Schinke-Staemmler A-state water photodissociation surface
! Reference:                     V. Engel, R. Schinke and V. Staemmler, J. Chem. Phys. 88, 129 (1988), doi:10.1063/1.454645
! Number of derivatives:         0
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     author parameters embedded at build time
! Notes:                         O,H,H atom order; original A-state energy zero.

!> @brief Evaluate the first absorption band of water on the dissociative A-state surface.
module chempeslib_h2o_esa_1988_pes
    use chempeslib_kinds, only: wp, real32
    implicit none
    private
    public :: evaluate
    ! Powers of OH(1), HH, OH(2); unequal OH powers have a partner with H exchanged.
    integer, parameter :: powers(3,50) = reshape([ &
        0, 0, 0, 1, 0, 0, 0, 1, 0, 2, 0, 0, 0, 2, 0, 1, 1, 0, 1, 0, 1, &
        3, 0, 0, 0, 3, 0, 2, 0, 1, 1, 2, 0, 2, 1, 0, 1, 1, 1, &
        4, 0, 0, 0, 4, 0, 3, 0, 1, 2, 0, 2, 3, 1, 0, 2, 2, 0, 1, 3, 0, 1, 2, 1, 2, 1, 1, &
        5, 0, 0, 4, 0, 1, 3, 0, 2, 4, 1, 0, 3, 1, 1, 2, 1, 2, 3, 2, 0, 2, 2, 1, 2, 3, 0, 1, 3, 1, 1, 4, 0, 0, 5, 0, &
        6, 0, 0, 5, 0, 1, 4, 0, 2, 3, 0, 3, 5, 1, 0, 4, 1, 1, 3, 1, 2, 4, 2, 0, 3, 2, 1, 2, 2, 2, 3, 3, 0, 2, 3, 1, &
        2, 4, 0, 1, 4, 1, 1, 5, 0, 0, 6, 0 ], [3, 50])

    contains

    !> @brief Return the adiabatic A-state energy in eV for O,H,H coordinates in angstrom.
    subroutine evaluate( x, igrad, p, g, d, status )
        use chempeslib_geometry, only: ordered_pair_distances
        use chempeslib_units,    only: angstrom_to_bohr, hartree_to_electronvolt
        use chempeslib_status,   only: chempeslib_status_t, status_invalid_input, status_derivative_unavailable, &
            status_numerical_error
        use, intrinsic :: ieee_arithmetic, only: ieee_is_finite, ieee_quiet_nan, ieee_value
        integer, parameter    :: natoms = 3, nstates = 1
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(natoms,3)
        real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
        type(chempeslib_status_t), intent(out), optional :: status
        type(chempeslib_status_t) :: checked
        real(wp) :: r(3), longest, weight, energy
        call ordered_pair_distances(x, [1, 2, 1], [2, 3, 3], r)
        call checked%clear()
        if( igrad /= 0 )then
            call checked%set(status_derivative_unavailable, 'The ESA water release supplies energies only')
        elseif( .not. all(ieee_is_finite(r)) .or. minval(r) <= tiny(1.0_wp) )then
            call checked%set(status_invalid_input, 'ESA water requires three distinct finite positions')
        endif
        if( present(status) ) status = checked
        if( checked%failed() )then
            p = ieee_value(0.0_wp, ieee_quiet_nan); g = p(1); d = p(1)
            return
        endif
        ! The source converts input bohr to fit lengths, and the final fit energy back to hartree.
        r       = r*angstrom_to_bohr*0.5292_wp
        longest = max(r(1), r(3))/real(0.5292_real32, wp)
        if( longest >= 5.5_wp )then
            energy = asymptote(r)
        else
            energy = short_range(r)
            if( longest > 3.5_wp )then
                weight = 0.5_wp*(1.0_wp+cos(real(1.5707963_real32, wp)*(longest-3.5_wp)))
                energy = weight*energy + (1.0_wp-weight)*asymptote(r)
            endif
        endif
        p = energy*(hartree_to_electronvolt/27.2116_wp); g = 0.0_wp; d = 0.0_wp
        if( .not. all(ieee_is_finite(p)) .or. .not. all(ieee_is_finite(g)) )then
            if( present(status) ) call status%set(status_numerical_error, 'Nonfinite result outside fit domain')
            p = ieee_value(0.0_wp, ieee_quiet_nan); g = p(1); d = p(1)
        endif
    end subroutine evaluate

    !> @brief Evaluate the symmetric inner-region expansion and both damped OH Morse terms.
    pure function short_range( r ) result( energy )
        use chempeslib_h2o_esa_parameters, only: short_fit
        real(wp), intent(in) :: r(3)
        real(wp)             :: energy, basis(0:6,3), term, offset(3), damping(3), morse(2)
        integer              :: i, a, b, c
        offset = r-1.0_wp; basis(0,:) = 1.0_wp
        do i=1, 6
            basis(i,:) = basis(i-1,:)*offset
        enddo
        energy = 0.0_wp
        do i=1, 50
            a    = powers(1,i); b = powers(2,i); c = powers(3,i)
            term = basis(a,1)*basis(c,3)
            if( a /= c ) term = term+basis(c,1)*basis(a,3)
            energy = energy+short_fit(i)*term*basis(b,2)
        enddo
        energy  = energy*product(1.0_wp-tanh([1.25_wp, 0.75_wp, 1.25_wp]*offset))
        damping = 1.0_wp-exp(-0.25_wp*r**2)
        morse   = 4.621_wp*((exp(-2.294_wp*(r([1,3])-0.971_wp))-1.0_wp)**2-1.0_wp)
        energy  = energy + damping(2)*(morse(1)*damping(3)+morse(2)*damping(1))
    end function short_range

    !> @brief Interpolate the released five-angle OH fragment potential with the RINT Legendre recurrence.
    pure function asymptote( r ) result( energy )
        use chempeslib_h2o_esa_parameters, only: angular_fit
        real(wp), intent(in) :: r(3)
        real(wp)             :: energy, separation, parameters(6), depth, alpha, fit(5,6)
        real(real32)         :: cosine, basis(0:4), term
        integer              :: l
        cosine   = real((r(1)**2+r(3)**2-r(2)**2)/(2.0_wp*r(1)*r(3)), real32)
        basis(0) = 1; basis(1) = cosine
        do l=2, 4
            term     = cosine*basis(l-1)
            basis(l) = term+term-basis(l-2)+(basis(l-2)-term)/real(l, real32)
        enddo
        fit        = reshape(angular_fit, [5, 6])
        parameters = matmul(real(basis, wp), fit)
        separation = max(r(1), r(3))/real(0.5292_real32, wp)-3.5_wp
        depth      = real(4.621_real32, wp)+parameters(1)*exp(-parameters(2)*separation-parameters(3)*separation**2)
        alpha      = real(2.294_real32, wp)+parameters(4)*exp(-parameters(5)*separation-parameters(6)*separation**2)
        energy     = depth*((exp(-alpha*(min(r(1), r(3))-real(0.971_real32, wp)))-1.0_wp)**2-1.0_wp)
    end function asymptote
end module chempeslib_h2o_esa_1988_pes

!> @brief Expose H2O_ESA_1988 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use chempeslib_h2o_esa_1988_pes, only: evaluate
    use chempeslib_kinds,            only: wp
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
