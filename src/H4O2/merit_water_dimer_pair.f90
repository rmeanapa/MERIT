!> @brief Evaluate the Coulomb and oxygen Lennard-Jones terms between two three- or four-site waters.
module merit_water_dimer_pair
    use merit_kinds, only: wp
    implicit none
    private
    public :: interaction

    contains

    !> @brief Return pair interaction energy and optional Cartesian gradient.
    subroutine interaction( x, igrad, hydrogen_charge, sigma, epsilon, energy, gradient, status, hydrogen_weight )
        use merit_units,  only: bohr_to_angstrom, hartree_to_electronvolt
        use merit_status, only: merit_status_t, status_invalid_input, status_derivative_unavailable
        real(wp), intent(in)  :: x(6,3), hydrogen_charge, sigma, epsilon
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: energy, gradient(6,3)
        type(merit_status_t), optional, intent(out) :: status
        real(wp), intent(in), optional :: hydrogen_weight
        real(wp), parameter            :: coulomb = hartree_to_electronvolt*bohr_to_angstrom
        real(wp)                       :: charge(6), delta(3), r2, inverse_r, electrostatic, sixth, lj, radial
        real(wp)                       :: sites(6,3), weight, oxygen_delta(3), oxygen_r2, lj_gradient(3)
        integer                        :: i, j
        energy = 0; gradient = 0
        if( present(status) ) call status%clear()
        if( igrad < 0 .or. igrad > 1 )then
            if( present(status) ) call status%set(status_derivative_unavailable, 'Only first derivatives available')
            return
        endif
        ! The charge site coincides with O in the three-site models.
        weight = 0
        if( present(hydrogen_weight) ) weight = hydrogen_weight
        sites = x
        do i=1, 4, 3
            sites(i,:) = (1-2*weight)*x(i,:)+weight*(x(i+1,:)+x(i+2,:))
        enddo
        oxygen_delta = x(1,:)-x(4,:)
        oxygen_r2    = dot_product(oxygen_delta, oxygen_delta)
        if( oxygen_r2 <= 0 )then
            if( present(status) ) call status%set(status_invalid_input, 'Coincident water oxygens')
            return
        endif
        sixth       = (sigma/sqrt(oxygen_r2))**6
        lj          = 4*epsilon*sixth*(sixth-1)
        lj_gradient = 24*epsilon*sixth*(1-2*sixth)*oxygen_delta/oxygen_r2
        charge      = hydrogen_charge*[-2, 1, 1, -2, 1, 1]
        do i = 1, 3
            do j = 4, 6
                delta = sites(i,:)-sites(j,:)
                r2    = dot_product(delta, delta)
                if( r2 <= 0 )then
                    energy = 0; gradient = 0
                    if( present(status) ) call status%set(status_invalid_input, 'Coincident intermolecular sites')
                    return
                endif
                inverse_r     = 1/sqrt(r2)
                electrostatic = coulomb*charge(i)*charge(j)*inverse_r
                radial        = -electrostatic
                energy        = energy+electrostatic
                if( i == 1 .and. j == 4 ) energy = energy+lj
                if( igrad == 1 )then
                    gradient(i,:) = gradient(i,:)+radial*delta/r2
                    gradient(j,:) = gradient(j,:)-radial*delta/r2
                endif
            enddo
        enddo
        if( igrad == 1 )then
            ! Distribute the charge-site gradient before adding the oxygen-only LJ term.
            do i=1, 4, 3
                gradient(i+1,:) = gradient(i+1,:)+weight*gradient(i,:)
                gradient(i+2,:) = gradient(i+2,:)+weight*gradient(i,:)
                gradient(i,:)   = (1-2*weight)*gradient(i,:)
            enddo
            gradient(1,:) = gradient(1,:)+lj_gradient
            gradient(4,:) = gradient(4,:)-lj_gradient
        endif
    end subroutine interaction
end module merit_water_dimer_pair
