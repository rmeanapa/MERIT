! System:                        C10H7N2
! Functional form:               Valence tight binding and exp-6 interactions
! Common name:                   C10H7N2_DiNT_TB_Exp6
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/tbplusexp6all.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              19
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         Ordered C10H7 tight binding with N2 collisions.

!> @brief Evaluate C10H7N2_DiNT_TB_Exp6 in C, C, C, C, C, C, C, C, C, C, H, H, H, H, H, H, H, N, N order.
module merit_c10h7n2_dint_tb_exp6_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: params(4,2) = reshape([ &
        & 962493.8443789972_wp, 0.30161136388778687_wp, 5.314035415649414_wp, &
        & 1.8628803491592407_wp, 11040028.143580128_wp, 0.28108614683151245_wp, &
        & 7.781548500061035_wp, 2.6391797065734863_wp ], [4, 2])

    contains

    !> @brief Evaluate C10H7N2_DiNT_TB_Exp6 with analytic tight-binding derivatives.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_dint_bath, only: collision
        use merit_status,    only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(19,3)
        real(wp), intent(out) :: p(1), g(1,19,3), d(1,1,19,3)
        type(merit_status_t), optional, intent(out) :: status
        call collision(x, 10, 17, 34, params, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_c10h7n2_dint_tb_exp6_pes

!> @brief Expose C10H7N2_DiNT_TB_Exp6 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                    only: wp
    use merit_c10h7n2_dint_tb_exp6_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 19, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
