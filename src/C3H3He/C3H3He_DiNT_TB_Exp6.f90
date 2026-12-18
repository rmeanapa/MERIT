! System:                        C3H3He
! Functional form:               Valence tight binding and exp-6 interactions
! Common name:                   C3H3He_DiNT_TB_Exp6
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/tbplusexp6-2.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              7
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         Ordered C3H3 tight binding with He collisions.

!> @brief Evaluate C3H3He_DiNT_TB_Exp6 in C, C, C, H, H, H, He order.
module merit_c3h3he_dint_tb_exp6_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: params(4,2) = reshape([ &
        & 5621339.079026152_wp, 0.26839807629585266_wp, 5.249488830566406_wp, &
        & 2.2638020515441895_wp, 1328482.5844974178_wp, 0.21866358816623688_wp, &
        & 6.0_wp, 3.5030670166015625_wp ], [4, 2])

    contains

    !> @brief Evaluate C3H3He_DiNT_TB_Exp6 with analytic tight-binding derivatives.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_dint_bath, only: collision
        use merit_status,    only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(7,3)
        real(wp), intent(out) :: p(1), g(1,7,3), d(1,1,7,3)
        type(merit_status_t), optional, intent(out) :: status
        call collision(x, 3, 6, 32, params, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_c3h3he_dint_tb_exp6_pes

!> @brief Expose C3H3He_DiNT_TB_Exp6 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                   only: wp
    use merit_c3h3he_dint_tb_exp6_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 7, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
