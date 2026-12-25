! System:                        AHB
! Functional form:               Two Morse bonds and a Buckingham interaction with exponential walls
! Common name:                   confined linear A-H-B proton transfer model
! Reference:                     D. C. Marinica, M.-P. Gaigeot and D. Borgis, Chem. Phys. Lett. 423, 390-394 (2006)
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     None
! Notes:                         QuantumModelLib option 2. Only the axial displacement of H contributes.

!> @brief Evaluate the confined linear proton-transfer model.
module merit_ahb_qml_confined_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Return the energy in eV and optional Cartesian gradient in eV per angstrom.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_status,       only: merit_status_t
        use merit_ahb_transfer, only: evaluate_transfer
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(3,3)
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        type(merit_status_t), optional, intent(out) :: status
        call evaluate_transfer(x, igrad, .true., p, g, d, status)
    end subroutine evaluate
end module merit_ahb_qml_confined_pes

!> @brief Expose the confined linear proton-transfer model through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                only: wp
    use merit_ahb_qml_confined_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
