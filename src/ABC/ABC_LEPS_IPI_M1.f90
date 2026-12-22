! System:                        ABC
! Functional form:               London-Eyring-Polanyi-Sato
! Common name:                   i-PI A + BC exchange benchmark
! Reference:                     H. Jonsson, G. Mills and K. W. Jacobsen, doi:10.1142/9789812839664_0016
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     None
! Notes:                         A,B,C sites in angstrom with the i-PI parameters in AB,BC,AC order.

!> @brief Evaluate the i-PI A + BC exchange benchmark.
module merit_abc_leps_ipi_m1_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the energy in eV and its Cartesian gradient in eV per angstrom.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_geometry, only: all_pair_distances, all_pair_distance_jacobian, transform_internal_gradient_to_cartesian
        use merit_status,   only: merit_status_t, status_invalid_input, status_derivative_unavailable
        real(wp), intent(in)  :: x(3,3)
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        type(merit_status_t), optional, intent(out) :: status
        real(wp) :: r(3), jac(3,9), radial(1,3)
        ! Core pair order is AB,AC,BC. The i-PI variant assigns 0.30 to AC.
        real(wp), parameter :: scale(3) = [4.746_wp/1.05_wp, 3.445_wp/1.30_wp, 4.746_wp/1.05_wp]
        real(wp), parameter :: alpha    = 1.942_wp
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
    end subroutine evaluate
end module merit_abc_leps_ipi_m1_pes

!> @brief Expose the i-PI A + BC exchange benchmark through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,               only: wp
    use merit_abc_leps_ipi_m1_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
