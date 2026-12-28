! System:                        BeFH
! Functional form:               Extended London-Eyring-Polanyi-Sato
! Common name:                   Schor-Chapman-Green-Zare LEPS comparison surface
! Reference:                     H. Schor et al., J. Chem. Phys. 69, 3790 (1978), Table IV, doi:10.1063/1.437044
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     None
! Notes:                         Collinear Be + FH to BeF + H. Energy relative to separated Be and equilibrium HF.

!> @brief Evaluate the collinear Be + FH exchange benchmark with the Table IV Sato parameters.
module merit_befh_leps_scgz_1978_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return energy and Cartesian gradient in eV and eV per angstrom for Be,F,H.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_geometry, only: all_pair_distances, all_pair_distance_jacobian, transform_internal_gradient_to_cartesian
        use merit_status,   only: merit_status_t, status_invalid_input, status_derivative_unavailable
        use merit_units,    only: angstrom_to_bohr, electronvolt_to_kilocalorie_per_mole
        real(wp), intent(in)  :: x(3,3)
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        type(merit_status_t), optional, intent(out) :: status
        ! Pair order BeF, BeH, FH. Depths in kcal/mol, lengths in bohr and inverse lengths in reciprocal bohr.
        real(wp), parameter :: depth(3) = [138.8_wp, 56.6_wp, 138.3_wp]
        real(wp), parameter :: re(3)    = [2.573_wp, 2.538_wp, 1.733_wp]
        real(wp), parameter :: beta(3)  = [0.919_wp, 0.922_wp, 1.190_wp]
        real(wp), parameter :: sato(3)  = [-0.06_wp, -0.05_wp, -0.05_wp]
        real(wp), parameter :: a(3)     = 3+sato, b(3) = 1+3*sato, scale(3) = depth/(4*(1+sato))
        real(wp)            :: r(3), jac(3,9), z(3), q(3), j(3), split, dq(3), dj(3), radial(1,3)
        p = 0; g = 0; d = 0
        if( present(status) ) call status%clear()
        call all_pair_distances(x, r)
        if( any(r <= 0) )then
            if( present(status) ) call status%set(status_invalid_input, "Coincident atoms")
            return
        endif
        z     = exp(-beta*(r*angstrom_to_bohr-re))
        q     = scale*z*(a*z-2*b)
        j     = scale*z*(b*z-2*a)
        split = sqrt(sum((j-cshift(j, 1))**2)/2)
        p     = (sum(q)-split+depth(3))/electronvolt_to_kilocalorie_per_mole
        if( igrad == 1 )then
            if( split <= tiny(1.0_wp) )then
                if( present(status) ) call status%set(status_invalid_input, "Degenerate exchange gradient")
                return
            endif
            dq          = -2*beta*scale*z*(a*z-b)
            dj          = -2*beta*scale*z*(b*z-a)
            radial(1,:) = (dq-dj*(3*j-sum(j))/(2*split))*angstrom_to_bohr/electronvolt_to_kilocalorie_per_mole
            call all_pair_distance_jacobian(x, r, jac)
            call transform_internal_gradient_to_cartesian(radial, jac, g)
        elseif( igrad /= 0 )then
            if( present(status) ) call status%set(status_derivative_unavailable, "Only first derivatives available")
        endif
    end subroutine evaluate
end module merit_befh_leps_scgz_1978_pes

!> @brief Expose collinear Be + FH exchange through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                   only: wp
    use merit_befh_leps_scgz_1978_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
