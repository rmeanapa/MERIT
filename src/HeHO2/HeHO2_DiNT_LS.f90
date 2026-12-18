! System:                        HeHO2
! Functional form:               Exponential distance polynomial
! Common name:                   HeHO2_DiNT_LS
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/ho2heLS.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               numerical
! Number of bodies:              4
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded coefficients
! Notes:                         HO2 dissociation with helium collisions. Preserve oxygen order.

!> @brief Evaluate HeHO2_DiNT_LS in He,H,O,O order.
module merit_heho2_dint_ls_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: helium(64) = [ &
        & -0.4647902034794067_wp, 53.892699122020666_wp, 6525.9841448414945_wp, -834047.7738591282_wp, &
        & 53.891330157102495_wp, -186110.23658485545_wp, 5590498.768204178_wp, 14167661.503198689_wp, &
        & 6526.115661564404_wp, 5590489.864678115_wp, -261916160.11427844_wp, 1266592793.876204_wp, &
        & -834049.7368062316_wp, 14167808.319693264_wp, 1266590830.1754847_wp, -8907999474.901264_wp, &
        & -267.0621165080428_wp, 57955.13852651768_wp, -2583163.673647102_wp, 43577629.43267329_wp, &
        & 57955.09805212013_wp, -1737667.9610287063_wp, 31872764.940819025_wp, -834445874.9609835_wp, &
        & -2583162.3552692933_wp, 31872854.180632547_wp, 1734415003.0684843_wp, -12523172506.648542_wp, &
        & 43577626.84851158_wp, -834447785.9699699_wp, -12523137232.881752_wp, 139865097066.25092_wp, &
        & -22983.906886432473_wp, 181085.30398056834_wp, 15436045.059072506_wp, -524905102.46453106_wp, &
        & 181085.3127739577_wp, -24135513.530934297_wp, 44089613.59278377_wp, 13922076510.502459_wp, &
        & 15436000.733692955_wp, 44090589.69144324_wp, -16621586964.364353_wp, 25594391287.047646_wp, &
        & -524904493.3802053_wp, 13922063986.25721_wp, 25594394499.35958_wp, -649401774458.5723_wp, &
        & 122298.33247494744_wp, 2413379.6295107785_wp, -27795571.260685954_wp, 1056471320.5690874_wp, &
        & 2413397.737911817_wp, -419786168.49082494_wp, 8064257504.210338_wp, -72694587243.48055_wp, &
        & -27795875.764666554_wp, 8064262788.962709_wp, -155346462285.5212_wp, 1025404878172.2842_wp, &
        & 1056471675.1580958_wp, -72694591780.41779_wp, 1025404878153.2561_wp, -4756648360593.298_wp ]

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
end module merit_heho2_dint_ls_pes

!> @brief Expose HeHO2_DiNT_LS through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,             only: wp
    use merit_heho2_dint_ls_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 4, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
