!> @brief Symmetric adiabatic and relativistic expansions for ExoMol MiZATeP.
module chempeslib_mizatep_corrections
    use chempeslib_kinds, only: wp, real32
    implicit none
    private
    public :: mizatep_correction

    contains

    !> @brief Return the correction in hartrees for three distances in bohr and equal nuclear masses in u.
    pure function mizatep_correction( r, mass, adiabatic, relativistic ) result( energy )
        real(wp), intent(in) :: r(3), mass, adiabatic(98), relativistic(31)
        real(wp)             :: energy, delta(3), morse(3), ac, rc
        delta = r-1.65_wp
        morse = (1.0_wp-exp(-(1.3_wp/1.65_wp)*delta))/1.3_wp
        ac    = expansion(sum(morse)/sqrt(3.0_wp), delta, adiabatic, 12)
        ! The release uses a default-real literal for the relativistic reference length.
        delta = r-real(1.65_real32, wp)
        rc    = expansion(sum(delta)/sqrt(3.0_wp), delta([3,1,2]), relativistic, 7)
        if( abs(rc) > 10.0_wp ) rc = 0.0_wp
        energy = (rc-max(-200.0_wp, min(ac, 0.0_wp))/mass*real(1836.15_real32, wp)/real(1822.89_real32, wp)) / &
            & real(219474.624_real32, wp)
    end function mizatep_correction

    !> @brief Contract the symmetry-adapted powers in the coefficient order of the release.
    pure function expansion( stretch, delta, coefficients, degree ) result( value )
        real(wp), intent(in) :: stretch, delta(3), coefficients(:)
        integer, intent(in)  :: degree
        real(wp)             :: value, x, y, radius, angle
        integer              :: order, n, k, index
        x      = (2.0_wp*delta(3)-delta(1)-delta(2))/sqrt(6.0_wp)
        y      = (delta(2)-delta(1))/sqrt(2.0_wp)
        radius = hypot(x, y)
        angle  = atan2(abs(y), x)
        if( radius < 1.e-10_wp ) angle = acos(0.0_wp)
        index = 1
        value = coefficients(index)
        do order=1, degree
            do n=order, 0, -1
                do k=0, order-n, 3
                    if( mod(order-n-k, 2) /= 0 ) cycle
                    index = index+1
                    if( index > size(coefficients) ) return
                    value = value+coefficients(index)*stretch**n*radius**(order-n)*cos(k*angle)
                enddo
            enddo
        enddo
    end function expansion
end module chempeslib_mizatep_corrections
