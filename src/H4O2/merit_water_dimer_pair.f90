!> @brief Evaluate the Coulomb and oxygen Lennard-Jones terms between two three-site waters.
module merit_water_dimer_pair
    use merit_kinds, only: wp
    implicit none
    private
    public :: interaction

    contains

    !> @brief Return pair interaction energy and optional Cartesian gradient.
    subroutine interaction( x, igrad, hydrogen_charge, sigma, epsilon, energy, gradient, status )
        use merit_units,  only: bohr_to_angstrom, hartree_to_electronvolt
        use merit_status, only: merit_status_t, status_invalid_input, status_derivative_unavailable
        real(wp), intent(in)  :: x(6,3), hydrogen_charge, sigma, epsilon
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: energy, gradient(6,3)
        type(merit_status_t), optional, intent(out) :: status
        real(wp), parameter :: coulomb = hartree_to_electronvolt*bohr_to_angstrom
        real(wp)            :: charge(6), delta(3), r2, inverse_r, electrostatic, sixth, lj, radial
        integer             :: i, j
        energy = 0; gradient = 0
        if( present(status) ) call status%clear()
        if( igrad < 0 .or. igrad > 1 )then
            if( present(status) ) call status%set(status_derivative_unavailable, 'Only first derivatives available')
            return
        endif
        charge = hydrogen_charge*[-2, 1, 1, -2, 1, 1]
        do i = 1, 3
            do j = 4, 6
                delta = x(i,:)-x(j,:)
                r2    = dot_product(delta, delta)
                if( r2 <= 0 )then
                    energy = 0; gradient = 0
                    if( present(status) ) call status%set(status_invalid_input, 'Coincident intermolecular sites')
                    return
                endif
                inverse_r     = 1/sqrt(r2)
                electrostatic = coulomb*charge(i)*charge(j)*inverse_r
                lj            = 0; radial = -electrostatic
                if( i == 1 .and. j == 4 )then
                    sixth  = (sigma*inverse_r)**6
                    lj     = 4*epsilon*sixth*(sixth-1)
                    radial = radial+24*epsilon*sixth*(1-2*sixth)
                endif
                energy = energy+electrostatic+lj
                if( igrad == 1 )then
                    gradient(i,:) = gradient(i,:)+radial*delta/r2
                    gradient(j,:) = gradient(j,:)-radial*delta/r2
                endif
            enddo
        enddo
    end subroutine interaction
end module merit_water_dimer_pair
