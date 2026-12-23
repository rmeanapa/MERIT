!> @brief Evaluate the two parameter conventions of the ABC exchange benchmark.
module merit_abc_exchange
    use merit_kinds, only: wp
    implicit none
    private
    public :: exchange_energy

    contains

    !> @brief Return the energy in eV and its Cartesian gradient in eV per angstrom.
    subroutine exchange_energy( x, igrad, scale, p, g, d, status )
        use merit_geometry, only: all_pair_distances, all_pair_distance_jacobian, transform_internal_gradient_to_cartesian
        use merit_status,   only: merit_status_t, status_invalid_input, status_derivative_unavailable
        real(wp), intent(in)  :: x(3,3), scale(3)
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        type(merit_status_t), optional, intent(out) :: status
        real(wp)            :: r(3), jac(3,9), radial(1,3)
        real(wp), parameter :: alpha = 1.942_wp
        real(wp)            :: z(3), exchange(3), splitting, dq(3), dj(3)
        p = 0; g = 0; d = 0
        if( present(status) ) call status%clear()
        call all_pair_distances(x, r)
        if( any(r <= 0.0_wp) )then
            if( present(status) ) call status%set(status_invalid_input, "Coincident sites")
            return
        endif
        z         = exp(-alpha*(r-0.742_wp))
        exchange  = scale*z*(z-6)/4
        splitting = sqrt(0.5_wp*sum((exchange-cshift(exchange, 1))**2))
        p         = sum(scale*z*(3*z-2)/4)-splitting
        if( igrad == 1 )then
            if( splitting <= tiny(1.0_wp) )then
                if( present(status) ) call status%set(status_invalid_input, "Degenerate exchange gradient")
                return
            endif
            dq          = -alpha*scale*z*(3*z-1)/2
            dj          = -alpha*scale*z*(z-3)/2
            radial(1,:) = dq-dj*(3*exchange-sum(exchange))/(2*splitting)
            call all_pair_distance_jacobian(x, r, jac)
            call transform_internal_gradient_to_cartesian(radial, jac, g)
        elseif( igrad /= 0 )then
            if( present(status) ) call status%set(status_derivative_unavailable, "Only energy and gradient available")
        endif
    end subroutine exchange_energy
end module merit_abc_exchange
