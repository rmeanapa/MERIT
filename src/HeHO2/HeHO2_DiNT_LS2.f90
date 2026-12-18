! System:                        HeHO2
! Functional form:               Exponential distance polynomial
! Common name:                   HeHO2_DiNT_LS2
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/ho2heLS2.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               numerical
! Number of bodies:              4
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         HO2 dissociation with helium collisions. Preserve oxygen order.

!> @brief Evaluate HeHO2_DiNT_LS2 in He,H,O,O order.
module merit_heho2_dint_ls2_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: helium(40) = [ &
        & -0.5626111900918779_wp, 1.8357592879516744_wp, 20922.96177416874_wp, -1173255.0454636458_wp, &
        & -70725.10337426058_wp, 3202583.7797482004_wp, 51135725.33182742_wp, -90530873.07409596_wp, &
        & 383429681.43245447_wp, -1414968155.7279487_wp, 86.10955645636358_wp, -56666.218468822866_wp, &
        & 750059.7998757835_wp, 21241941.785199393_wp, 4203626.135395395_wp, -192083855.68197036_wp, &
        & 185497761.11729372_wp, 2794824707.8069596_wp, -24797730912.619225_wp, 84046053326.7185_wp, &
        & -2604.320670813224_wp, 2430629.7053260184_wp, -65231091.121130146_wp, 53894762.49654412_wp, &
        & -150935581.20737123_wp, 6984900048.638777_wp, -27001206346.24299_wp, -80436462347.44821_wp, &
        & 774096663327.1558_wp, -2170385699476.9155_wp, -346289.8090696379_wp, 20590897.28059555_wp, &
        & -24670435.380907834_wp, 78769782.56257343_wp, -122421287.92850637_wp, -10844796371.012486_wp, &
        & 65715272881.02557_wp, 195563447341.76373_wp, -2189698641197.2212_wp, 6453559408386.391_wp ]

    contains

    !> @brief Return the DiNT energy and optional numerical Cartesian derivatives.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_hoo_dint_fit, only: evaluate_dint
        use merit_status,       only: merit_status_t
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(4,3)
        real(wp), intent(out) :: p(1), g(1,4,3), d(1,1,4,3)
        type(merit_status_t), optional, intent(out) :: status
        call evaluate_dint(x, igrad, p, g, d, status, helium)
    end subroutine evaluate
end module merit_heho2_dint_ls2_pes

!> @brief Expose HeHO2_DiNT_LS2 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,              only: wp
    use merit_heho2_dint_ls2_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 4, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
