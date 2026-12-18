!> @brief DiNT collisions of ordered HO2 with nitrogen or water.
module merit_hoo_collision
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_collision, nitrogen, water
    integer, parameter  :: nitrogen     = 2, water = 3
    real(wp), parameter :: length_scale = 0.529177249_wp, wavenumbers = 219474.63067_wp
    ! Partridge-Schwenke water coefficients after DiNT's H2O mass corrections and conversion to atomic units.
    real(wp), parameter :: reoh          = 1.8115839292251963_wp
    real(wp), parameter :: damping       = 0.56005712171841593_wp
    real(wp), parameter :: ce            = -0.24780227221366455_wp
    real(wp), parameter :: phh1          = 24.413897219184420_wp
    real(wp), parameter :: phh2          = 6.7016435494719628_wp
    real(wp), parameter :: deoh          = 0.19262953100235111_wp
    real(wp), parameter :: roh           = 1.7989449050601587_wp
    real(wp), parameter :: alpha         = 1.3694841332524748_wp
    real(wp), parameter :: inverse_mass  = 5.4432058729089663e-004_wp
    integer, parameter  :: powers(245,3) = reshape([ &
        & 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, &
        & 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, &
        & 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, &
        & 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 3, 3, 3, 3, 3, 3, 3, 3, 3, &
        & 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 5, &
        & 5, 5, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, &
        & 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 4, 4, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, &
        & 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 7, &
        & 7, 7, 5, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 6, 6, 6, 7, 7, 7, 7, &
        & 7, 7, 7, 7, 8, 8, 8, 8, 8, 8, 8, 8, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, &
        & 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 8, 8, 9, 9, 9, 9, &
        & 9, 9, 9, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, &
        & 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, &
        & 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, &
        & 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, &
        & 3, 3, 3, 3, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, &
        & 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 2, 2, 2, 2, 2, 2, 2, &
        & 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 4, 4, &
        & 3, 3, 3, 3, 3, 3, 3, 3, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, &
        & 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 4, 3, 3, 3, 3, 3, 3, 3, 3, 2, &
        & 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 5, 5, 5, 5, 5, 5, 5, &
        & 4, 4, 4, 4, 4, 4, 4, 3, 3, 3, 3, 3, 3, 3, 2, 2, 2, 2, 2, 2, 2, 1, &
        & 1, 1, 1, 1, 1, 1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 1, &
        & 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 1, 2, 3, 4, 5, 6, 7, 8, 9, &
        & 10, 11, 12, 13, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 1, 2, 3, 4, 5, &
        & 6, 7, 8, 9, 10, 11, 12, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 1, 2, 3, &
        & 4, 5, 6, 7, 8, 9, 10, 11, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 1, 2, 3, &
        & 4, 5, 6, 7, 8, 9, 10, 11, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 1, 2, 3, 4, &
        & 5, 6, 7, 8, 9, 10, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 1, 2, 3, 4, 5, 6, &
        & 7, 8, 9, 1, 2, 3, 4, 5, 6, 7, 8, 9, 1, 2, 3, 4, 5, 6, 7, 8, 9, 1, &
        & 2, 3, 4, 5, 6, 7, 8, 9, 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, &
        & 7, 8, 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, &
        & 5, 6, 7, 1, 2, 3, 4, 5, 6, 7, 1, 2, 3, 4, 5, 6, 7, 1, 2, 3, 4, 5, &
        & 6, 7, 1, 2, 3, 4, 5, 6, 7 ], [245, 3])
    real(wp), parameter :: coef(245) = [ &
        & 0.38514521585264877_wp, 0.0001346507243355505_wp, 0.042963073632399505_wp, &
        & 0.0034269950978665915_wp, 0.009062511254612661_wp, 0.0020742310967667133_wp, &
        & 0.006548247249189508_wp, 0.0006190941320416823_wp, -0.006513017217181248_wp, &
        & 0.00305022746480597_wp, 0.017338142932309227_wp, -0.0023039681669959292_wp, &
        & -0.01460633649239019_wp, 0.003173530144587837_wp, 0.007647205885395744_wp, &
        & -0.014527420218189025_wp, -0.0577225395394921_wp, -0.02971366618790094_wp, &
        & -0.03163343675718718_wp, -0.002759625361189533_wp, -0.015120832215371825_wp, &
        & 0.018185433086254515_wp, -0.05786352491610674_wp, -0.07211079698070129_wp, &
        & 0.13405784154845962_wp, 0.11419695525192931_wp, -0.22099675176906836_wp, &
        & -0.065729948238569_wp, 0.11771648938905968_wp, -0.010721276162312799_wp, &
        & 0.05620029795192672_wp, 0.030838430882539167_wp, -0.009512494953425599_wp, &
        & -0.0287134779043054_wp, 0.1938011708968312_wp, 0.09820952589309564_wp, &
        & -0.7067913842842852_wp, 0.13335324525019643_wp, 1.1912812271483282_wp, &
        & -0.5963991229914867_wp, -0.7406408046757533_wp, 0.5607794253787598_wp, &
        & -0.23915450306661404_wp, 0.01226403623575683_wp, 0.13833973561333107_wp, &
        & -0.008702586424620967_wp, 0.15182039649852044_wp, 0.06150610258577943_wp, &
        & -0.47375856033475927_wp, -0.28808742600019327_wp, 1.1194359809398893_wp, &
        & 0.4085044309661175_wp, -1.0890722432039504_wp, -0.2972740804435876_wp, &
        & 0.40622261385475483_wp, -0.03425477030438899_wp, -0.1446897455183651_wp, &
        & -0.06193583541848727_wp, 0.042453189687172106_wp, -0.34014144035172106_wp, &
        & -0.8254453997094897_wp, 1.2292361403754737_wp, 1.8484677362821633_wp, &
        & -2.1455027471224297_wp, -1.6450132937986692_wp, 1.4705286858328255_wp, &
        & 0.060418911995098884_wp, 0.8287833164417716_wp, -0.05570927016214515_wp, &
        & -0.04194184908557051_wp, -0.1875198382507317_wp, -0.15940091158160322_wp, &
        & 1.447076494800179_wp, 1.2933821535621775_wp, -4.912213237537024_wp, &
        & -2.7079190528526635_wp, 6.930426539005918_wp, 2.0926503223310973_wp, &
        & -3.641975538118216_wp, -0.42785291518535956_wp, 0.024804911135699124_wp, &
        & 0.01422387629472091_wp, 0.398275468262775_wp, 0.8705917641208888_wp, &
        & -1.5626266155151052_wp, -1.3988675414001568_wp, 2.8294244934890687_wp, &
        & -0.07199412551750127_wp, -1.9147771988719764_wp, 1.5872395778858657_wp, &
        & -0.06100301896301269_wp, 0.14201743575458237_wp, 0.025805661491274775_wp, &
        & 0.12017672273708425_wp, 0.588357748726508_wp, -0.5994591804315773_wp, &
        & -2.0885887795532785_wp, 1.6288253451653825_wp, 2.9410843652465006_wp, &
        & -1.6843933982429249_wp, -1.5004201937225197_wp, -1.606387390913462_wp, &
        & 0.008549699170403725_wp, 0.2892487605258151_wp, 0.2830978588140898_wp, &
        & -2.2230182793084925_wp, -2.881497960474413_wp, 8.396142184567987_wp, &
        & 6.6730006453006805_wp, -13.302462602274263_wp, -5.01551842652326_wp, &
        & 7.8665587530287455_wp, 1.6028651446207676_wp, -0.08773243085568794_wp, &
        & -0.1469902627816125_wp, -1.71270189034285_wp, 0.8333132982415555_wp, &
        & 6.83489685946947_wp, -5.625296022471724_wp, -8.29985138970087_wp, &
        & 7.032159856625222_wp, -0.01490769394286419_wp, 0.0479181540600918_wp, &
        & -0.2146657669716609_wp, -0.5219218142736299_wp, 1.2619072298353662_wp, &
        & 3.377243593371388_wp, -3.045609557737671_wp, -7.739778403606157_wp, &
        & 3.0739585084125935_wp, 6.541550353438904_wp, -0.9491229985241709_wp, &
        & 2.1807845974449087_wp, -0.06828739586292291_wp, -0.5460033316160627_wp, &
        & 0.5924823703633774_wp, 4.4018941621358145_wp, -2.431381348195608_wp, &
        & -11.070085270382346_wp, 6.95147866425362_wp, 9.19479948820264_wp, &
        & -7.483439545028835_wp, -0.0715977210745228_wp, 0.06434034670654053_wp, &
        & -0.11544314010832966_wp, 0.8131975876828391_wp, -0.2474119960908993_wp, &
        & -1.680276245085335_wp, 1.9335261852840306_wp, 1.5951295630451188_wp, &
        & 0.0427364465635017_wp, -3.6589584948807343_wp, 0.4489039931385169_wp, &
        & 2.2414754622249067_wp, -2.916868443648849_wp, -12.934951326499105_wp, &
        & 9.743025216022048_wp, 28.901970109267708_wp, -10.7847353421975_wp, &
        & -18.081855120079794_wp, -0.08032791582527762_wp, 0.2013869868899675_wp, &
        & 0.7339660460268366_wp, -3.2452366305899707_wp, -5.37855879783672_wp, &
        & 14.035902018462483_wp, 6.158093961898924_wp, -15.695115746806508_wp, &
        & 0.9431206046753401_wp, -1.996074105101764_wp, 0.03964613928444927_wp, &
        & 0.8646282672979695_wp, -1.3531698041715112_wp, -4.0179856799385565_wp, &
        & 3.9186028850361456_wp, 4.9961432740668545_wp, -4.607119285975362_wp, &
        & 0.8821531642653548_wp, 1.3062582918452423_wp, -0.4297413929929716_wp, &
        & 0.20111579179536795_wp, 2.4453605218308776_wp, 0.7858987127866058_wp, &
        & -11.528676436474447_wp, -9.28335340024504_wp, 15.386704546555382_wp, &
        & 3.5908852688396697_wp, -0.6972467382383777_wp, -1.7114167952805104_wp, &
        & 4.611576165372416_wp, 9.533194560300268_wp, -26.101989110576984_wp, &
        & -11.933912995920615_wp, 32.58722696510067_wp, -0.08988393862356599_wp, &
        & 0.38840724097001994_wp, 0.2781313794447163_wp, -1.0313362317676589_wp, &
        & 1.119661722543985_wp, -4.116545670441344_wp, -2.020900394371476_wp, &
        & 7.169521274106382_wp, 1.1188139515549957_wp, -0.01580431746179424_wp, &
        & -0.9743485395771214_wp, 1.9293939048294044_wp, 2.563027582994097_wp, &
        & -3.8719948498406693_wp, -2.786778498450626_wp, 2.582188537465605_wp, &
        & -1.6223300064325112_wp, -0.003729309628147469_wp, -1.1162275473345549_wp, &
        & 1.1765456327166248_wp, 2.7623500584310423_wp, -3.1736759936636263_wp, &
        & 2.3656799588882387_wp, 0.7862572617017796_wp, -0.07928105206680414_wp, &
        & -1.7445981204902972_wp, 2.469999484949992_wp, 11.588531516707247_wp, &
        & -5.3919406782065975_wp, -8.828225236097447_wp, -1.8511956303362331_wp, &
        & 0.053932789554226944_wp, -0.6984661433211052_wp, 2.2363769826073328_wp, &
        & 2.8098517758047485_wp, 1.0180649887411748_wp, -8.44948968029624_wp, &
        & 0.04409799851452023_wp, -0.3713427775917246_wp, -0.36808080239927804_wp, &
        & 1.5723632800887062_wp, 1.16194043465712_wp, -0.6072196126766212_wp, &
        & -1.9640269600895353_wp, -0.2724646171611139_wp, 0.008136674908219543_wp, &
        & 0.4073904998130501_wp, -1.1641770689806683_wp, -0.10080114536021494_wp, &
        & 2.0484912105018545_wp, -1.0063951751049374_wp ]
    integer, parameter :: mass_powers(9,3) = reshape([ &
        & 1, 2, 1, 1, 3, 2, 1, 2, 1, 2, 1, 1, 3, 1, 2, 2, 1, 1, 1, 1, 2, 1, &
        & 1, 1, 2, 2, 3 ], [9, 3])
    real(wp), parameter :: mass_coef(9) = [ &
        & 0.14002692935024527_wp, -0.6206888110294473_wp, 0.08835606486471206_wp, &
        & -0.2822831232907435_wp, 1.1886985756102955_wp, -0.0928108953742241_wp, &
        & 0.5021443946188321_wp, -2.2855142200542033_wp, 0.05116499623141802_wp ]
    integer, parameter :: perm(4,24) = reshape([ &
        & 1, 2, 3, 4, 1, 2, 4, 3, 1, 3, 4, 2, 1, 3, 2, 4, &
        & 1, 4, 3, 2, 1, 4, 2, 3, 2, 3, 4, 1, 2, 3, 1, 4, &
        & 2, 4, 1, 3, 2, 4, 3, 1, 2, 1, 4, 3, 2, 1, 3, 4, &
        & 3, 4, 1, 2, 3, 4, 2, 1, 3, 1, 2, 4, 3, 1, 4, 2, &
        & 3, 2, 1, 4, 3, 2, 4, 1, 4, 1, 2, 3, 4, 1, 3, 2, &
        & 4, 2, 3, 1, 4, 2, 1, 3, 4, 3, 2, 1, 4, 3, 1, 2 ], [4, 24])

    contains

    !> @brief Evaluate the released PS monomer in the OH, OH, HH distance basis in bohr.
    pure recursive function monomer( r ) result( v )
        real(wp), intent(in) :: r(3)
        real(wp)             :: v, basis(15,3), z(3), ex(2), m1, m2
        integer              :: i, j, k, l
        z(1:2)     = (r(:2)-reoh)/reoh
        z(3)       = max(-1._wp, min(1._wp, -(r(3)**2-r(1)**2-r(2)**2)/r(1)/r(2)/2))-ce
        basis(1,:) = 1
        do i=2, 15
            basis(i,:) = basis(i-1,:)*z
        enddo
        v = 0
        do i=2, 245
            j = powers(i,1); k = powers(i,2); l = powers(i,3)
            v = v+coef(i)*(basis(j,1)*basis(k,2)+basis(k,1)*basis(j,2))*basis(l,3)
        enddo
        m1 = 0; m2 = 0
        do i=1, 9
            j  = mass_powers(i,1); k = mass_powers(i,2); l = mass_powers(i,3)
            m1 = m1+mass_coef(i)*basis(j,1)*basis(k,2)*basis(l,3)
            m2 = m2+mass_coef(i)*basis(k,1)*basis(j,2)*basis(l,3)
        enddo
        ex = exp(-alpha*(r(:2)-roh))
        v = (v+inverse_mass*m1+inverse_mass*m2)*exp(-damping*sum((r(:2)-reoh)**2))+coef(1) +sum(deoh*ex*(ex-2))+phh1* &
            & exp(-phh2*r(3))+5.199999941396527e-05_wp/27.211_wp
    end function monomer

    !> @brief Symmetrize the four terminal distances in the release summation order.
    pure recursive function quartet( e, a, b, c, d ) result( v )
        real(wp), intent(in) :: e(4)
        integer, intent(in)  :: a, b, c, d
        real(wp)             :: v
        integer              :: i
        v = 0
        do i=1, 24
            v = v+e(perm(1,i))**a*e(perm(2,i))**b*e(perm(3,i))**c*e(perm(4,i))**d
        enddo
    end function quartet

    !> @brief Sum the bath interaction in the fitted order with its constant term retained.
    pure recursive function interaction( r, coeff, degree, limit ) result( v )
        real(wp), intent(in) :: r(:), coeff(:)
        integer, intent(in)  :: degree, limit
        integer              :: i, j, k, l, m, a, b, c, d, n, last, extra
        real(wp)             :: v, e(size(r)), factor, pair
        e    = exp(-r*length_scale)
        last = size(r); extra = merge(degree, 0, last == 9)
        v    = coeff(1); n = 0
        do i=0, degree
            do j=0, degree
                do k=j, j+extra
                    if( k > degree ) exit
                    if( last == 6 )then
                        pair = e(1)**i*e(2)**j+e(1)**j*e(2)**i
                    else
                        pair = e(1)**i*(e(2)**j*e(3)**k+e(3)**j*e(2)**k)
                    endif
                    do l=0, extra
                        do m=l, extra
                            factor = pair
                            ! LS2 deliberately reproduces the release's e6 in the second product.
                            if( last == 9 ) factor = pair*(e(4)**l*e(5)**m+e(5)**l*e(6)**m)
                            do a=0, degree
                                do b=a, degree
                                    do c=b, degree
                                        do d=c, degree
                                            if( i+j+merge(k, 0, last == 9)+l+m+a+b+c+d > limit ) exit
                                            if( n == size(coeff) )then
                                                v = v/wavenumbers
                                                return
                                            endif
                                            n = n+1
                                            if( n == 1 ) cycle
                                            v = v+coeff(n)*(factor*quartet(e(last-3:last), a, b, c, d))
                                        enddo
                                    enddo
                                enddo
                            enddo
                        enddo
                    enddo
                enddo
            enddo
        enddo
        v = v/wavenumbers
    end function interaction

    !> @brief Combine the ordered target, intermolecular fit and vibrating bath and map radial gradients.
    subroutine evaluate_collision( x, igrad, p, g, d, status, coeff, degree, limit, step, bath )
        use merit_status,   only: merit_status_t, status_invalid_input
        use merit_units,    only: bohr_to_angstrom, hartree_to_electronvolt, hartree_per_bohr_to_ev_per_angstrom
        use merit_geometry, only: ordered_pair_distances, ordered_pair_distance_jacobian, &
            & transform_internal_gradient_to_cartesian
        use merit_hoo_dint_fit, only: evaluate_dint
        real(wp), intent(in)  :: x(:,:), coeff(:), step
        integer, intent(in)   :: igrad, degree, limit, bath
        real(wp), intent(out) :: p(1), g(:,:,:), d(:,:,:,:)
        type(merit_status_t), optional, intent(out) :: status
        integer, parameter  :: target(3) = [1, 3, 2]
        real(wp), parameter :: c1        = 2.68872332572937_wp, c2 = 0.24007080495357513_wp, c3 = 0.4722617268562317_wp
        integer             :: first(12), last(12), n, m, i
        real(wp)            :: r(12), radial(12), jac(12,3*size(x, 1)), flat(3*size(x, 1)), xyz(size(x, 1),3)
        real(wp)            :: gt(1,3,3), dt(1,1,3,3), delta, ex, v, plus, minus, h
        type(merit_status_t) :: state
        g = 0; d = 0
        call evaluate_dint(x(target,:), igrad, p, gt, dt, state)
        if( present(status) ) status = state
        if( state%failed() ) return
        m = 3*bath
        if( bath == nitrogen )then
            n         = 7
            first(:7) = [1, 1, 2, 2, 3, 3, 4]
            last(:7)  = [4, 5, 4, 5, 4, 5, 5]
        else
            n     = 12
            first = [1, 1, 1, 2, 3, 2, 2, 3, 3, 4, 4, 5]
            last  = [4, 5, 6, 4, 4, 5, 6, 5, 6, 5, 6, 6]
        endif
        xyz = x/bohr_to_angstrom
        call ordered_pair_distances(xyz, first(:n), last(:n), r(:n))
        if( any(r(:n) <= 0) )then
            p = 0
            if( present(status) ) call status%set(status_invalid_input, 'Distinct positions required')
            return
        endif
        v = interaction(r(:m), coeff, degree, limit)
        if( bath == water )then
            v = v+monomer(r(10:12))
        else
            delta     = r(7)*length_scale-1.097679_wp
            ex        = exp(-(c1+c2*delta+c3*delta**2)*delta)
            v         = v+79845._wp*(1-ex)**2/wavenumbers
            radial(7) = (c1+2*c2*delta+3*c3*delta**2)*159690._wp*(1-ex)*ex*length_scale/wavenumbers
        endif
        p = p+v*hartree_to_electronvolt
        if( igrad == 0 ) return
        do i=1, merge(m, n, bath == nitrogen)
            h    = merge(step, 1.e-6_wp, i <= m)
            r(i) = r(i)+h
            if( i <= m )then
                plus  = interaction(r(:m), coeff, degree, limit)
                r(i)  = r(i)-2*h
                minus = interaction(r(:m), coeff, degree, limit)
            else
                plus  = monomer(r(10:12))
                r(i)  = r(i)-2*h
                minus = monomer(r(10:12))
            endif
            r(i)      = r(i)+h
            radial(i) = (plus-minus)/(2*h)
        enddo
        call ordered_pair_distance_jacobian(xyz, first(:n), last(:n), r(:n), jac(:n,:))
        call transform_internal_gradient_to_cartesian(radial(:n), jac(:n,:), flat)
        g(1,:,:)      = transpose(reshape(flat, [3, size(x, 1)]))*hartree_per_bohr_to_ev_per_angstrom
        g(1,target,:) = g(1,target,:)+gt(1,:,:)
    end subroutine evaluate_collision
end module merit_hoo_collision
