! System:                        C2H3He
! Functional form:               Valence tight binding and exp-6 interactions
! Common name:                   C2H3He_DiNT_TB_Exp6
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/tbplusexp6-2.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              6
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         Ordered C2H3 tight binding with He collisions.

!> @brief Evaluate C2H3He_DiNT_TB_Exp6 in C, C, H, H, H, He order.
module merit_c2h3he_dint_tb_exp6_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: params(4,2) = reshape([ &
        & 8379622.402558216_wp, 0.19302912056446075_wp, 4.999563694000244_wp, &
        & 1.271761178970337_wp, 2271467.6336186775_wp, 0.30933287739753723_wp, &
        & 5.903164863586426_wp, 2.765355348587036_wp ], [4, 2])

    contains

    !> @brief Evaluate C2H3He_DiNT_TB_Exp6 with analytic tight-binding derivatives.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_dint_bath, only: collision
        use merit_status,    only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(6,3)
        real(wp), intent(out) :: p(1), g(1,6,3), d(1,1,6,3)
        type(merit_status_t), optional, intent(out) :: status
        call collision(x, 2, 5, 31, params, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_c2h3he_dint_tb_exp6_pes

!> @brief Expose C2H3He_DiNT_TB_Exp6 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                   only: wp
    use merit_c2h3he_dint_tb_exp6_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 6, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
