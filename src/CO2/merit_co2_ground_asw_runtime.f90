! System:                        CO2
! Functional form:               ground-state RKHS Cartesian adapter
! Common name:                   CO2 ground-state CCSD(T)-F12 runtime
! Reference:                     MMunibas/co2.asw release a83f1e45e013185c28c027b023653f0d94114784
! Number of derivatives:         1
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     shared implementation
! Data file:                     none; parameter module owns the released fit
! Notes:                         Atom order is O,C,O.

!> @brief Adapt the ground-state CO2 RKHS to MERIT's Cartesian interface.
module merit_co2_ground_asw_runtime
    use merit_kinds,            only: wp
    use merit_co2_rkhs_runtime, only: jacobi_coordinates, radial_correction, radial_correction_derivative
    implicit none
    private
    public :: evaluate_co2_ground_asw
    real(wp), parameter :: carbon_mass = 12.0_wp, oxygen_mass = 15.99491462_wp

    contains

    !> @brief Evaluate the released singlet ground-state CO2 RKHS and Cartesian gradient.
    subroutine evaluate_co2_ground_asw( x, igrad, p, g, d, status )
        use merit_co2_ground_asw_parameters, only: asymptotic_grid, asymptotic_coefficients
        use merit_internal_coordinates,      only: prepare_legacy_triatomic_coordinates, &
            & finalize_legacy_triatomic_surface
        use merit_status, only: merit_status_t, status_derivative_unavailable
        type(merit_status_t), intent(out), optional :: status
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(3,3)
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        real(wp), parameter   :: ground_offset = 0.08072566764673417_wp
        real(wp)              :: distances(3), jacobian(3,9), local_distances(3), local_jacobian(3,9)
        real(wp)              :: transform(3,3), point(3), radial_distance, theta, energy
        real(wp)              :: jacobi_derivative(3)
        real(wp)              :: local_derivative(3), distance_derivative(3)
        integer               :: index
        p = 0.0_wp; g = 0.0_wp; d = 0.0_wp
        if( present(status) ) call status%clear()
        if( igrad < 0 .or. igrad > 1 )then
            if( present(status) ) call status%set(status_derivative_unavailable, &
                'Ground-state CO2 RKHS provides energy and first derivatives')
            return
        endif
        call prepare_legacy_triatomic_coordinates(x, distances, jacobian)
        local_distances     = distances([1,3,2])
        local_jacobian(1,:) = jacobian(1,:)
        local_jacobian(2,:) = jacobian(3,:)
        local_jacobian(3,:) = jacobian(2,:)
        call jacobi_coordinates(local_distances, [carbon_mass, oxygen_mass, oxygen_mass], &
            & radial_distance, theta, transform)
        point = [(1.0_wp-cos(theta))/2.0_wp, radial_distance, local_distances(1)]
        call kernel_value(point, energy, jacobi_derivative)
        local_derivative = [jacobi_derivative(2), jacobi_derivative(3), jacobi_derivative(1)*sin(theta)/2.0_wp]
        do index=1, size(asymptotic_grid)
            energy = energy+asymptotic_coefficients(index)* radial_correction(local_distances(1), &
                & asymptotic_grid(index))
            local_derivative(2) = local_derivative(2)+asymptotic_coefficients(index)* &
                & radial_correction_derivative(local_distances(1), asymptotic_grid(index))
        enddo
        energy = energy+ground_offset
        do index=1, 3
            distance_derivative(index) = dot_product(local_derivative, transform(:,index))
        enddo
        call finalize_legacy_triatomic_surface(igrad, energy, distance_derivative, local_jacobian, p, g, d)
    end subroutine evaluate_co2_ground_asw

    !> @brief Evaluate one point with the exact released fast RKHS lookup sums.
    pure subroutine kernel_value( point, energy, derivative )
        use merit_co2_ground_asw_parameters, only: angular_grid, first_radial_grid, second_radial_grid
        use merit_co2_ground_lookup,         only: lookup_column
        use merit_rkhs,                      only: evaluate_ts2_rp2_fast_3d, rkhs_lookup_index_3d
        real(wp), intent(in)  :: point(3)
        real(wp), intent(out) :: energy, derivative(3)
        real(wp)              :: sums(96)
        call lookup_column(rkhs_lookup_index_3d(point, angular_grid, first_radial_grid, second_radial_grid), sums)
        call evaluate_ts2_rp2_fast_3d(point, sums, 6, 6, energy, derivative)
    end subroutine kernel_value
end module merit_co2_ground_asw_runtime
