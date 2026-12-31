!> @brief Select the halide polynomial for the common ion-water evaluator.
module merit_mbx_halide_water
    use merit_kinds,                 only: wp
    use merit_mbx_halide_polynomial, only: short_range
    use merit_mbx_ion_water,         only: evaluate_ion => evaluate_dimer
    implicit none
    private
    public :: evaluate_dimer

    contains

    !> @brief Evaluate a flexible MB-nrg halide-water dimer in eV and eV/angstrom.
    subroutine evaluate_dimer( ion, x, igrad, p, g, d, interaction )
        integer, intent(in)             :: ion, igrad
        real(wp), intent(in)            :: x(4,3)
        real(wp), intent(out)           :: p(1), g(1,4,3), d(1,1,4,3)
        real(wp), intent(out), optional :: interaction
        call evaluate_ion(short_range, ion, x, igrad, p, g, d, interaction)
    end subroutine evaluate_dimer
end module merit_mbx_halide_water
