! System:                        H4O2
! Functional form:               Four-site Coulomb and oxygen Lennard-Jones
! Common name:                   H4O2_TIP4P_Ew_2004
! Reference:                     https://doi.org/10.1063/1.1683075
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              6
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     None
! Notes:                         Interaction energy of two rigid-model waters in O,H,H,O,H,H order.

!> @brief Evaluate the TIP4P_Ew_2004 water dimer interaction.
module merit_h4o2_tip4p_ew_2004_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return intermolecular energy in eV and gradient in eV per angstrom.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_status,           only: merit_status_t
        use merit_units,            only: electronvolt_to_kilojoule_per_mole
        use merit_water_dimer_pair, only: interaction
        real(wp), intent(in)  :: x(6,3)
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: p(1), g(1,6,3), d(1,1,6,3)
        type(merit_status_t), optional, intent(out) :: status
        real(wp), parameter :: epsilon = 0.680946_wp/electronvolt_to_kilojoule_per_mole
        d = 0
        call interaction(x, igrad, 0.52422_wp, 3.16435_wp, epsilon, p(1), g(1,:,:), status, &
            & hydrogen_weight=0.106676721_wp)
    end subroutine evaluate
end module merit_h4o2_tip4p_ew_2004_pes

!> @brief Expose the TIP4P_Ew_2004 energy and gradient through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                  only: wp
    use merit_h4o2_tip4p_ew_2004_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 6, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
