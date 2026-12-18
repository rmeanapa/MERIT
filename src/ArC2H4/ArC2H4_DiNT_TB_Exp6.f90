! System:                        ArC2H4
! Functional form:               Valence tight binding and exp-6 interactions
! Common name:                   ArC2H4_DiNT_TB_Exp6
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/tbplusexp6-2.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              7
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         Ordered C2H4 tight binding with Ar collisions.

!> @brief Evaluate ArC2H4_DiNT_TB_Exp6 in C, C, H, H, H, H, Ar order.
module merit_arc2h4_dint_tb_exp6_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: params(4,2) = reshape([ &
        & 8040268.953202115_wp, 0.2563762366771698_wp, 6.6610918045043945_wp, &
        & 1.764183521270752_wp, 105019925.44198927_wp, 0.2526487112045288_wp, &
        & 7.999969482421875_wp, 3.453169345855713_wp ], [4, 2])

    contains

    !> @brief Evaluate ArC2H4_DiNT_TB_Exp6 with analytic tight-binding derivatives.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_dint_bath, only: collision
        use merit_status,    only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(7,3)
        real(wp), intent(out) :: p(1), g(1,7,3), d(1,1,7,3)
        type(merit_status_t), optional, intent(out) :: status
        call collision(x, 2, 6, 37, params, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_arc2h4_dint_tb_exp6_pes

!> @brief Expose ArC2H4_DiNT_TB_Exp6 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                   only: wp
    use merit_arc2h4_dint_tb_exp6_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 7, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
