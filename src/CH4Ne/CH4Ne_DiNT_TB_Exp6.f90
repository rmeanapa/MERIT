! System:                        CH4Ne
! Functional form:               Valence tight binding and exp-6 interactions
! Common name:                   CH4Ne_DiNT_TB_Exp6
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/tbplusexp6.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              6
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         Ordered C1H4 tight binding with Ne collisions.

!> @brief Evaluate CH4Ne_DiNT_TB_Exp6 in C, H, H, H, H, Ne order.
module merit_ch4ne_dint_tb_exp6_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: params(4,2) = reshape([ &
        & 2458727.246182059_wp, 0.2621634304523468_wp, 5.749406337738037_wp, &
        & 0.0_wp, 31596781.648825627_wp, 0.23913852870464325_wp, &
        & 4.8022003173828125_wp, 0.0_wp ], [4, 2])

    contains

    !> @brief Evaluate CH4Ne_DiNT_TB_Exp6 with analytic tight-binding derivatives.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_dint_bath, only: collision
        use merit_status,    only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(6,3)
        real(wp), intent(out) :: p(1), g(1,6,3), d(1,1,6,3)
        type(merit_status_t), optional, intent(out) :: status
        call collision(x, 1, 5, 22, params, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_ch4ne_dint_tb_exp6_pes

!> @brief Expose CH4Ne_DiNT_TB_Exp6 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                  only: wp
    use merit_ch4ne_dint_tb_exp6_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 6, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
