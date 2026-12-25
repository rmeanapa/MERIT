!> @brief Evaluate the linear A-H-B proton transfer model.
module merit_ahb_transfer
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_transfer

    contains

    !> @brief Return the energy in eV and its Cartesian gradient in eV per angstrom.
    subroutine evaluate_transfer( x, igrad, confined, p, g, d, status )
        use merit_geometry, only: all_pair_distances, all_pair_distance_jacobian, transform_internal_gradient_to_cartesian
        use merit_status,   only: merit_status_t, status_invalid_input, status_derivative_unavailable
        use merit_units,    only: electronvolt_to_kilocalorie_per_mole
        real(wp), intent(in)  :: x(3,3)
        logical, intent(in)   :: confined
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        type(merit_status_t), optional, intent(out) :: status
        real(wp)            :: r(3), jac(3,9), radial(1,3)
        real(wp), parameter :: depth     = 60.0_wp, alpha = 2.52_wp, equilibrium = 0.95_wp
        real(wp), parameter :: amplitude = 2.32e5_wp, decay = 3.15_wp, dispersion = 2.31e4_wp
        real(wp)            :: q, z(2), repulsion, attraction, morse_slope(2), dq, dr
        ! Option 2 wall coefficients are fixed by the released QML fit, in angstrom and kcal/mol.
        real(wp), parameter :: scale = 0.52917720835354106_wp, rate = 8/scale, height = 62.751_wp
        real(wp)            :: inner, outer
        p = 0; g = 0; d = 0
        if( present(status) ) call status%clear()
        call all_pair_distances(x, r)
        if( any(r <= 0.0_wp) )then
            if( present(status) ) call status%set(status_invalid_input, "Coincident sites")
            return
        endif
        ! Pair order AH, AB, HB. Project H relative to the AB midpoint.
        q          = (r(1)**2-r(3)**2)/(2*r(2))
        z          = exp(-alpha*(r(2)/2+[q, -q]-equilibrium))
        repulsion  = amplitude*exp(-decay*r(2))
        attraction = dispersion/r(2)**6
        p          = (depth*(sum((1-z)**2)-1)+repulsion-attraction)/electronvolt_to_kilocalorie_per_mole
        inner      = 0; outer = 0
        if( confined )then
            inner = height*exp(-rate*(r(2)-3.1_wp*scale))
            outer = height*exp( rate*(r(2)-6.5_wp*scale))
            p     = p+(inner+outer)/electronvolt_to_kilocalorie_per_mole
        endif
        if( igrad == 1 )then
            morse_slope = 2*depth*alpha*z*(1-z)
            dq          = morse_slope(1)-morse_slope(2)
            dr          = sum(morse_slope)/2-decay*repulsion+6*attraction/r(2)+rate*(outer-inner)
            radial(1,:) = [dq*r(1)/r(2), dr-dq*q/r(2), -dq*r(3)/r(2)]/electronvolt_to_kilocalorie_per_mole
            call all_pair_distance_jacobian(x, r, jac)
            call transform_internal_gradient_to_cartesian(radial, jac, g)
        elseif( igrad /= 0 )then
            if( present(status) ) call status%set(status_derivative_unavailable, "Only energy and gradient available")
        endif
    end subroutine evaluate_transfer
end module merit_ahb_transfer
