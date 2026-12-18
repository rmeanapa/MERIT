! System:                        H2S
! Functional form:               Permutation-invariant neural networks and fitted diatomic terms
! Common name:                   Yuan H2S singlet ground state
! Reference:                     J. Yuan et al., DOI 10.1038/srep14594
! Number of derivatives:         1
! Gradient method:               numerical
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Network parameters embedded during preparation
! Notes:                         S,H,H in angstrom. Original fit energy origin.

!> @brief Evaluate the neutral H2S reactive singlet surface.
module merit_h2s_yuan_2015_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Evaluate the interaction energy and Cartesian derivatives of H2S.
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
            call checked%set(status_derivative_unavailable, 'H2S supplies energy and first derivatives')
        elseif( .not. all(ieee_is_finite(r)) .or. minval(r) <= tiny(1.0_wp) )then
            call checked%set(status_invalid_input, 'H2S requires three distinct finite positions')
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

    !> @brief Join the seven inner and four outer networks in the released switching regions.
    function potential( r ) result(v)
        use merit_h2s_yuan_fit, only: sh2pes_i_1, sh2pes_i_2, sh2pes_i_4, sh2pes_i_5, sh2pes_i_6, sh2pes_i_7, &
            sh2pes_i_9, ab2pes_o_1, ab2pes_o_2, ab2pes_o_3, ab2pes_o_4, h2_nn, sh_part1, sh_part2
        real(wp), intent(in) :: r(3)
        real(wp)             :: v, pair(3), x(3), f(3), inner, outer, weight, sh
        integer              :: i
        do i=1, 2
            if( r(i) <= real(0.8, wp) )then
                pair(i) = real(6.4925112664, wp)/r(i)-real(4.663743265, wp)
            elseif( r(i) <= real(2.55, wp) )then
                pair(i) = sh_part1([exp(-0.1_wp*r(i))])+sh_part2([exp(-0.1_wp*real(2.6, wp))])
            else
                pair(i) = sh_part2([exp(-0.1_wp*min(30.0_wp, r(i)))])
            endif
        enddo
        if( r(3) <= real(0.2, wp) )then
            pair(3) = real(0.963897971, wp)/r(3)-real(1.57790622, wp)
        else
            pair(3) = h2_nn([exp(-0.1_wp*min(25.0_wp, r(3)))])
        endif
        sh = minval(r(:2))
        if( sh <= real(3.91, wp) .or. r(3) <= real(2.41, wp) )then
            weight = 1
        elseif( sh >= real(4.51, wp) .and. r(3) >= real(3.01, wp) )then
            weight = 0
        elseif( r(3) < real(3.01, wp) )then
            weight = 0.5_wp*(1-tanh((r(3)-real(2.6, wp))/real(0.03, wp)))
        else
            weight = 0.5_wp*(1-tanh((sh-real(4.1, wp))/real(0.03, wp)))
        endif
        x     = exp(-real(0.2, wp)*r)
        f     = [(x(1)+x(2))/2, x(1)*x(2), x(3)]
        inner = 0; outer = 0
        if( weight > 0 )then
            inner = (sh2pes_i_1(f)+sh2pes_i_2(f)+sh2pes_i_4(f)+sh2pes_i_5(f)+sh2pes_i_6(f)+ sh2pes_i_7(f)+ &
                & sh2pes_i_9(f))/7*product(0.5_wp*(1-tanh((r-29)/0.5_wp)))
        endif
        if( weight < 1 )then
            outer = (ab2pes_o_1(f)+ab2pes_o_2(f)+ab2pes_o_3(f)+ab2pes_o_4(f))/4*product(0.5_wp*(1-tanh((r-28)/0.5_wp)))
        endif
        v = sum(pair)+weight*inner+(1-weight)*outer
    end function potential
end module merit_h2s_yuan_2015_pes

!> @brief Expose H2S_Yuan_2015 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_h2s_yuan_2015_pes, only: evaluate
    use merit_kinds,             only: wp
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
