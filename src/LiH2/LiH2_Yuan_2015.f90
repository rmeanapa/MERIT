! System:                        LiH2
! Functional form:               Permutation-invariant neural networks and fitted diatomic terms
! Common name:                   Yuan LiH2 doublet ground state
! Reference:                     J. Yuan et al., DOI 10.1039/C4CP05352D
! Number of derivatives:         1
! Gradient method:               numerical
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Network parameters embedded during preparation
! Notes:                         Li,H,H in angstrom. Original fit energy origin.

!> @brief Evaluate the neutral LiH2 reactive doublet surface.
module merit_lih2_yuan_2015_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Evaluate the interaction energy and Cartesian derivatives of LiH2.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_finite_difference, only: triatomic_radial_gradient
        use merit_geometry,          only: all_pair_distances, all_pair_distances_and_jacobian
        use merit_units,             only: hartree_to_electronvolt, angstrom_to_bohr
        use merit_status,            only: merit_status_t, status_invalid_input, status_derivative_unavailable, &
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
            call checked%set(status_derivative_unavailable, 'LiH2 supplies energy and first derivatives')
        elseif( .not. all(ieee_is_finite(r)) .or. minval(r) <= tiny(1.0_wp) )then
            call checked%set(status_invalid_input, 'LiH2 requires three distinct finite positions')
        endif
        if( present(status) ) status = checked
        if( checked%failed() )then
            p = ieee_value(0.0_wp, ieee_quiet_nan); g = p(1); d = p(1)
            return
        endif
        r      = r*angstrom_to_bohr
        energy = potential(r)
        p      = energy*hartree_to_electronvolt; g = 0; d = 0
        if( igrad == 1 )then
            call triatomic_radial_gradient(potential, r, radial)
            radial = radial*angstrom_to_bohr
            call all_pair_distances_and_jacobian(x, r, jacobian)
            g(1,:,:) = transpose(reshape(matmul(radial, jacobian), [3, 3]))*hartree_to_electronvolt
        endif
        if( .not. all(ieee_is_finite(p)) .or. .not. all(ieee_is_finite(g)) )then
            if( present(status) ) call status%set(status_numerical_error, 'Nonfinite result outside fit domain')
            p = ieee_value(0.0_wp, ieee_quiet_nan); g = p(1); d = p(1)
        endif
    end subroutine evaluate

    !> @brief Combine the two LiH pair terms, H2 pair term and switched three-body correction.
    function potential( r ) result(v)
        use merit_lih2_yuan_fit, only: v3_qz, v3_extr, v2_hh, v2_lih
        real(wp), intent(in) :: r(3)
        real(wp)             :: v, pair(3), x(3), qz, extra
        integer              :: i
        do i=1, 2
            if( r(i) < real(1.3, wp) )then
                pair(i) = real(5.020428778134964, wp)*exp(-real(1.93642128, wp)*r(i))-real(0.12870412, wp)
            else
                pair(i) = v2_lih([exp(-0.1_wp*min(r(i), 30.0_wp))])
            endif
        enddo
        if( r(3) < real(0.6, wp) )then
            pair(3) = real(6.02347985, wp)*exp(-real(4.4126257, wp)*r(3))-real(0.196860, wp)
        else
            pair(3) = v2_hh([exp(-0.1_wp*min(r(3), 30.0_wp))])
        endif
        ! The two released expansions use different literal precisions.
        x     = exp(-0.2_wp*r)
        qz    = v3_qz([(x(1)+x(2))/2, x(1)*x(2), x(3)])
        x     = exp(-real(0.2, wp)*r)
        extra = v3_extr([(x(1)+x(2))/2, x(1)*x(2), x(3)])
        v     = sum(pair)+(qz-extra)*product(0.5_wp*(1-tanh((r-18)/0.5_wp)))
    end function potential
end module merit_lih2_yuan_2015_pes

!> @brief Expose LiH2_Yuan_2015 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_lih2_yuan_2015_pes, only: evaluate
    use merit_kinds,              only: wp
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
