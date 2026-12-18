! System:                        C2H6N2
! Functional form:               Valence tight binding and exp-6 interactions
! Common name:                   C2H6N2_DiNT_TB_Exp6
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/tbplusexp6-2.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              10
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         Ordered C2H6 tight binding with N2 collisions.

!> @brief Evaluate C2H6N2_DiNT_TB_Exp6 in C, C, H, H, H, H, H, H, N, N order.
module merit_c2h6n2_dint_tb_exp6_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: params(4,2) = reshape([ &
        & 3376199.3171338956_wp, 0.275934636592865_wp, 6.458937168121338_wp, &
        & 0.9429609179496765_wp, 13979667.603281302_wp, 0.28613176941871643_wp, &
        & 0.028809472918510437_wp, 6.057283401489258_wp ], [4, 2])

    contains

    !> @brief Evaluate C2H6N2_DiNT_TB_Exp6 with analytic tight-binding derivatives.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_dint_bath, only: collision
        use merit_status,    only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(10,3)
        real(wp), intent(out) :: p(1), g(1,10,3), d(1,1,10,3)
        type(merit_status_t), optional, intent(out) :: status
        call collision(x, 2, 8, 26, params, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_c2h6n2_dint_tb_exp6_pes

!> @brief Expose C2H6N2_DiNT_TB_Exp6 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                   only: wp
    use merit_c2h6n2_dint_tb_exp6_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 10, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
