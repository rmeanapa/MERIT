! System:                        HeH2p
! Functional form:               Symmetric Aguado-Paniagua polynomial and long-range ion-induced interactions
! Common name:                   Sahoo et al. refined HeH2+ surface
! Reference:                     J. Sahoo et al., J. Chem. Phys. (2024), doi:10.1063/5.0233558
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     author parameters embedded at build time
! Notes:                         H,H,He; zero at complete three-body dissociation.

!> @brief Evaluate the refined 2024 ground-state fit for H + HeH+ to H2+ + He.
module chempeslib_heh2p_ap_lr_2024_pes
    use chempeslib_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the absolute dissociation-referenced energy and its requested Cartesian derivative.
    subroutine evaluate( x, igrad, p, g, d, status )
        use chempeslib_geometry, only: ordered_pair_distances, ordered_pair_distance_jacobian, &
            transform_internal_gradient_to_cartesian
        use chempeslib_heh2p_sahoo_parameters, only: heh, hh
        use chempeslib_status,                 only: chempeslib_status_t, status_derivative_unavailable, status_invalid_input, &
            status_numerical_error
        use chempeslib_units,              only: angstrom_to_bohr, hartree_to_electronvolt, hartree_per_bohr_to_ev_per_angstrom
        use, intrinsic :: ieee_arithmetic, only: ieee_is_finite, ieee_value, ieee_quiet_nan
        integer, parameter    :: natoms = 3, nstates = 1
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(natoms,3)
        real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
        type(chempeslib_status_t), intent(out), optional :: status
        integer, parameter :: first(3) = [3, 3, 1], second(3) = [1, 2, 2]
        real(wp)           :: lengths(3), r(3), pair(3), radial(1,3), three_body, slopes(3), jacobian(3,9)
        type(chempeslib_status_t) :: checked
        call checked%clear()
        call ordered_pair_distances(x, first, second, lengths)
        if( igrad < 0 .or. igrad > 1 )then
            call checked%set(status_derivative_unavailable, 'The HeH2+ AP surface provides first derivatives')
        elseif( .not. all(ieee_is_finite(lengths)) .or. minval(lengths) <= tiny(1.0_wp) )then
            call checked%set(status_invalid_input, 'The HeH2+ fit requires three distinct finite positions')
        endif
        if( present(status) ) status = checked
        if( checked%failed() )then
            p = ieee_value(0.0_wp, ieee_quiet_nan); g = p(1); d = p(1)
            return
        endif
        r = lengths*angstrom_to_bohr
        call pair_term(r(1), heh, .true., pair(1), radial(1,1))
        call pair_term(r(2), heh, .true., pair(2), radial(1,2))
        call pair_term(r(3), hh, .false., pair(3), radial(1,3))
        call three_body_term(r, three_body, slopes)
        p = (sum(pair)+three_body)*hartree_to_electronvolt
        g = 0.0_wp; d = 0.0_wp
        if( igrad == 1 )then
            radial(1,:) = (radial(1,:)+slopes)*hartree_per_bohr_to_ev_per_angstrom
            call ordered_pair_distance_jacobian(x, first, second, lengths, jacobian)
            call transform_internal_gradient_to_cartesian(radial, jacobian, g)
        endif
        if( .not. all(ieee_is_finite(p)) .or. .not. all(ieee_is_finite(g)) )then
            if( present(status) ) call status%set(status_numerical_error, 'Nonfinite result outside fit domain')
            p = ieee_value(0.0_wp, ieee_quiet_nan); g = p(1); d = p(1)
        endif
    end subroutine evaluate

    !> @brief Add the damped induction tail to one fitted HeH+ or H2+ pair and differentiate both terms.
    pure subroutine pair_term( r, a, helium, energy, derivative )
        real(wp), intent(in)  :: r, a(13)
        logical, intent(in)   :: helium
        real(wp), intent(out) :: energy, derivative
        real(wp), parameter   :: c_he(4) = [1.384_wp/2, 2.275_wp/2, 20.41_wp/6, 10.620_wp/2+37.56_wp/24]
        real(wp), parameter   :: c_h(4)  = [4.5_wp/2, 15.0_wp/2, 159.75_wp/6, 131.25_wp/2+1333.125_wp/24]
        integer, parameter    :: n(4)    = [4, 6, 7, 8]
        real(wp)              :: coeff(4), offset, inverse, exp_r, q, dq, repulsion, term
        integer               :: i
        if( helium )then
            coeff = c_he; offset = 8.0_wp*exp(1.4633_wp-r)
        else
            coeff = c_h; offset = 10.0_wp*exp(2.005815_wp-r)
        endif
        exp_r     = exp(-a(13)*r)
        q         = r*exp_r; dq = (1.0_wp-a(13)*r)*exp_r
        repulsion = a(1)*exp(-a(2)*r)/r
        energy    = repulsion; derivative = -repulsion*(1.0_wp/r+a(2))
        do i=1, 10
            energy     = energy+a(i+2)*q**i
            derivative = derivative+a(i+2)*i*q**(i-1)*dq
        enddo
        inverse = 1.0_wp/(r+offset)
        do i=1, 4
            term       = coeff(i)*inverse**n(i)
            energy     = energy-term
            derivative = derivative+n(i)*term*inverse*(1.0_wp-offset)
        enddo
    end subroutine pair_term

    !> @brief Contract the 78 exchange-symmetrized three-body terms and their three radial derivatives.
    pure subroutine three_body_term( r, energy, derivative )
        use chempeslib_heh2p_sahoo_parameters, only: powers, coefficients, copies, decay
        real(wp), intent(in)  :: r(3)
        real(wp), intent(out) :: energy, derivative(3)
        real(wp)              :: factor(3), q(3), basis(-1:7,3), weight
        integer               :: i, perm, a, b, c, j
        factor = exp(-decay*r); q = r*factor
        ! The sentinel makes the derivative of a zeroth power exactly zero.
        basis(-1,:) = 0.0_wp; basis(0,:) = 1.0_wp
        do j=1, 7
            basis(j,:) = basis(j-1,:)*q
        enddo
        energy = 0.0_wp; derivative = 0.0_wp
        do i=1, size(coefficients)
            c = powers(3, i); weight = coefficients(i)
            do perm=1, copies(i)
                a             = powers(perm, i); b = powers(3-perm, i)
                energy        = energy + weight*basis(a,1)*basis(b,2)*basis(c,3)
                derivative(1) = derivative(1) + weight*a*basis(a-1,1)*basis(b,2)*basis(c,3)
                derivative(2) = derivative(2) + weight*b*basis(a,1)*basis(b-1,2)*basis(c,3)
                derivative(3) = derivative(3) + weight*c*basis(a,1)*basis(b,2)*basis(c-1,3)
            enddo
        enddo
        derivative = derivative*(1.0_wp-decay*r)*factor
    end subroutine three_body_term
end module chempeslib_heh2p_ap_lr_2024_pes

!> @brief Expose HeH2p_AP_LR_2024 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use chempeslib_heh2p_ap_lr_2024_pes, only: evaluate
    use chempeslib_kinds,                only: wp
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
