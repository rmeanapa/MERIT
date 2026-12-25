! System:                        ClH2p
! Functional form:               Symmetric internal-coordinate polynomial
! Common name:                   B3LYP/cc-pVTZ chloronium potential, version 2
! Reference:                     D. Lauvergnat et al., QuantumModelLib ClH2p option 4 (B3LYP v2, revision 64d14d72)
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     None
! Notes:                         Cl,H,H near the bent minimum. Absolute electronic energy including the QML offset.

!> @brief Evaluate the B3LYP/cc-pVTZ chloronium potential, version 2.
module merit_clh2p_b3lyp_v2_2023_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the energy in eV and its Cartesian gradient in eV per angstrom.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_geometry,    only: all_pair_distances, all_pair_distance_jacobian, transform_internal_gradient_to_cartesian
        use merit_status,      only: merit_status_t, status_invalid_input, status_derivative_unavailable
        use merit_polynomials, only: evaluate_shifted_polynomial
        use merit_units,       only: bohr_to_angstrom, hartree_to_electronvolt
        real(wp), intent(in)  :: x(3,3)
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        type(merit_status_t), optional, intent(out) :: status
        real(wp)            :: r(3), jac(3,9), radial(1,3)
        real(wp), parameter :: reference(3) = [1.6525859462018548_wp, 2.4849898658550198_wp, 0.0_wp]
        real(wp), parameter :: offset       = -461.06327752734671_wp
        ! Bend, mean stretch and half difference. Only even powers of the difference occur.
        integer, parameter :: powers(3,80) = reshape([ &
            & 0, 1, 0, 0, 2, 0, 0, 0, 2, 2, 0, 0, &
            & 0, 3, 0, 3, 0, 0, 0, 4, 0, 0, 0, 4, &
            & 4, 0, 0, 0, 5, 0, 5, 0, 0, 0, 6, 0, &
            & 0, 0, 6, 6, 0, 0, 0, 7, 0, 7, 0, 0, &
            & 0, 8, 0, 0, 0, 8, 8, 0, 0, 0, 9, 0, &
            & 9, 0, 0, 1, 1, 0, 1, 0, 2, 0, 1, 2, &
            & 1, 2, 0, 2, 1, 0, 1, 3, 0, 2, 0, 2, &
            & 0, 2, 2, 2, 2, 0, 3, 1, 0, 0, 3, 2, &
            & 0, 1, 4, 1, 0, 4, 2, 3, 0, 3, 0, 2, &
            & 1, 4, 0, 3, 2, 0, 4, 1, 0, 2, 4, 0, &
            & 2, 0, 4, 0, 4, 2, 1, 5, 0, 3, 3, 0, &
            & 4, 0, 2, 0, 2, 4, 4, 2, 0, 5, 1, 0, &
            & 1, 0, 6, 0, 5, 2, 1, 6, 0, 3, 4, 0, &
            & 0, 3, 4, 2, 5, 0, 0, 1, 6, 4, 3, 0, &
            & 5, 0, 2, 3, 0, 4, 5, 2, 0, 6, 1, 0, &
            & 4, 0, 4, 1, 7, 0, 0, 4, 4, 0, 2, 6, &
            & 4, 4, 0, 2, 0, 6, 2, 6, 0, 3, 5, 0, &
            & 5, 3, 0, 6, 0, 2, 0, 6, 2, 6, 2, 0, &
            & 7, 1, 0, 1, 1, 2, 1, 2, 2, 2, 1, 2, &
            & 1, 3, 2, 1, 1, 4, 2, 2, 2, 3, 1, 2], [3, 80])
        real(wp), parameter :: coefficients(80) = [ &
            & 7.2699593543876080e-005_wp, 0.27212665640043687_wp, 0.26731746578436111_wp, &
            & 8.2917186375300239e-002_wp, -0.26549423568967995_wp, -1.0466339178533610e-002_wp, &
            & 0.16929963915560639_wp, 0.17083210237486293_wp, -6.0479069140033691e-003_wp, &
            & -8.8055197192666093e-002_wp, 2.4028455418111864e-003_wp, 4.5953615302187736e-002_wp, &
            & 4.4544802139294626e-002_wp, -9.0473049314961345e-003_wp, -2.7698067348538712e-002_wp, &
            & 4.2986628236559189e-004_wp, 1.3477622627159392e-002_wp, 1.0505348756936513e-002_wp, &
            & 7.9032838133599875e-003_wp, -3.0598734989742203e-003_wp, -4.6573585316604920e-003_wp, &
            & 8.8735359045913169e-003_wp, 6.9561887439118491e-003_wp, -0.79631377517526813_wp, &
            & -1.2945225387107958e-002_wp, -4.7430171819288290e-002_wp, 4.0919499031854788e-003_wp, &
            & -2.8758452736792579e-002_wp, 1.0136685284942089_wp, 4.9797974103637814e-003_wp, &
            & 1.2354906681991776e-002_wp, -0.90461869825410612_wp, -0.45794025110456499_wp, &
            & -6.3460473262272922e-003_wp, 3.7361895484377206e-003_wp, 3.3830793357486348e-003_wp, &
            & 6.2084922583803472e-004_wp, -3.9066550097185751e-003_wp, 9.7255537331652781e-003_wp, &
            & 1.7750091229363503e-003_wp, 2.4187161708874101e-003_wp, 0.74380244794038886_wp, &
            & -2.1195422336652316e-003_wp, -2.0633282478439304e-003_wp, 7.8348601635216397e-003_wp, &
            & 0.77615328299679176_wp, -1.7871941785972025e-003_wp, 4.3879669793340671e-003_wp, &
            & 3.5589037945903362e-003_wp, -0.43978287375368907_wp, 4.6556498442393637e-003_wp, &
            & 5.6504354925343662e-003_wp, -0.72020365601535419_wp, 3.2178052241697711e-003_wp, &
            & -0.12738717032914046_wp, 4.4545982263598276e-004_wp, -8.9480886561346001e-005_wp, &
            & 1.3456872602037477e-002_wp, -2.1141062578646972e-003_wp, -1.3944823077929122e-002_wp, &
            & -7.7293241146702933e-004_wp, -3.8875038253846877e-003_wp, -4.6425876244303978e-002_wp, &
            & -0.18910054197618381_wp, -1.4098470107978952e-002_wp, 2.7220202842270183e-002_wp, &
            & -5.0836572073338932e-003_wp, 2.9825868092750530e-003_wp, 3.0163184094216162e-004_wp, &
            & -7.6365049617057061e-004_wp, 2.8866430275847271e-002_wp, 2.3259455009975206e-003_wp, &
            & 9.9595005324224096e-003_wp, -1.2714127044241415e-002_wp, 1.1144243940340042e-002_wp, &
            & 2.4931949749282551e-002_wp, -6.0477449853346792e-003_wp, 7.9117428231716587e-003_wp, &
            & -9.0765220200820992e-003_wp, -1.9549381966103882e-002_wp]
        real(wp) :: cosine, q(3), partial(3), slope
        integer  :: i, reduced(3,80)
        p = 0; g = 0; d = 0
        if( present(status) ) call status%clear()
        call all_pair_distances(x, r)
        if( any(r <= 0.0_wp) )then
            if( present(status) ) call status%set(status_invalid_input, "Coincident sites")
            return
        endif
        if( igrad == 1 ) call all_pair_distance_jacobian(x, r, jac)
        r      = r/bohr_to_angstrom
        cosine = (r(1)**2+r(2)**2-r(3)**2)/(2*r(1)*r(2))
        cosine = max(-1.0_wp, min(1.0_wp, cosine))
        q      = [acos(cosine), (r(1)+r(2))/2, (r(1)-r(2))/2]
        p      = (offset+evaluate_shifted_polynomial(q, reference, powers, coefficients))*hartree_to_electronvolt
        if( igrad == 1 )then
            if( abs(cosine) >= 1.0_wp )then
                if( present(status) ) call status%set(status_invalid_input, "Undefined linear bend gradient")
                return
            endif
            ! Lower each power before evaluation to avoid division by a vanishing displacement.
            do i=1, 3
                reduced      = powers
                reduced(i,:) = max(0, powers(i,:)-1)
                partial(i)   = evaluate_shifted_polynomial(q, reference, reduced, coefficients*powers(i,:))
            enddo
            slope        = -partial(1)/sqrt(1-cosine**2)
            radial(1,:)  = slope*[r(1)-cosine*r(2), r(2)-cosine*r(1), -r(3)]/(r(1)*r(2))
            radial(1,:2) = radial(1,:2)+[partial(2)+partial(3), partial(2)-partial(3)]/2
            radial       = radial*hartree_to_electronvolt/bohr_to_angstrom
            call transform_internal_gradient_to_cartesian(radial, jac, g)
        elseif( igrad /= 0 )then
            if( present(status) ) call status%set(status_derivative_unavailable, "Only energy and gradient available")
        endif
    end subroutine evaluate
end module merit_clh2p_b3lyp_v2_2023_pes

!> @brief Expose the B3LYP/cc-pVTZ chloronium potential, version 2 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                   only: wp
    use merit_clh2p_b3lyp_v2_2023_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
