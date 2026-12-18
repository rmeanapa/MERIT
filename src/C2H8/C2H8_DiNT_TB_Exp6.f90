! System:                        C2H8
! Functional form:               Valence tight binding and exp-6 interactions
! Common name:                   C2H8_DiNT_TB_Exp6
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/tbplusexp6-2.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              10
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         Ordered C2H6 tight binding with H2 collisions. Bath H atoms last.

!> @brief Evaluate C2H8_DiNT_TB_Exp6 in C, C, H, H, H, H, H, H, H, H order.
module merit_c2h8_dint_tb_exp6_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: params(4,2) = reshape([ &
        & 173477.83128455447_wp, 0.317575603723526_wp, 5.538590431213379_wp, &
        & 2.625141143798828_wp, 8241632.418024663_wp, 0.22435986995697021_wp, &
        & 5.475203514099121_wp, 2.460219144821167_wp ], [4, 2])

    contains

    !> @brief Evaluate C2H8_DiNT_TB_Exp6 with analytic tight-binding derivatives.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_dint_bath, only: collision
        use merit_status,    only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(10,3)
        real(wp), intent(out) :: p(1), g(1,10,3), d(1,1,10,3)
        type(merit_status_t), optional, intent(out) :: status
        call collision(x, 2, 8, 25, params, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_c2h8_dint_tb_exp6_pes

!> @brief Expose C2H8_DiNT_TB_Exp6 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                 only: wp
    use merit_c2h8_dint_tb_exp6_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 10, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
