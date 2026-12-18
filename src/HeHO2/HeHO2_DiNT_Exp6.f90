! System:                        HeHO2
! Functional form:               HO2 polynomial with damped exp-6 interaction
! Common name:                   HeHO2_DiNT_Exp6
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/ho2m.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               numerical (HO2), analytic (bath)
! Number of bodies:              4
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         HO2 dissociation with He collisions. Preserve oxygen order.

!> @brief Evaluate HeHO2_DiNT_Exp6 in He,H,O,O order.
module merit_heho2_dint_exp6_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: interaction(8) = [ &
        & 6.281319618225098_wp, 0.1887502670288086_wp, 4.874904632568359_wp, 2.531296730041504_wp, &
        & 6.749931335449219_wp, 0.2531159520149231_wp, 5.4999542236328125_wp, 2.0362865924835205_wp ]

    contains

    !> @brief Return the DiNT energy and optional mixed Cartesian derivatives.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_hoo_dint_fit, only: evaluate_dint
        use merit_status,       only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(4,3)
        real(wp), intent(out) :: p(1), g(1,4,3), d(1,1,4,3)
        type(merit_status_t), optional, intent(out) :: status
        call evaluate_dint(x, igrad, p, g, d, status, exp6=interaction)
    end subroutine evaluate
end module merit_heho2_dint_exp6_pes

!> @brief Expose HeHO2_DiNT_Exp6 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,               only: wp
    use merit_heho2_dint_exp6_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 4, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
