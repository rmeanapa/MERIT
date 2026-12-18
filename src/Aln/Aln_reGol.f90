! System:                        Aln
! Functional form:               Reparameterized Gollisch
! Common name:                   Aln_reGol
! Reference:                     A. W. Jasper et al., DiNT pot/reGold.f (9b788fa2)
! Number of bodies:              variable
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     None
! Notes:                         Aluminum cluster energy and Cartesian derivatives.
! Number of derivatives:         1
! Gradient method:               analytic

!> @brief Own the complete implementation of this aluminum PES.
module merit_aln_regol_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Evaluate the reparameterized Gollisch potential through Python.
    subroutine evaluate( coordinates_angstrom, atom_count, derivative_order, &
            energy_ev, gradient_ev_per_angstrom, coupling_per_angstrom, status )
        use merit_status, only: merit_status_t, status_derivative_unavailable
        use merit_units,  only: coordinates_to_bohr, &
            energy_to_electronvolt, hartree_per_bohr_to_ev_per_angstrom
        use merit_kinds, only: wp
        implicit none
        type(merit_status_t), intent(out), optional :: status
        integer, parameter    :: state_count = 1
        real(wp), intent(in)  :: coordinates_angstrom(10000,3)
        integer, intent(in)   :: atom_count, derivative_order
        real(wp), intent(out) :: energy_ev(state_count)
        real(wp), intent(out) :: gradient_ev_per_angstrom( &
            state_count,atom_count,3 )
        real(wp), intent(out) :: coupling_per_angstrom( &
            state_count,state_count,atom_count,3 )
        real(wp) :: coordinates_bohr(atom_count,3), energy_hartree
        real(wp) :: grad(atom_count,3)
        energy_ev                = 0.0e0_wp
        gradient_ev_per_angstrom = 0.0e0_wp
        coupling_per_angstrom    = 0.0e0_wp
        call coordinates_to_bohr( &
            coordinates_angstrom(1:atom_count,:), coordinates_bohr)
        call evaluate_reparameterized_gollisch( &
            coordinates_bohr, atom_count, energy_hartree, grad, derivative_order == 1)
        if( derivative_order == 0 .or. derivative_order == 1 )then
            energy_ev(1) = energy_to_electronvolt(energy_hartree)
            if( derivative_order == 1 ) gradient_ev_per_angstrom(1,:,:) = grad*hartree_per_bohr_to_ev_per_angstrom
        else
            if( present(status) ) call status%set(status_derivative_unavailable, &
                'requested derivatives are unavailable')
        endif
    end subroutine evaluate

    !> @brief Evaluate the reparameterized Gollisch embedded-atom energy.
    subroutine evaluate_reparameterized_gollisch( &
            coordinates_bohr, atom_count, energy_hartree, grad, derivatives )
        use merit_geometry, only: cartesian_distance
        use merit_kinds,    only: wp
        implicit none
        real(wp), parameter   :: hartree_to_ev      = 27.2113961e0_wp
        real(wp), parameter   :: bohr_to_angstrom   = 0.529177249e0_wp
        real(wp), parameter   :: repulsive_scale    = 641.335e0_wp/hartree_to_ev
        real(wp), parameter   :: embedding_scale    = 12.2192e0_wp/hartree_to_ev
        real(wp), parameter   :: repulsive_decay    = 2.9913e0_wp*bohr_to_angstrom
        real(wp), parameter   :: density_decay      = 1.364e0_wp*bohr_to_angstrom
        real(wp), parameter   :: embedding_exponent = 0.66258e0_wp
        integer, intent(in)   :: atom_count
        real(wp), intent(in)  :: coordinates_bohr(atom_count,3)
        real(wp), intent(out) :: energy_hartree
        real(wp), intent(out) :: grad(atom_count,3)
        logical, intent(in)   :: derivatives
        real(wp)              :: slope, pair_gradient(3)
        real(wp)              :: distance_bohr
        real(wp)              :: repulsive_sum, density_sum
        integer               :: center_atom, neighbor_atom
        grad           = 0
        energy_hartree = 0.0e0_wp
        do center_atom = 1, atom_count
            repulsive_sum = 0.0e0_wp
            density_sum   = 0.0e0_wp
            do neighbor_atom = 1, atom_count
                if( center_atom /= neighbor_atom )then
                    distance_bohr = cartesian_distance( coordinates_bohr(center_atom,:), &
                        & coordinates_bohr(neighbor_atom,:) )
                    repulsive_sum = repulsive_sum +exp(-distance_bohr*repulsive_decay)
                    density_sum   = density_sum +exp(-distance_bohr*density_decay)
                endif
            enddo
            energy_hartree = energy_hartree +repulsive_scale*repulsive_sum -embedding_scale*density_sum** &
                & embedding_exponent
            if( .not. derivatives .or. density_sum <= 0 ) cycle
            do neighbor_atom=1, atom_count
                if( neighbor_atom == center_atom ) cycle
                pair_gradient = coordinates_bohr(center_atom,:)-coordinates_bohr(neighbor_atom,:)
                distance_bohr = norm2(pair_gradient)
                if( distance_bohr <= 0 ) cycle
                slope = -repulsive_decay*repulsive_scale*exp(-distance_bohr*repulsive_decay) +embedding_scale* &
                    & embedding_exponent*density_decay*density_sum**(embedding_exponent-1)* exp(-distance_bohr* &
                    & density_decay)
                pair_gradient         = slope*pair_gradient/distance_bohr
                grad(center_atom,:)   = grad(center_atom,:)+pair_gradient
                grad(neighbor_atom,:) = grad(neighbor_atom,:)-pair_gradient
            enddo
        enddo
    end subroutine evaluate_reparameterized_gollisch
end module merit_aln_regol_pes

!> @brief Expose Aln_reGol through the Python-facing PES entry point.
subroutine pes( coordinates_angstrom, atom_count, derivative_order, &
        energy_ev, gradient_ev_per_angstrom, coupling_per_angstrom )
    use merit_aln_regol_pes, only: evaluate
    use merit_kinds,         only: wp
    implicit none
    integer, parameter    :: state_count = 1
    real(wp), intent(in)  :: coordinates_angstrom(10000,3)
    integer, intent(in)   :: atom_count, derivative_order
    real(wp), intent(out) :: energy_ev(state_count)
    real(wp), intent(out) :: gradient_ev_per_angstrom(state_count,atom_count,3)
    real(wp), intent(out) :: coupling_per_angstrom(state_count,state_count,atom_count,3)
    call evaluate(coordinates_angstrom, atom_count, derivative_order, energy_ev, gradient_ev_per_angstrom, &
        & coupling_per_angstrom)
end subroutine pes
