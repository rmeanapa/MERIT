! System:                        ArNO2
! Functional form:               NO2 polynomial and modified Morse terms with damped Ar exp-6 pairs
! Common name:                   ArNO2_DiNT_C
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/no2arC.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               numerical (NO2), analytic (Ar pairs)
! Number of bodies:              4
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         NO2 dissociation with argon collisions. Preserve oxygen order.

!> @brief Evaluate ArNO2_DiNT_C in Ar,N,O,O order.
module merit_arno2_dint_c_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: interaction(8) = [ &
        & 7.5002593994140625_wp, 0.27177220582962036_wp, 7.6946868896484375_wp, 1.755735993385315_wp, &
        & 8.000030517578125_wp, 0.2325012981891632_wp, 7.816431045532227_wp, 2.8247992992401123_wp ]

    contains

    !> @brief Evaluate ArNO2_DiNT_C for one argon atom and ordered NO2.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_arno2_dint, only: collision
        use merit_status,     only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(4,3)
        real(wp), intent(out) :: p(1), g(1,4,3), d(1,1,4,3)
        type(merit_status_t), optional, intent(out) :: status
        call collision(x, igrad, p, g, d, status, interaction)
    end subroutine evaluate
end module merit_arno2_dint_c_pes

!> @brief Expose ArNO2_DiNT_C through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,            only: wp
    use merit_arno2_dint_c_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 4, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
