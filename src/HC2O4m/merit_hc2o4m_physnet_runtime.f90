! System:                        HC2O4m
! Functional form:               PhysNet with electrostatics and D3(BJ) dispersion
! Common name:                   hydrogen oxalate CCSD(T) transfer-learning PhysNet
! Reference:                     MMunibas/oxalate 2f954881fee7d07226e509f22fee8d6bcfdf9bac
! Number of derivatives:         1 numerical Cartesian
! Number of bodies:              7
! Number of electronic surfaces: 1
! Interface:                     shared implementation
! Data file:                     none; fitted parameters embedded in Fortran
! Notes:                         Native order C,C,O,O,O,O,H; energy and distance in eV and Å.

!> @brief Evaluate the released hydrogen-oxalate PhysNet model without runtime files.
module merit_hc2o4m_physnet_runtime
    use merit_kinds,               only: wp
    use merit_physnet,             only: physnet_forward_block
    use merit_dispersion,          only: evaluate_physnet_d3
    use merit_hc2o4m_physnet_base, only: embeddings, energy_scale, energy_shift, charge_scale, &
        & charge_shift, radial_centers, radial_widths
    use merit_hc2o4m_physnet_dispersion, only: c6ab, rcov, r2r4
    use merit_hc2o4m_physnet_block_0,    only: block_0 => block
    use merit_hc2o4m_physnet_block_1,    only: block_1 => block
    use merit_hc2o4m_physnet_block_2,    only: block_2 => block
    use merit_hc2o4m_physnet_block_3,    only: block_3 => block
    use merit_hc2o4m_physnet_block_4,    only: block_4 => block
    implicit none
    private
    public :: evaluate_physnet
    integer, parameter  :: elements(7)                 = [2, 2, 3, 3, 3, 3, 1]
    real(wp), parameter :: short_range_cutoff          = 10.0_wp
    real(wp), parameter :: electrostatic_half_constant = 7.199822675975274_wp

    contains

    !> @brief Return energy in eV and a centered-difference Cartesian gradient in eV per Å.
    subroutine evaluate_physnet( x, igrad, p, g, d, status )
        use merit_status,                  only: merit_status_t, status_derivative_unavailable, status_invalid_input
        use, intrinsic :: ieee_arithmetic, only: ieee_is_finite, ieee_quiet_nan, ieee_value
        type(merit_status_t), intent(out), optional :: status
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(7,3)
        real(wp), intent(out) :: p(1), g(1,7,3), d(1,1,7,3)
        real(wp), parameter   :: step = 1.0e-5_wp
        real(wp)              :: x_plus(7,3), x_minus(7,3), plus_energy, minus_energy
        type(merit_status_t)  :: result
        integer :: atom, direction, other
        p = 0.0_wp; g = 0.0_wp; d = 0.0_wp
        if( igrad < 0 .or. igrad > 1 )then
            call result%set(status_derivative_unavailable, 'PhysNet provides energy and first Cartesian derivatives')
        elseif( .not. all(ieee_is_finite(x)) )then
            call result%set(status_invalid_input, 'Expected finite Cartesian coordinates')
        else
            do atom = 1, 6
                do other = atom+1, 7
                    if( norm2(x(atom,:)-x(other,:)) <= tiny(1.0_wp) )then
                        call result%set(status_invalid_input, 'Coincident atoms in PhysNet geometry')
                    endif
                enddo
            enddo
        endif
        if( .not. result%failed() )then
            call physnet_energy(x, p(1))
            if( igrad == 1 )then
                do atom = 1, 7
                    do direction = 1, 3
                        x_plus                  = x; x_minus = x
                        x_plus(atom,direction)  = x_plus(atom,direction)+step
                        x_minus(atom,direction) = x_minus(atom,direction)-step
                        call physnet_energy(x_plus, plus_energy)
                        call physnet_energy(x_minus, minus_energy)
                        g(1,atom,direction) = (plus_energy-minus_energy)/(2.0_wp*step)
                    enddo
                enddo
            endif
        else
            p = ieee_value(0.0_wp, ieee_quiet_nan); g = p(1); d = p(1)
        endif
        if( present(status) ) status = result
    end subroutine evaluate_physnet

    !> @brief Contract the five embedded PhysNet blocks and long-range corrections.
    pure subroutine physnet_energy( x, energy )
        real(wp), intent(in)  :: x(7,3)
        real(wp), intent(out) :: energy
        real(wp)              :: distances(7,7), pair_distance(42), radial(64,42), features(128,7)
        real(wp)              :: atomic_energy(7), atomic_charge(7), switch, reduced_distance, potential
        integer               :: pair_i(42), pair_j(42), atom, other, pair
        pair      = 0
        distances = 0.0_wp
        do atom = 1, 7
            do other = 1, 7
                if( atom == other ) cycle
                pair                  = pair+1
                pair_i(pair)          = atom; pair_j(pair) = other
                pair_distance(pair)   = norm2(x(atom,:)-x(other,:))
                distances(atom,other) = pair_distance(pair)
                reduced_distance      = pair_distance(pair)/short_range_cutoff
                radial(:,pair)        = 0.0_wp
                if( reduced_distance < 1.0_wp )then
                    switch         = 1.0_wp-6.0_wp*reduced_distance**5+15.0_wp*reduced_distance**4- 10.0_wp* &
                        & reduced_distance**3
                    radial(:,pair) = switch*exp(-radial_widths* (exp(-pair_distance(pair))-radial_centers)**2)
                endif
            enddo
        enddo
        do atom = 1, 7
            features(:,atom) = embeddings(:, elements(atom))
        enddo
        atomic_energy = 0.0_wp; atomic_charge = 0.0_wp
        call physnet_forward_block(features, radial, pair_i, pair_j, block_0, atomic_energy, atomic_charge)
        call physnet_forward_block(features, radial, pair_i, pair_j, block_1, atomic_energy, atomic_charge)
        call physnet_forward_block(features, radial, pair_i, pair_j, block_2, atomic_energy, atomic_charge)
        call physnet_forward_block(features, radial, pair_i, pair_j, block_3, atomic_energy, atomic_charge)
        call physnet_forward_block(features, radial, pair_i, pair_j, block_4, atomic_energy, atomic_charge)
        do atom = 1, 7
            atomic_energy(atom) = energy_scale(elements(atom))*atomic_energy(atom)+energy_shift(elements(atom))
            atomic_charge(atom) = charge_scale(elements(atom))*atomic_charge(atom)+charge_shift(elements(atom))
        enddo
        atomic_charge = atomic_charge+(-1.0_wp-sum(atomic_charge))/7.0_wp
        energy        = sum(atomic_energy)
        do atom = 1, 6
            do other = atom+1, 7
                reduced_distance = distances(atom,other)/(short_range_cutoff/2.0_wp)
                switch           = 1.0_wp
                if( reduced_distance < 1.0_wp )then
                    switch = 6.0_wp*reduced_distance**5-15.0_wp*reduced_distance**4+ 10.0_wp*reduced_distance**3
                endif
                potential = (1.0_wp-switch)/sqrt(distances(atom,other)**2+1.0_wp)+ switch/distances(atom,other)
                energy    = energy+2.0_wp*electrostatic_half_constant* atomic_charge(atom)*atomic_charge(other)* &
                    & potential
            enddo
        enddo
        energy = energy+evaluate_physnet_d3(distances, elements, c6ab, rcov, r2r4, 1.0_wp, 2.3550_wp, 0.5238_wp, &
            & 3.5016_wp)
    end subroutine physnet_energy
end module merit_hc2o4m_physnet_runtime
