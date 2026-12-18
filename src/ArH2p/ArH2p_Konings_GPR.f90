! System:                        ArH2p
! Functional form:               Gaussian process with Matérn and dot product kernels
! Common name:                   Konings ArH2+ GPR
! Reference:                     M. Konings et al., doi:10.1021/acs.jpca.3c04015
! Number of derivatives:         1
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     5852 embedded training points and weights
! Notes:                         H,H,Ar in angstrom. Zero at ArH+ + H.

!> @brief Evaluate the single reactive ArH2+ surface distributed with Smite.
module merit_arh2p_konings_gpr_pes
    use merit_kinds,     only: wp
    use merit_arh2p_fit, only: weights, training, offset
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Evaluate the interaction energy and Cartesian derivatives of ArH2+.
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
            call checked%set(status_derivative_unavailable, 'ArH2+ supplies energy and first derivatives')
        elseif( .not. all(ieee_is_finite(r)) .or. minval(r) <= tiny(1.0_wp) )then
            call checked%set(status_invalid_input, 'ArH2+ requires three distinct finite positions')
        endif
        if( present(status) ) status = checked
        if( checked%failed() )then
            p = ieee_value(0.0_wp, ieee_quiet_nan); g = p(1); d = p(1)
            return
        endif
        call predict(r, energy, radial)
        p = energy*hartree_to_electronvolt; g = 0; d = 0
        if( igrad == 1 )then
            call all_pair_distances_and_jacobian(x, r, jacobian)
            g(1,:,:) = transpose(reshape(matmul(radial, jacobian), [3, 3]))*hartree_to_electronvolt
        endif
        if( .not. all(ieee_is_finite(p)) .or. .not. all(ieee_is_finite(g)) )then
            if( present(status) ) call status%set(status_numerical_error, 'Nonfinite result outside fit domain')
            p = ieee_value(0.0_wp, ieee_quiet_nan); g = p(1); d = p(1)
        endif
    end subroutine evaluate

    !> @brief Evaluate the centered Matérn kernel and its slopes in H-H, H-Ar, H-Ar order.
    subroutine predict( r, energy, radial )
        real(wp), intent(in)  :: r(3)
        real(wp), intent(out) :: energy, radial(3)
        real(wp), parameter   :: length(3) = [16.9_wp, 15.9_wp, 15.9_wp]
        real(wp), parameter   :: fit_scale = 27.2114_wp
        real(wp)              :: x(3), delta(3), t, dot, change, decay, term, contribution, correction, updated
        integer               :: i, n
        x = exp(-r); energy = offset; radial = 0; correction = 0
        do i=1, size(weights)
            delta = x-training(:, i)
            t     = sqrt(3.0_wp*sum((delta/length)**2))
            decay = exp(-t)
            dot   = dot_product(training(:, i), x)
            ! Expand (1+t)*exp(-t)-1 directly. For positive distances t is below 0.19.
            term = -0.5_wp*t*t; change = term
            do n=3, 14
                term   = -term*t*(n-1)/(n*(n-2))
                change = change+term
            enddo
            contribution = dot+(308.0_wp**2+dot)*change
            if( all(abs(delta) <= 0.0_wp) ) contribution = contribution+5.89e-5_wp
            contribution = weights(i)*contribution-correction
            updated      = energy+contribution
            correction   = (updated-energy)-contribution
            energy       = updated
            radial       = radial+weights(i)*x*decay*(3*(308.0_wp**2+dot)*delta/length**2-(1+t)*training(:, i))
        enddo
        energy = energy/fit_scale
        radial = radial/fit_scale
    end subroutine predict
end module merit_arh2p_konings_gpr_pes

!> @brief Expose ArH2p_Konings_GPR through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_arh2p_konings_gpr_pes, only: evaluate
    use merit_kinds,                 only: wp
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
