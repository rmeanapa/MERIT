!> @brief Evaluate the Coulomb and oxygen Lennard-Jones terms between two rigid waters with up to five sites each.
module merit_water_dimer_pair
    use merit_kinds, only: wp
    implicit none
    private
    public :: interaction

    contains

    !> @brief Return pair interaction energy and optional Cartesian gradient.
    subroutine interaction( x, igrad, hydrogen_charge, sigma, epsilon, energy, gradient, status, hydrogen_weight, cross_weight )
        use merit_geometry, only: cross_product_3d
        use merit_units,    only: bohr_to_angstrom, hartree_to_electronvolt
        use merit_status,   only: merit_status_t, status_invalid_input, status_derivative_unavailable
        real(wp), intent(in)  :: x(6,3), hydrogen_charge, sigma, epsilon
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: energy, gradient(6,3)
        type(merit_status_t), optional, intent(out) :: status
        real(wp), intent(in), optional :: hydrogen_weight, cross_weight
        real(wp), parameter            :: coulomb = hartree_to_electronvolt*bohr_to_angstrom
        real(wp)                       :: charge(8), delta(3), r2, inverse_r, electrostatic, sixth, lj, radial
        real(wp)                       :: sites(8,3), weight, oxygen_delta(3), oxygen_r2, lj_gradient(3)
        integer, parameter             :: left(4) = [1, 2, 3, 7], right(4) = [4, 5, 6, 8]
        integer                        :: i, j, a, b, count, extra
        real(wp)                       :: u(3), v(3), shift(3), site_gradient(8,3), total(3), difference(3), du(3), dv(3)
        energy = 0; gradient = 0
        if( present(status) ) call status%clear()
        if( igrad < 0 .or. igrad > 1 )then
            if( present(status) ) call status%set(status_derivative_unavailable, 'Only first derivatives available')
            return
        endif
        ! The charge site coincides with O in the three-site models.
        weight = 0
        if( present(hydrogen_weight) ) weight = hydrogen_weight
        count = 3
        if( present(cross_weight) ) count = 4
        sites(:6,:)   = x
        site_gradient = 0
        do i=1, 4, 3
            sites(i,:) = (1-2*weight)*x(i,:)+weight*(x(i+1,:)+x(i+2,:))
            if( present(cross_weight) )then
                ! Two lone pairs have equal and opposite out-of-plane displacements.
                u              = x(i+1,:)-x(i,:)
                v              = x(i+2,:)-x(i,:)
                shift          = cross_weight*cross_product_3d(u, v)
                extra          = 7+(i-1)/3
                sites(extra,:) = sites(i,:)+shift
                sites(i,:)     = sites(i,:)-shift
            endif
        enddo
        oxygen_delta = x(1,:)-x(4,:)
        oxygen_r2    = dot_product(oxygen_delta, oxygen_delta)
        if( oxygen_r2 <= 0 )then
            if( present(status) ) call status%set(status_invalid_input, 'Coincident water oxygens')
            return
        endif
        sixth                                         = (sigma/sqrt(oxygen_r2))**6
        lj                                            = 4*epsilon*sixth*(sixth-1)
        lj_gradient                                   = 24*epsilon*sixth*(1-2*sixth)*oxygen_delta/oxygen_r2
        charge                                        = hydrogen_charge*[-2, 1, 1, -2, 1, 1, 0, 0]
        if( present(cross_weight) ) charge([1,4,7,8]) = -hydrogen_charge
        do a=1, count
            i = left(a)
            do b=1, count
                j     = right(b)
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
                    site_gradient(i,:) = site_gradient(i,:)+radial*delta/r2
                    site_gradient(j,:) = site_gradient(j,:)-radial*delta/r2
                endif
            enddo
        enddo
        if( igrad == 1 )then
            ! Distribute the charge-site gradient before adding the oxygen-only LJ term.
            do i=1, 4, 3
                total = site_gradient(i,:)
                du    = 0; dv = 0
                if( present(cross_weight) )then
                    extra      = 7+(i-1)/3
                    total      = total+site_gradient(extra,:)
                    difference = cross_weight*(site_gradient(extra,:)-site_gradient(i,:))
                    du         = cross_product_3d(x(i+2,:)-x(i,:), difference)
                    dv         = cross_product_3d(difference, x(i+1,:)-x(i,:))
                endif
                gradient(i+1,:) = site_gradient(i+1,:)+weight*total+du
                gradient(i+2,:) = site_gradient(i+2,:)+weight*total+dv
                gradient(i,:)   = (1-2*weight)*total-du-dv
            enddo
            gradient(1,:) = gradient(1,:)+lj_gradient
            gradient(4,:) = gradient(4,:)-lj_gradient
        endif
    end subroutine interaction
end module merit_water_dimer_pair
