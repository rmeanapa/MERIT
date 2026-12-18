! System:                        ArC10H7
! Functional form:               Valence tight binding and exp-6 interactions
! Common name:                   ArC10H7_DiNT_TB_Exp6
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/tbplusexp6-2.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               analytic
! Number of bodies:              18
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         Ordered C10H7 tight binding with Ar collisions.

!> @brief Evaluate ArC10H7_DiNT_TB_Exp6 in C, C, C, C, C, C, C, C, C, C, H, H, H, H, H, H, H, Ar order.
module merit_arc10h7_dint_tb_exp6_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: params(4,2) = reshape([ &
        & 771774.228925282_wp, 0.3394836187362671_wp, 7.124729156494141_wp, &
        & 2.5009613037109375_wp, 102785623.11665167_wp, 0.25497758388519287_wp, &
        & 8.376537322998047_wp, 0.38453322649002075_wp ], [4, 2])

    contains

    !> @brief Evaluate ArC10H7_DiNT_TB_Exp6 with analytic tight-binding derivatives.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_dint_bath, only: collision
        use merit_status,    only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(18,3)
        real(wp), intent(out) :: p(1), g(1,18,3), d(1,1,18,3)
        type(merit_status_t), optional, intent(out) :: status
        call collision(x, 10, 17, 35, params, igrad, p, g, d, status)
    end subroutine evaluate
end module merit_arc10h7_dint_tb_exp6_pes

!> @brief Expose ArC10H7_DiNT_TB_Exp6 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                    only: wp
    use merit_arc10h7_dint_tb_exp6_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 18, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
