! System:                        H2O
! Functional form:               Harmonic internal coordinates
! Common name:                   QuantumModelLib TIPS water monomer
! Reference:                     D. Lauvergnat (2022), TIPS constants from Dang and Pettitt, doi:10.1021/j100296a048
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     None
! Notes:                         Single O,H,H monomer with zero at the equilibrium geometry.

!> @brief Evaluate the QuantumModelLib TIPS water monomer.
module merit_h2o_qml_tips_2022_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the energy in eV and its Cartesian gradient in eV per angstrom.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_geometry, only: all_pair_distances, all_pair_distance_jacobian, transform_internal_gradient_to_cartesian
        use merit_status,   only: merit_status_t, status_invalid_input, status_derivative_unavailable
        use merit_units,    only: bohr_to_angstrom, hartree_to_electronvolt
        real(wp), intent(in)  :: x(3,3)
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        type(merit_status_t), optional, intent(out) :: status
        real(wp)            :: r(3), jac(3,9), radial(1,3)
        real(wp), parameter :: stretch_k = 0.4726717042854987_wp, bend_k = 0.1085242579142319_wp
        real(wp)            :: stretch(2), cosine, delta, slope
        p = 0; g = 0; d = 0
        if( present(status) ) call status%clear()
        call all_pair_distances(x, r)
        if( any(r <= 0.0_wp) )then
            if( present(status) ) call status%set(status_invalid_input, "Coincident sites")
            return
        endif
        if( igrad == 1 ) call all_pair_distance_jacobian(x, r, jac)
        r       = r/bohr_to_angstrom
        stretch = r(:2)-1.8107934895553828_wp
        cosine  = (r(1)**2+r(2)**2-r(3)**2)/(2*r(1)*r(2))
        cosine  = max(-1.0_wp, min(1.0_wp, cosine))
        delta   = acos(cosine)-1.8230843491285216_wp
        p       = hartree_to_electronvolt*(stretch_k*sum(stretch**2)+bend_k*delta**2)/2
        if( igrad == 1 )then
            if( abs(cosine) >= 1.0_wp )then
                if( present(status) ) call status%set(status_invalid_input, "Undefined linear bend gradient")
                return
            endif
            slope        = -bend_k*delta/sqrt(1-cosine**2)
            radial(1,:)  = slope*[r(1)-cosine*r(2), r(2)-cosine*r(1), -r(3)]/(r(1)*r(2))
            radial(1,:2) = radial(1,:2)+stretch_k*stretch
            radial       = radial*hartree_to_electronvolt/bohr_to_angstrom
            call transform_internal_gradient_to_cartesian(radial, jac, g)
        elseif( igrad /= 0 )then
            if( present(status) ) call status%set(status_derivative_unavailable, "Only energy and gradient available")
        endif
    end subroutine evaluate
end module merit_h2o_qml_tips_2022_pes

!> @brief Expose the QuantumModelLib TIPS water monomer through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                 only: wp
    use merit_h2o_qml_tips_2022_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
