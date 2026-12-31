!> @brief Gas-phase MB-nrg ion-water dimer with a flexible Partridge-Schwenke monomer.
module merit_mbx_ion_water
    use merit_kinds,              only: wp
    use merit_units,              only: electronvolt_to_kilocalorie_per_mole
    use merit_mbx_ion_long_range, only: long_range
    use merit_ps_water_monomer,   only: water_energy => evaluate
    implicit none
    private
    public :: evaluate_dimer
    abstract interface
        !> @brief Return a family-specific short-range energy in kcal/mol.
        pure function short_range_fit( ion, xyz ) result(energy)
            import :: wp
            integer, intent(in)  :: ion
            real(wp), intent(in) :: xyz(3,4)
            real(wp)             :: energy
        end function short_range_fit
    end interface

    contains

    !> @brief Evaluate the intermolecular MBX terms for O-H-H-ion in eV.
    pure function pair_energy( short_range, ion, xyz ) result(energy)
        procedure(short_range_fit) :: short_range
        integer, intent(in)  :: ion
        real(wp), intent(in) :: xyz(3,4)
        real(wp)             :: energy, dispersion, electrostatics
        call long_range(ion, xyz, dispersion, electrostatics)
        energy = (short_range(ion, xyz) + dispersion + electrostatics)/electronvolt_to_kilocalorie_per_mole
    end function pair_energy

    !> @brief Combine the water deformation and intermolecular energy and their Cartesian derivatives.
    subroutine evaluate_dimer( short_range, ion, x, igrad, p, g, d, interaction )
        use, intrinsic :: ieee_arithmetic, only: ieee_quiet_nan, ieee_value, ieee_is_finite
        procedure(short_range_fit)          :: short_range
        integer, intent(in)             :: ion, igrad
        real(wp), intent(in)            :: x(4,3)
        real(wp), intent(out)           :: p(1), g(1,4,3), d(1,1,4,3)
        real(wp), intent(out), optional :: interaction
        ! Convert the pot_nasa wavenumber scale used by the shared water routine to the MBX scale.
        real(wp), parameter :: mbx_cm_to_kcal = 100.0_wp*299792458.0_wp*6.62606957e-34_wp*6.02214129e23_wp/4184
        real(wp), parameter :: water_scale    = mbx_cm_to_kcal/0.00285914375100642899_wp
        real(wp), parameter :: step           = 2.e-4_wp
        real(wp)            :: water_xyz(3,3), xyz(3,4), shift(3,4), monomer(1), wg(1,3,3), wd(1,1,3,3), pair
        integer             :: atom, axis
        logical             :: coincident
        water_xyz = x(:3,:)
        call water_energy(water_xyz, igrad, monomer, wg, wd)
        coincident = any(sum((x(:3,:)-spread(x(4,:), 1, 3))**2, dim=2) <= tiny(step))
        if( .not. all(ieee_is_finite(x)) .or. .not. ieee_is_finite(monomer(1)) .or. coincident )then
            p = ieee_value(step, ieee_quiet_nan); g = p(1); d = p(1)
            if( present(interaction) ) interaction = p(1)
            return
        endif
        xyz  = transpose(x)
        pair = pair_energy(short_range, ion, xyz)
        if( present(interaction) ) interaction = pair
        p = water_scale*monomer + pair; d = 0; g = 0
        if( igrad == 1 )then
            g(1,:3,:) = water_scale*wg(1,:,:)
            do atom=1, 4
                do axis=1, 3
                    shift = 0; shift(axis,atom) = step
                    g(1,atom,axis) = g(1,atom,axis) + (pair_energy(short_range, ion, xyz-2*shift) - 8* &
                        & pair_energy(short_range, ion, xyz-shift) + 8*pair_energy(short_range, ion, xyz+shift) - &
                        & pair_energy(short_range, ion, xyz+2*shift))/(12*step)
                enddo
            enddo
        endif
    end subroutine evaluate_dimer
end module merit_mbx_ion_water
