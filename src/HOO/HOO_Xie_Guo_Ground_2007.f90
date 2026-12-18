! System:                        HOO
! Functional form:               Three-dimensional cubic spline on an MRCI grid
! Common name:                   Xie–Guo ground-state HO2
! Reference:                     D. Xie et al., DOI 10.1063/1.1944290
! Number of derivatives:         1
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded October 2007 grid and radial spline curvatures
! Notes:                         Atom order H, O, O. Zero at H + O2.

module merit_hoo_xie_guo_ground_2007_pes
    use merit_kinds,     only: wp
    use merit_constants, only: PI
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Evaluate the interaction energy and Cartesian derivatives of ground-state HO2.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_geometry, only: all_pair_distances, all_pair_distances_and_jacobian
        use merit_units,    only: hartree_to_electronvolt
        use merit_status,   only: merit_status_t, status_invalid_input, status_derivative_unavailable, &
            status_numerical_error
        use, intrinsic :: ieee_arithmetic, only: ieee_is_finite, ieee_quiet_nan, ieee_value
        integer, parameter    :: natoms = 3, nstates = 1
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(natoms,3)
        real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
        type(merit_status_t), intent(out), optional :: status
        type(merit_status_t) :: checked
        real(wp) :: r(3), energy, radial(3), jacobian(3,9)
        call all_pair_distances(x, r)
        call checked%clear()
        if( igrad < 0 .or. igrad > 1 )then
            call checked%set(status_derivative_unavailable, 'ground-state HO2 supplies energy and first derivatives')
        elseif( .not. all(ieee_is_finite(r)) .or. minval(r) <= tiny(1.0_wp) )then
            call checked%set(status_invalid_input, 'ground-state HO2 requires three distinct finite positions')
        endif
        if( present(status) ) status = checked
        if( checked%failed() )then
            p = ieee_value(0.0_wp, ieee_quiet_nan); g = p(1); d = p(1)
            return
        endif
        call ground_energy(r([3,1,2]), energy, radial)
        p = energy*hartree_to_electronvolt; g = 0; d = 0
        if( igrad == 1 )then
            call all_pair_distances_and_jacobian(x, r, jacobian)
            g(1,:,:) = transpose(reshape(matmul(radial([2,3,1]), jacobian), [3, 3]))*hartree_to_electronvolt
        endif
        if( .not. all(ieee_is_finite(p)) .or. .not. all(ieee_is_finite(g)) )then
            if( present(status) ) call status%set(status_numerical_error, 'Nonfinite result outside fit domain')
            p = ieee_value(0.0_wp, ieee_quiet_nan); g = p(1); d = p(1)
        endif
    end subroutine evaluate

    !> @brief Transfer the spline slopes to O-O, H-O1 and H-O2 in hartree per angstrom.
    subroutine ground_energy( distances, energy, radial )
        real(wp), intent(in)  :: distances(3)
        real(wp), intent(out) :: energy, radial(3)
        ! The fit defines its grid scale and reference with these historical constants.
        real(wp), parameter :: scale = 0.52917706_wp, delta = 1.e-5_wp
        real(wp), parameter :: shift = real(0.0196725923, wp)-2.85496548840_wp/27.211611_wp
        real(wp)            :: a, b, c, cosine, angle, denominator, slopes(3), displaced(3), unused
        logical             :: linear
        a = distances(1)/scale
        b = minval(distances(2:))/scale
        c = maxval(distances(2:))/scale
        if( c < real(0.85, wp) )then
            energy = 20.0_wp/27.212_wp+shift
            radial = 0
            return
        endif
        cosine = (a*a+b*b-c*c)/(2*a*b)
        linear = abs(cosine) >= 1.0_wp-2.e-14_wp
        if( linear ) cosine = sign(1.0_wp, cosine)
        angle = acos(cosine)
        call interpolate(a, b, angle, energy, slopes)
        energy = energy+shift
        if( linear )then
            denominator = a*b*cosine
            call interpolate(a, b, acos(cos(angle+delta)), unused, displaced)
            slopes(3) = cosine*displaced(3)/delta
        else
            denominator = a*b*sqrt(1-cosine**2)
        endif
        radial = ([slopes(1), slopes(2), 0.0_wp]+[b*cosine-a, a*cosine-b, c]*(slopes(3)*180.0_wp/PI/denominator))/scale
        if( distances(3) < distances(2) )then
            radial(2:3) = radial(3:2:-1)
        endif
    end subroutine ground_energy

    !> @brief Interpolate O-O first, then the clamped OOH angle and finally the shorter OH bond.
    subroutine interpolate( a, b, angle, energy, slopes )
        use merit_hoo_ground_grid, only: oh, theta, start, oo, energy_grid, curvature
        use merit_interpolation,   only: cubic_spline_coefficients, evaluate_cubic_spline
        real(wp), intent(in)  :: a, b, angle
        real(wp), intent(out) :: energy, slopes(3)
        real(wp), parameter   :: natural = 1.e30_wp
        real(wp)              :: values(19), da(19), second(19), y(31), ya(31), yt(31), y2(31), r, t, x
        integer               :: i, j, k, lo, hi
        t = angle*180.0_wp/PI
        x = min(15.0_wp, max(real(0.95, wp), b))
        do i=1, size(oh)
            do j=1, size(theta)
                k  = i+(j-1)*size(oh)
                lo = start(k)
                hi = start(k+1)-1
                r  = min(oo(hi), max(real(1.3, wp), a))
                call evaluate_cubic_spline(oo(lo:hi), energy_grid(lo:hi), curvature(lo:hi), r, values(j), da(j))
            enddo
            call cubic_spline_coefficients(theta, values, 0.0_wp, 0.0_wp, second)
            call evaluate_cubic_spline(theta, values, second, t, y(i), yt(i))
            call cubic_spline_coefficients(theta, da, 0.0_wp, 0.0_wp, second)
            call evaluate_cubic_spline(theta, da, second, t, ya(i))
        enddo
        call cubic_spline_coefficients(oh, y, natural, natural, y2)
        call evaluate_cubic_spline(oh, y, y2, x, energy, slopes(2))
        call cubic_spline_coefficients(oh, ya, natural, natural, y2)
        call evaluate_cubic_spline(oh, ya, y2, x, slopes(1))
        call cubic_spline_coefficients(oh, yt, natural, natural, y2)
        call evaluate_cubic_spline(oh, yt, y2, x, slopes(3))
        if( a >= 20.0_wp ) slopes(1) = 0
        if( b >= 15.0_wp ) slopes(2) = 0
    end subroutine interpolate
end module merit_hoo_xie_guo_ground_2007_pes

!> @brief Expose HOO_Xie_Guo_Ground_2007 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_hoo_xie_guo_ground_2007_pes, only: evaluate
    use merit_kinds,                       only: wp
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
