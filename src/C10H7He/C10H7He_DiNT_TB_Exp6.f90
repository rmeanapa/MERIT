! System:                        C10H7He
! Functional form:               Valence tight binding and exp-6 interactions
! Common name:                   C10H7He_DiNT_TB_Exp6
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/tbplusexp6-2.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              18
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         Ordered C10H7 tight binding with He collisions. Radical carbon first.

!> @brief Evaluate C10H7He_DiNT_TB_Exp6 in C, C, C, C, C, C, C, C, C, C, H, H, H, H, H, H, H, He order.
module merit_c10h7he_dint_tb_exp6_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: params(4,3) = reshape([ &
        & 1654319.3387698147_wp, 0.229061558842659_wp, 5.132877826690674_wp, &
        & 3.7504196166992188_wp, 6012797.477617274_wp, 0.2601943910121918_wp, &
        & 5.888454914093018_wp, 0.4621722996234894_wp, 3162388.7676713807_wp, &
        & 0.293165385723114_wp, 2.9682607650756836_wp, 0.1672414392232895_wp ], [4, 3])

    contains

    !> @brief Evaluate C10H7He_DiNT_TB_Exp6 with analytic tight-binding derivatives.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_dint_bath, only: collision
        use merit_status,    only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(18,3)
        real(wp), intent(out) :: p(1), g(1,18,3), d(1,1,18,3)
        type(merit_status_t), optional, intent(out) :: status
        call collision(x, 10, 17, 36, params, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_c10h7he_dint_tb_exp6_pes

!> @brief Expose C10H7He_DiNT_TB_Exp6 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                    only: wp
    use merit_c10h7he_dint_tb_exp6_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 18, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
