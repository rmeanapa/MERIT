!> @brief Evaluate the three distinct two-state H-X-X benchmark Hamiltonians released with ANT 2023.B.
module merit_hx2_models
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_hx2_adiabatic, evaluate_hx2_diabatic, hx2_matrix, hx2_energies
    integer, parameter, public :: hx2_ad = 1, hx2_exb = 2, hx2_oh = 3
    ! ANT reports its fitted matrix in kcal/mol and converts with this historical factor.
    real(wp), parameter :: legacy_kcal_per_hartree = 627.5095_wp

    contains

    !> @brief Return the symmetric ANT matrix in eV for H, X, X Cartesian coordinates in angstrom.
    subroutine hx2_matrix( coordinates, variant, matrix, status )
        use merit_geometry,                only: bond_angle, cartesian_distance
        use merit_status,                  only: merit_status_t, status_invalid_input
        use merit_units,                   only: hartree_to_electronvolt
        use merit_constants,               only: PI
        use, intrinsic :: ieee_arithmetic, only: ieee_is_finite
        real(wp), intent(in)  :: coordinates(3,3)
        integer, intent(in)   :: variant
        real(wp), intent(out) :: matrix(2,2)
        type(merit_status_t), intent(inout) :: status
        real(wp) :: r_hx, r_xx, angle, equilibrium_angle, angular_width, bending, stretch_xx
        real(wp) :: stretch_hx, excited_hx, depth_hx, offset, coupling, width
        matrix = 0.0_wp
        if( status%failed() ) return
        if( .not.all(ieee_is_finite(coordinates)) )then
            call status%set(status_invalid_input, 'HX2 coordinates must be finite')
            return
        endif
        if( variant < hx2_ad .or. variant > hx2_oh )then
            call status%set(status_invalid_input, 'Unknown HX2 benchmark variant')
            return
        endif
        r_hx = cartesian_distance(coordinates(1,:), coordinates(2,:))
        r_xx = cartesian_distance(coordinates(2,:), coordinates(3,:))
        if( min(r_hx, r_xx) <= tiny(1.0_wp) )then
            call status%set(status_invalid_input, 'HX2 requires distinct bonded atoms')
            return
        endif
        angle             = bond_angle(coordinates(1,:), coordinates(2,:), coordinates(3,:))
        equilibrium_angle = 115.0_wp/57.298_wp
        angular_width     = PI-equilibrium_angle
        bending           = 25.6871_wp/angular_width**4*((angle-PI)**2-angular_width**2)**2
        depth_hx          = merge(57.0_wp, 217.0_wp, variant == hx2_exb)
        offset            = merge(45.0_wp, 0.0_wp, variant == hx2_exb)
        width             = merge(0.6_wp, 1.5_wp, variant == hx2_exb)
        if( variant == hx2_oh )then
            stretch_hx = 2.0_wp*depth_hx*(r_hx-1.06735_wp)**2
            stretch_xx = 2.0_wp*228.3951_wp*(r_xx-1.19223625_wp)**2
        else
            stretch_hx = depth_hx*(1.0_wp-exp(-1.867_wp*(r_hx-1.06735_wp)))**2
            stretch_xx = 228.3951_wp*(1.0_wp-exp(-2.85_wp*(r_xx-1.19223625_wp)))**2
        endif
        if( variant == hx2_exb )then
            excited_hx = 10.0_wp*exp(-4.167_wp*(r_hx-1.06735_wp))
        else
            excited_hx = 170.0_wp*exp(-1.867_wp*(r_hx-2.56735_wp))+ 7000.0_wp*exp(-5.8_wp*(r_hx-1.5_wp))
        endif
        coupling    = merge(25.0_wp, 350.0_wp, variant == hx2_exb)*exp(-((r_hx-1.6812_wp)/width)**2)
        matrix(1,1) = stretch_hx+stretch_xx+bending
        matrix(2,2) = excited_hx+stretch_xx+bending+offset
        matrix(1,2) = coupling
        matrix(2,1) = coupling
        matrix      = matrix*(hartree_to_electronvolt/legacy_kcal_per_hartree)
    end subroutine hx2_matrix

    !> @brief Diagonalize one H-X-X benchmark Hamiltonian and return ordered adiabatic energies in eV.
    subroutine hx2_energies( coordinates, variant, energies, status )
        use merit_linear_algebra, only: symmetric_eigendecomposition
        use merit_status,         only: merit_status_t, status_numerical_error
        real(wp), intent(in)  :: coordinates(3,3)
        integer, intent(in)   :: variant
        real(wp), intent(out) :: energies(2)
        type(merit_status_t), intent(inout) :: status
        real(wp) :: matrix(2,2)
        integer  :: info
        energies = 0.0_wp
        call hx2_matrix(coordinates, variant, matrix, status)
        if( status%failed() ) return
        call symmetric_eigendecomposition(matrix, energies, info=info)
        if( info /= 0 ) call status%set(status_numerical_error, 'HX2 diagonalization failed')
    end subroutine hx2_energies

    !> @brief Evaluate ordered energies, numerical Cartesian gradients and optional derivative couplings.
    subroutine evaluate_hx2_adiabatic( coordinates, variant, igrad, p, g, d, status )
        use merit_finite_difference,       only: central_finite_difference_gradient
        use merit_linear_algebra,          only: symmetric_eigendecomposition
        use merit_status,                  only: merit_status_t, status_derivative_unavailable, status_numerical_error
        use, intrinsic :: ieee_arithmetic, only: ieee_quiet_nan, ieee_value
        real(wp), intent(in)  :: coordinates(3,3)
        integer, intent(in)   :: variant, igrad
        real(wp), intent(out) :: p(2), g(2,3,3), d(2,2,3,3)
        type(merit_status_t), intent(out), optional :: status
        type(merit_status_t) :: result
        real(wp) :: flat_gradient(2,9), flat_matrix(4), matrix_gradient(4,9)
        real(wp) :: matrix(2,2), vectors(2,2), energies(2), projected(2,2), gap_floor
        integer  :: atom, direction, info, state, pivot
        p = 0.0_wp; g = 0.0_wp; d = 0.0_wp
        select case( igrad )
        case( 0 )
            call hx2_energies(coordinates, variant, p, result)
        case( 1, 2 )
            call central_finite_difference_gradient(energy_callback, coordinates, 1.0e-4_wp, p, flat_gradient, result)
            if( .not.result%failed() )then
                do atom=1, 3
                    do direction=1, 3
                        g(:,atom,direction) = flat_gradient(:,3*atom-3+direction)
                    enddo
                enddo
            endif
            if( igrad == 2 .and. .not.result%failed() )then
                call central_finite_difference_gradient(matrix_callback, coordinates, 1.0e-4_wp, &
                    & flat_matrix, matrix_gradient, result)
                if( .not.result%failed() )then
                    matrix = reshape(flat_matrix, [2, 2])
                    call symmetric_eigendecomposition(matrix, energies, vectors, info)
                    gap_floor = 64.0_wp*epsilon(1.0_wp)*max(1.0_wp, maxval(abs(energies)))
                    if( info /= 0 .or. energies(2)-energies(1) <= gap_floor )then
                        call result%set(status_numerical_error, 'HX2 derivative coupling requires resolved states')
                    else
                        do state=1, 2
                            pivot                                                = maxloc(abs(vectors(:,state)), dim=1)
                            if( vectors(pivot,state) < 0.0_wp ) vectors(:,state) = -vectors(:,state)
                        enddo
                        do atom=1, 3
                            do direction=1, 3
                                projected = matmul(transpose(vectors), matmul(reshape( matrix_gradient(:,3*atom-3+ &
                                    & direction), [2, 2]), vectors))
                                d(1,2,atom,direction) = projected(1,2)/(energies(2)-energies(1))
                                d(2,1,atom,direction) = -d(1,2,atom,direction)
                            enddo
                        enddo
                    endif
                endif
            endif
        case default
            call result%set(status_derivative_unavailable, 'HX2 supports derivative flags 0, 1 and 2')
        end select
        if( result%failed() )then
            p = ieee_value(0.0_wp, ieee_quiet_nan); g = p(1); d = p(1)
        endif
        if( present(status) ) status = result

        contains

        !> @brief Supply ordered adiabatic energies to the shared Cartesian difference utility.
        subroutine energy_callback( x, values, callback_status )
            real(wp), intent(in)  :: x(:,:)
            real(wp), intent(out) :: values(:)
            type(merit_status_t), intent(inout) :: callback_status
            call hx2_energies(x, variant, values, callback_status)
        end subroutine energy_callback

        !> @brief Supply the two-state matrix to the shared Cartesian difference utility.
        subroutine matrix_callback( x, values, callback_status )
            real(wp), intent(in)  :: x(:,:)
            real(wp), intent(out) :: values(:)
            type(merit_status_t), intent(inout) :: callback_status
            real(wp) :: output(2,2)
            call hx2_matrix(x, variant, output, callback_status)
            values = reshape(output, [4])
        end subroutine matrix_callback
    end subroutine evaluate_hx2_adiabatic

    !> @brief Evaluate a benchmark's diabatic matrix and optional numerical Cartesian matrix gradient.
    subroutine evaluate_hx2_diabatic( coordinates, variant, igrad, u, ug, status )
        use merit_finite_difference,       only: central_finite_difference_gradient
        use merit_status,                  only: merit_status_t, status_derivative_unavailable
        use, intrinsic :: ieee_arithmetic, only: ieee_quiet_nan, ieee_value
        real(wp), intent(in)  :: coordinates(3,3)
        integer, intent(in)   :: variant, igrad
        real(wp), intent(out) :: u(2,2), ug(2,2,3,3)
        type(merit_status_t), intent(out), optional :: status
        type(merit_status_t) :: result
        real(wp) :: flat_matrix(4), flat_gradient(4,9)
        integer  :: atom, direction
        u = 0.0_wp; ug = 0.0_wp
        select case( igrad )
        case( 0 )
            call hx2_matrix(coordinates, variant, u, result)
        case( 1 )
            call central_finite_difference_gradient(matrix_callback, coordinates, 1.0e-4_wp, &
                & flat_matrix, flat_gradient, result)
            if( .not.result%failed() )then
                u = reshape(flat_matrix, [2, 2])
                do atom=1, 3
                    do direction=1, 3
                        ug(:,:,atom,direction) = reshape(flat_gradient(:,3*atom-3+direction), [2, 2])
                    enddo
                enddo
            endif
        case default
            call result%set(status_derivative_unavailable, 'HX2 matrix supports derivative flags 0 and 1')
        end select
        if( result%failed() )then
            u = ieee_value(0.0_wp, ieee_quiet_nan); ug = u(1,1)
        endif
        if( present(status) ) status = result

        contains

        !> @brief Supply the two-state matrix to the shared Cartesian difference utility.
        subroutine matrix_callback( x, values, callback_status )
            real(wp), intent(in)  :: x(:,:)
            real(wp), intent(out) :: values(:)
            type(merit_status_t), intent(inout) :: callback_status
            real(wp) :: output(2,2)
            call hx2_matrix(x, variant, output, callback_status)
            values = reshape(output, [4])
        end subroutine matrix_callback
    end subroutine evaluate_hx2_diabatic
end module merit_hx2_models
