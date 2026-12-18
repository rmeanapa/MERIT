! System:                        C3H6O
! Functional form:               Valence tight binding and exp-6 interactions
! Common name:                   C3H6O_DiNT_TB_Exp6
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/tbplusexp6-2.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              10
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         Ordered C2H6 tight binding with CO collisions. Bath C last among carbons.

!> @brief Evaluate C3H6O_DiNT_TB_Exp6 in C, C, H, H, H, H, H, H, C, O order.
module merit_c3h6o_dint_tb_exp6_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: params(4,4) = reshape([ &
        & 4783761.463961413_wp, 0.29224279522895813_wp, 0.7388836145401001_wp, &
        & 1.4511855840682983_wp, 15433050.133313576_wp, 0.23886775970458984_wp, &
        & 8.747947692871094_wp, 2.5013580322265625_wp, 99992.97331483659_wp, &
        & 0.41310250759124756_wp, 0.9066438674926758_wp, 8.748161315917969_wp, &
        & 8640154.93195575_wp, 0.3032154440879822_wp, 8.984710693359375_wp, &
        & 2.2929165363311768_wp ], [4, 4])

    contains

    !> @brief Evaluate C3H6O_DiNT_TB_Exp6 with analytic tight-binding derivatives.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_dint_bath, only: collision
        use merit_status,    only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(10,3)
        real(wp), intent(out) :: p(1), g(1,10,3), d(1,1,10,3)
        type(merit_status_t), optional, intent(out) :: status
        call collision(x, 2, 8, 27, params, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_c3h6o_dint_tb_exp6_pes

!> @brief Expose C3H6O_DiNT_TB_Exp6 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                  only: wp
    use merit_c3h6o_dint_tb_exp6_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 10, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
