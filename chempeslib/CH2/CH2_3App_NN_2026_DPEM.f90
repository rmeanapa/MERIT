! System:                        CH2
! Functional form:               Two-state constrained diabatic neural network (3-45-45-3)
! Common name:                   Zhang et al. triplet methylene
! Reference:                     J. Chem. Phys. 164, 064304 (2026), doi:10.1063/5.0314304
! Number of derivatives:         1
! Gradient method:               numerical
! Number of bodies:              3
! Number of electronic surfaces: 2
! Interface:                     DPEM
! Data file:                     none at runtime, released parameters embedded
! Notes:                         C,H1,H2. Exchanging H labels reverses both off-diagonal elements.

!> @brief Evaluate the coupled first and second triplet A-double-prime states of neutral CH2.
module chempeslib_ch2_3app_nn_2026_dpem_pes
    use chempeslib_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the diabatic matrix and an optional numerical Cartesian gradient.
    subroutine evaluate( x, igrad, u, ug, status )
        use chempeslib_finite_difference,  only: central_finite_difference_gradient
        use chempeslib_status,             only: chempeslib_status_t, status_derivative_unavailable
        use, intrinsic :: ieee_arithmetic, only: ieee_quiet_nan, ieee_value
        use chempeslib_geometry,           only: cross_product_3d
        integer, parameter    :: natoms = 3, nstates = 2
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(natoms,3)
        real(wp), intent(out) :: u(nstates,nstates), ug(nstates,nstates,natoms,3)
        type(chempeslib_status_t), intent(out), optional :: status
        type(chempeslib_status_t) :: evaluation_status
        real(wp), parameter :: step = 1.0e-5_wp
        real(wp)            :: flat_gradient(nstates*nstates,3*natoms), values(nstates*nstates)
        real(wp)            :: first_ch(3), hh(3), sine
        integer             :: atom, direction, state_i, state_j, value_index
        u = 0.0_wp; ug = 0.0_wp
        call evaluation_status%clear()
        if( igrad == 0 )then
            call evaluate_matrix_ev(x, values, evaluation_status)
        elseif( igrad == 1 )then
            call central_finite_difference_gradient(evaluate_matrix_ev, x, step, values, flat_gradient, evaluation_status)
            if( .not.evaluation_status%failed() )then
                first_ch = x(1,:)-x(2,:); hh = x(3,:)-x(2,:)
                sine     = norm2(cross_product_3d(first_ch/norm2(first_ch), hh/norm2(hh)))
                if( sine <= 32*epsilon(step) )then
                    call evaluation_status%set(status_derivative_unavailable, 'The coupling has a cusp at collinearity')
                endif
            endif
        else
            call evaluation_status%set(status_derivative_unavailable, &
                & 'CH2_3App_NN_2026_DPEM provides a matrix and numerical first derivative')
        endif
        if( .not. evaluation_status%failed() )then
            u = reshape(values, [nstates, nstates])
            if( igrad == 1 )then
                do state_j=1, nstates
                    do state_i=1, nstates
                        value_index = state_i+(state_j-1)*nstates
                        do atom=1, natoms
                            do direction=1, 3
                                ug(state_i,state_j,atom,direction) = flat_gradient(value_index,3*(atom-1)+direction)
                            enddo
                        enddo
                    enddo
                enddo
            endif
        endif
        if( evaluation_status%failed() )then
            u = ieee_value(0.0_wp, ieee_quiet_nan); ug = u(1,1)
        endif
        if( present(status) ) status = evaluation_status
    end subroutine evaluate

    !> @brief Apply the fitted network and signed angular constraint in the authors' electronic basis.
    subroutine evaluate_matrix_ev( coordinates, values, status )
        use chempeslib_geometry,               only: all_pair_distances, cross_product_3d
        use chempeslib_neural_network,         only: evaluate_two_hidden_tanh_outputs
        use chempeslib_ch2_triplet_parameters, only: w1, b1, w2, b2, w3, b3
        use chempeslib_units,                  only: bohr_to_angstrom, hartree_to_electronvolt
        use chempeslib_status,                 only: chempeslib_status_t, status_invalid_input
        use, intrinsic :: ieee_arithmetic,     only: ieee_is_finite
        real(wp), intent(in)  :: coordinates(:,:)
        real(wp), intent(out) :: values(:)
        type(chempeslib_status_t), intent(inout) :: status
        real(wp), parameter :: release_ev_per_hartree = 27.211438505_wp
        real(wp)            :: distances(3), inverse_r(3), features(3), output(3), axis(3), radial(3), length, angular_factor
        values = 0.0_wp
        if( .not.all(ieee_is_finite(coordinates)) )then
            call status%set(status_invalid_input, 'Expected finite CH2 coordinates')
            return
        endif
        call all_pair_distances(coordinates, distances)
        axis   = coordinates(3,:)-coordinates(2,:)
        radial = (coordinates(1,:)-coordinates(2,:))-0.5_wp*axis
        length = norm2(radial)
        if( min(minval(distances), length) <= tiny(length) )then
            call status%set(status_invalid_input, 'Coincident atoms or carbon at the H2 midpoint')
            return
        endif
        inverse_r = bohr_to_angstrom/distances
        features  = [inverse_r(1)+inverse_r(2), hypot(inverse_r(1), inverse_r(2)), inverse_r(3)]
        call evaluate_two_hidden_tanh_outputs(features, w1, b1, w2, b2, w3, b3, output)
        axis           = axis/distances(3); radial = radial/length
        angular_factor = dot_product(axis, radial)*norm2(cross_product_3d(axis, radial))
        values = [output(1), output(3)*angular_factor, output(3)*angular_factor, output(2)] *(hartree_to_electronvolt/ &
            & release_ev_per_hartree)
    end subroutine evaluate_matrix_ev
end module chempeslib_ch2_3app_nn_2026_dpem_pes

!> @brief Expose CH2_3App_NN_2026_DPEM through the Python-facing DPEM entry point.
subroutine dpem( x, igrad, u, ug )
    use chempeslib_ch2_3app_nn_2026_dpem_pes, only: evaluate
    use chempeslib_kinds,                     only: wp
    implicit none
    integer, parameter    :: natoms = 3, nstates = 2
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: u(nstates,nstates), ug(nstates,nstates,natoms,3)
    call evaluate(x, igrad, u, ug)
end subroutine dpem
