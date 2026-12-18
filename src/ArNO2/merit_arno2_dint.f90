!> @brief Add the three damped exp-6 argon interactions to the ordered DiNT NO2 target.
module merit_arno2_dint
    use merit_kinds, only: wp
    implicit none
    private
    public :: collision

    contains

    !> @brief Combine numerical NO2 and analytic Ar gradients in Ar,N,O,O order.
    subroutine collision( x, igrad, p, g, d, status, interaction, quintic )
        use merit_no2_dint_fit, only: evaluate_no2
        use merit_geometry,     only: ordered_pair_distances, ordered_pair_distance_jacobian, &
            & transform_internal_gradient_to_cartesian
        use merit_units,  only: bohr_to_angstrom, hartree_to_electronvolt, hartree_per_bohr_to_ev_per_angstrom
        use merit_status, only: merit_status_t, status_invalid_input
        integer, intent(in)            :: igrad
        real(wp), intent(in)           :: x(4,3), interaction(8)
        real(wp), optional, intent(in) :: quintic(216)
        real(wp), intent(out)          :: p(1), g(1,4,3), d(1,1,4,3)
        type(merit_status_t), optional, intent(out) :: status
        integer, parameter  :: first(3)   = [1, 1, 1], last(3) = [2, 3, 4], target(3) = [3, 4, 2]
        real(wp), parameter :: fit_length = 0.529177249_wp, fit_wavenumbers = 219474.63067_wp
        real(wp)            :: xyz(4,3), r(3), jac(3,12), radial(3), flat(12), gt(1,3,3), dt(1,1,3,3)
        real(wp)            :: distance, repulsion, attraction, denominator, bath
        integer             :: i, k
        type(merit_status_t) :: target_status
        p = 0; g = 0; d = 0
        call evaluate_no2(x(target,:), igrad, p, gt, dt, target_status, quintic)
        if( present(status) ) status = target_status
        if( target_status%failed() ) return
        xyz = x/bohr_to_angstrom
        call ordered_pair_distances(xyz, first, last, r)
        if( any(r <= 0) )then
            p = 0
            if( present(status) ) call status%set(status_invalid_input, 'Distinct ArNO2 positions required')
            return
        endif
        bath = 0
        do i=1, 3
            ! N and O each supply log10(amplitude), decay length, dispersion scale and damping radius.
            k           = merge(1, 5, i == 1)
            distance    = r(i)*fit_length
            repulsion   = 10._wp**interaction(k)*exp(-distance/interaction(k+1))
            denominator = distance**6+interaction(k+3)**6
            attraction  = interaction(k+2)**6/denominator
            bath        = bath+(repulsion-attraction)/fit_wavenumbers
            radial(i)   = (-repulsion/interaction(k+1)+6*attraction*distance**5/denominator)*fit_length/fit_wavenumbers
        enddo
        p(1) = p(1)+bath*hartree_to_electronvolt
        if( igrad == 0 ) return
        call ordered_pair_distance_jacobian(xyz, first, last, r, jac)
        call transform_internal_gradient_to_cartesian(radial, jac, flat)
        g(1,:,:)      = transpose(reshape(flat, [3, 4]))*hartree_per_bohr_to_ev_per_angstrom
        g(1,target,:) = g(1,target,:)+gt(1,:,:)
    end subroutine collision
end module merit_arno2_dint
