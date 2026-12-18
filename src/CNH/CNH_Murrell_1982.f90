! System:                        CNH
! Functional form:               extended-Rydberg many-body expansion
! Common name:                   Murrell CNH
! Reference:                     J. N. Murrell, S. Carter, and L. O. Halonen,
!                                J. Mol. Spectrosc. 93, 307-316 (1982)
! Number of derivatives:         1
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Notes:                         HCN to HNC isomerization with analytic Cartesian gradients
! Data file:                     none; published coefficients are embedded

!> @brief Evaluate the full-dimensional Murrell CNH potential energy surface.
module merit_cnh_murrell_1982_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: legacy_bohr_to_angstrom = 0.52917715_wp
    real(wp), parameter :: legacy_ev_per_hartree   = 27.21183_wp

    contains

    !> @brief Evaluate the Murrell surface and transform CH, CN and NH derivatives to Cartesian coordinates.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_geometry, only: ordered_pair_distances, ordered_pair_distance_jacobian, &
            & transform_internal_gradient_to_cartesian
        use merit_status, only: merit_status_t, status_derivative_unavailable, status_invalid_input
        use merit_units,  only: angstrom_to_bohr, hartree_to_electronvolt
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(3,3)
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        type(merit_status_t), intent(out), optional :: status
        integer, parameter  :: first(3)   = [1, 1, 2], last(3) = [3, 2, 3]
        real(wp), parameter :: scale      = angstrom_to_bohr*legacy_bohr_to_angstrom
        real(wp), parameter :: conversion = hartree_to_electronvolt/legacy_ev_per_hartree
        real(wp)            :: r(3), jacobian(3,9), radial(3), flat(9)
        if( present(status) ) call status%clear()
        p = 0; g = 0; d = 0
        if( igrad < 0 .or. igrad > 1 )then
            if( present(status) ) call status%set(status_derivative_unavailable, 'CNH supports energy and gradient')
            return
        endif
        call ordered_pair_distances(x, first, last, r)
        if( any(r <= 0) )then
            if( present(status) ) call status%set(status_invalid_input, 'Coincident CNH atoms')
            return
        endif
        call evaluate_internal(r*scale, p(1), radial, igrad == 1)
        p = p*conversion
        if( igrad == 1 )then
            call ordered_pair_distance_jacobian(x, first, last, r, jacobian)
            call transform_internal_gradient_to_cartesian(radial, jacobian, flat)
            g(1,:,:) = transpose(reshape(flat, [3, 3]))*scale*conversion
        endif
    end subroutine evaluate

    !> @brief Differentiate the extended Rydberg bonds and the switched symmetry polynomial in fit units.
    pure subroutine evaluate_internal( distance, energy, radial, gradient )
        real(wp), intent(in)  :: distance(3)
        real(wp), intent(out) :: energy, radial(3)
        logical, intent(in)   :: gradient
        real(wp), parameter   :: depth(3)   = [2.8521_wp, 7.9282_wp, 3.9938_wp]
        real(wp), parameter   :: a(3)       = [5.5297_wp, 5.2448_wp, 3.0704_wp]
        real(wp), parameter   :: b(3)       = [8.7166_wp, 7.3416_wp, 0.0_wp]
        real(wp), parameter   :: c(3)       = [5.3082_wp, 4.9785_wp, 0.0_wp]
        real(wp), parameter   :: rate(3)    = [3.9742_wp, 4.3688_wp, 1.5176_wp]/2
        real(wp), parameter   :: basis(3,3) = reshape([ &
            & 0.4436_wp, 0.6091_wp, 0.6575_wp, -0.8941_wp, 0.2498_wp, 0.3718_wp, &
            & 0.0622_wp, -0.7527_wp, 0.6554_wp ], [3, 3])
        integer, parameter :: powers(3,36) = reshape([ &
            & 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 2, 0, 0, 0, 2, 0, &
            & 0, 0, 2, 1, 1, 0, 1, 0, 1, 0, 1, 1, 3, 0, 0, 0, 3, 0, &
            & 0, 0, 3, 2, 1, 0, 1, 2, 0, 2, 0, 1, 1, 0, 2, 0, 2, 1, &
            & 0, 1, 2, 1, 1, 1, 4, 0, 0, 0, 4, 0, 0, 0, 4, 3, 1, 0, &
            & 2, 2, 0, 1, 3, 0, 3, 0, 1, 2, 0, 2, 1, 0, 3, 0, 3, 1, &
            & 0, 2, 2, 0, 1, 3, 2, 1, 1, 1, 2, 1, 1, 1, 2, 0, 5, 0 ], [3, 36])
        real(wp), parameter :: coeff(36) = [ &
            & 1.0_wp, 1.9076_wp, -0.5008_wp, -0.0149_wp, 0.6695_wp, -1.3535_wp, &
            & -1.0501_wp, 0.2698_wp, -1.1120_wp, 1.9310_wp, -0.0877_wp, 0.0044_wp, &
            & 0.0700_wp, 0.0898_wp, -1.0186_wp, -0.0911_wp, 0.0017_wp, 0.4567_wp, &
            & -0.8840_wp, 0.3333_wp, -0.0367_wp, 0.4821_wp, 0.2564_wp, -0.0017_wp, &
            & -0.2278_wp, -0.1287_wp, 0.1759_wp, -0.0399_wp, -0.1447_wp, -0.3147_wp, &
            & 0.1233_wp, 0.3161_wp, 0.0919_wp, -0.0954_wp, 0.1778_wp, -0.1892_wp ]
        real(wp) :: z(3), bond(3), prefactor(3), q(3), switch(3), poly, deriv(3), factor
        integer  :: i, j, k(3)
        z         = distance-[1.0823_wp, 1.1718_wp, 1.0370_wp]
        prefactor = -depth*exp(-a*z)
        bond      = prefactor*(1+a*z+b*z**2+c*z**3)
        if( gradient ) radial = prefactor*(a+2*b*z+3*c*z**2)-a*bond
        z      = distance-[1.9607_wp, 2.2794_wp, 1.8687_wp]
        q      = matmul(z, basis)
        switch = tanh(rate*z)
        factor = -3.0578_wp*product(1-switch)
        poly   = 0; deriv = 0
        do i=1, size(coeff)
            poly = poly+coeff(i)*product(q**powers(:,i))
            if( .not. gradient ) cycle
            do j=1, 3
                k = powers(:,i)
                if( k(j) == 0 ) cycle
                k(j)     = k(j)-1
                deriv(j) = deriv(j)+coeff(i)*powers(j,i)*product(q**k)
            enddo
        enddo
        energy = sum(bond)+factor*poly
        if( gradient ) radial = radial+factor*(matmul(basis, deriv)-poly*rate*(1+switch))
    end subroutine evaluate_internal
end module merit_cnh_murrell_1982_pes

!> @brief Expose CNH_Murrell_1982 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_cnh_murrell_1982_pes, only: evaluate
    use merit_kinds,                only: wp
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
