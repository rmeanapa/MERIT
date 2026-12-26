!> @brief Evaluate the two parameter conventions of the ABC exchange benchmark.
module merit_abc_exchange
    use merit_kinds, only: wp
    implicit none
    private
    public :: exchange_energy, spring_exchange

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

    !> @brief Couple ABC exchange to the laboratory-frame B-D displacement in LEPS Model II.
    subroutine spring_exchange( x, igrad, scale, coupling, spring, p, g, d, status )
        use merit_geometry, only: all_pair_distances
        use merit_status,   only: merit_status_t, status_invalid_input
        real(wp), intent(in)  :: x(4,3), scale(3), coupling, spring
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: p(1), g(1,4,3), d(1,1,4,3)
        type(merit_status_t), optional, intent(out) :: status
        real(wp) :: abc(3,3), grad(1,3,3), nac(1,1,3,3), r(3)
        real(wp) :: displacement, slope, ab(3), ac(3)
        type(merit_status_t) :: result
        g   = 0; d = 0
        abc = x(:3,:)
        call exchange_energy(abc, igrad, scale, p, grad, nac, result)
        if( present(status) ) status = result
        if( result%code == status_invalid_input ) return
        call all_pair_distances(abc, r)
        displacement = r(1)-r(2)/2+(x(2,1)-x(4,1))/coupling
        p            = p+2*spring*displacement**2
        if( igrad == 1 )then
            slope    = 4*spring*displacement
            ab       = slope*(x(2,:)-x(1,:))/r(1)
            ac       = slope*(x(3,:)-x(1,:))/(2*r(2))
            g(1,1,:) = grad(1,1,:)-ab+ac
            g(1,2,:) = grad(1,2,:)+ab
            g(1,3,:) = grad(1,3,:)-ac
            g(1,2,1) = g(1,2,1)+slope/coupling
            g(1,4,1) = -slope/coupling
        endif
    end subroutine spring_exchange
end module merit_abc_exchange
