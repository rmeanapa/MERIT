! System:                        C2H6He
! Functional form:               Valence tight binding and exp-6 interactions
! Common name:                   C2H6He_DiNT_TB_Exp6
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/tbplusexp6-2.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              9
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         Ordered C2H6 tight binding with He collisions.

!> @brief Evaluate C2H6He_DiNT_TB_Exp6 in C, C, H, H, H, H, H, H, He order.
module merit_c2h6he_dint_tb_exp6_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: params(4,2) = reshape([ &
        & 1371399.582792022_wp, 0.25224231999999996_wp, 4.50994984_wp, &
        & 0.0_wp, 2600532.5799735645_wp, 0.28840966942119595_wp, &
        & 6.1672566686925885_wp, 0.0_wp ], [4, 2])

    contains

    !> @brief Evaluate C2H6He_DiNT_TB_Exp6 with analytic tight-binding derivatives.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_dint_bath, only: collision
        use merit_status,    only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(9,3)
        real(wp), intent(out) :: p(1), g(1,9,3), d(1,1,9,3)
        type(merit_status_t), optional, intent(out) :: status
        call collision(x, 2, 8, 21, params, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_c2h6he_dint_tb_exp6_pes

!> @brief Expose C2H6He_DiNT_TB_Exp6 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                   only: wp
    use merit_c2h6he_dint_tb_exp6_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 9, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
