! System:                        NO2
! Functional form:               Polynomial in exponential distances with two modified Morse terms
! Common name:                   DiNT NO2
! Reference:                     A. W. Jasper, C. M. Oana and D. G. Truhlar, DiNT, pot/no2.f (9b788fa2)
! Number of derivatives:         1
! Gradient method:               numerical
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded DiNT coefficients
! Notes:                         NO2 dissociation to NO + O only. Preserve oxygen order. Not valid for N + O2.

!> @brief Evaluate the ordered O,O,N dissociation fit with the published radial difference stencil.
module merit_no2_dint_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    ! The original uses default-real literals assigned to double precision.
    ! Preserve those rounded values and the model's internal length and energy scales.
    real(wp), parameter :: fit_angstrom = 0.52917706_wp, fit_wavenumbers = 219474.63067_wp
    real(wp), parameter :: coeff(343)   = [ &
        & -2575717.0_wp, 76179008.0_wp, -17810558.0_wp, -4423315968.0_wp, &
        & 11922997248.0_wp, 151499210752.0_wp, -534713827328.0_wp, 54735512.0_wp, &
        & -1621443840.0_wp, 1978304256.0_wp, 88841920512.0_wp, -571997224960.0_wp, &
        & -304648355840.0_wp, 3953007263744.0_wp, -461907680.0_wp, 13251483648.0_wp, &
        & -29873063936.0_wp, -559413067776.0_wp, 5474511486976.0_wp, -9324539674624.0_wp, &
        & -5530705199104.0_wp, 1929095296.0_wp, -51041873920.0_wp, 177959649280.0_wp, &
        & 824892850176.0_wp, -18278432899072.0_wp, 51439028142080.0_wp, -11723693096960.0_wp, &
        & -4050270720.0_wp, 85964398592.0_wp, -449658978304.0_wp, 3692737855488.0_wp, &
        & 14514357534720.0_wp, -83208725069824.0_wp, 33123509207040.0_wp, 3654443520.0_wp, &
        & -23393280000.0_wp, 371847954432.0_wp, -14585487687680.0_wp, 37611078942720.0_wp, &
        & -13067672879104.0_wp, 14048870531072.0_wp, -629947840.0_wp, -59909447680.0_wp, &
        & 85159305216.0_wp, 14932682735616.0_wp, -62084972806144.0_wp, 115390873075712.0_wp, &
        & -111818534027264.0_wp, 54732180.0_wp, -1621260032.0_wp, 1976973056.0_wp, &
        & 88845869056.0_wp, -572221227008.0_wp, -303035219968.0_wp, 3951303852032.0_wp, &
        & -1130466688.0_wp, 32706416640.0_wp, -124986204160.0_wp, -662589014016.0_wp, &
        & 6890134175744.0_wp, 2201539575808.0_wp, -27121860739072.0_wp, 9058669568.0_wp, &
        & -232130625536.0_wp, 1234460999680.0_wp, 543351799808.0_wp, -36957048537088.0_wp, &
        & 21496414076928.0_wp, 44648680652800.0_wp, -34915389440.0_wp, 623353987072.0_wp, &
        & -4069108219904.0_wp, 8972009472000.0_wp, 92410801553408.0_wp, -148387244539904.0_wp, &
        & -52394700308480.0_wp, 62846705664.0_wp, 132395704320.0_wp, -183305437184.0_wp, &
        & -30611133693952.0_wp, -116331982618624.0_wp, 312075377180672.0_wp, 81613346045952.0_wp, &
        & -34598871040.0_wp, -3489083686912.0_wp, 26758483017728.0_wp, 37334238101504.0_wp, &
        & 46844075835392.0_wp, -220848023666688.0_wp, 50184541175808.0_wp, -17769750528.0_wp, &
        & 4436922466304.0_wp, -39331527917568.0_wp, -17786082426880.0_wp, 77659258224640.0_wp, &
        & -120554069688320.0_wp, 235023596781568.0_wp, -461837920.0_wp, 13247194112.0_wp, &
        & -29835370496.0_wp, -559349235712.0_wp, 5475833741312.0_wp, -9341829644288.0_wp, &
        & -5515477254144.0_wp, 9058351104.0_wp, -232092729344.0_wp, 1234014437376.0_wp, &
        & 542023876608.0_wp, -36951503667200.0_wp, 21593424134144.0_wp, 44586709811200.0_wp, &
        & -71762042880.0_wp, 1359313240064.0_wp, -11016016494592.0_wp, 20992583794688.0_wp, &
        & 94332589703168.0_wp, 17123159048192.0_wp, 42781678501888.0_wp, 284969926656.0_wp, &
        & -1977952763904.0_wp, 36749296271360.0_wp, -90987657428992.0_wp, -37967259238400.0_wp, &
        & -117977399689216.0_wp, -81249842495488.0_wp, -573209509888.0_wp, -8652807208960.0_wp, &
        & -23494750371840.0_wp, 178053724504064.0_wp, -105800680865792.0_wp, 133567149506560.0_wp, &
        & -254261476720640.0_wp, 516638441472.0_wp, 33865225732096.0_wp, -169847098966016.0_wp, &
        & -97140005142528.0_wp, -3623460536320.0_wp, -108306685231104.0_wp, -267310677884928.0_wp, &
        & -132205412352.0_wp, -32584140587008.0_wp, 314556190556160.0_wp, -210691029991424.0_wp, &
        & 89246928994304.0_wp, 1644777046016.0_wp, -40801199456256.0_wp, 1928517120.0_wp, &
        & -51002023936.0_wp, 177493311488.0_wp, 824993841152.0_wp, -18278198018048.0_wp, &
        & 51510956261376.0_wp, -11796179058688.0_wp, -34914955264.0_wp, 623026634752.0_wp, &
        & -4063532679168.0_wp, 8973506838528.0_wp, 92277171027968.0_wp, -148660360839168.0_wp, &
        & -52201611329536.0_wp, 284995158016.0_wp, -1977609879552.0_wp, 36729000034304.0_wp, &
        & -90910121525248.0_wp, -37751839784960.0_wp, -117531880718336.0_wp, -81522438701056.0_wp, &
        & -1169603035136.0_wp, -8313955680256.0_wp, -136170981818368.0_wp, 6963006013440.0_wp, &
        & -69333711585280.0_wp, 277032554463232.0_wp, 279952377249792.0_wp, 2003748257792.0_wp, &
        & 62254707900416.0_wp, 222919405862912.0_wp, 113734223659008.0_wp, -45324613713920.0_wp, &
        & 293866192240640.0_wp, 66965678850048.0_wp, -325877006336.0_wp, -101831007010816.0_wp, &
        & 137344841678848.0_wp, 252871434043392.0_wp, 83934272552960.0_wp, 39653755322368.0_wp, &
        & -97788805251072.0_wp, -1798385434624.0_wp, 12525507706880.0_wp, -562363723939840.0_wp, &
        & 225787722596352.0_wp, 176362144923648.0_wp, 28777054732288.0_wp, -50895622504448.0_wp, &
        & -4047909376.0_wp, 85784010752.0_wp, -446992744448.0_wp, 3684967645184.0_wp, &
        & 14516244971520.0_wp, -83377378033664.0_wp, 33331345358848.0_wp, 62857498624.0_wp, &
        & 133403205632.0_wp, -208607215616.0_wp, -30550205136896.0_wp, -115880188968960.0_wp, &
        & 311989310062592.0_wp, 81663761580032.0_wp, -573416407040.0_wp, -8650454204416.0_wp, &
        & -23435476467712.0_wp, 177641541861376.0_wp, -106176716996608.0_wp, 133533125312512.0_wp, &
        & -254364539158528.0_wp, 2004091535360.0_wp, 62246038274048.0_wp, 222937525256192.0_wp, &
        & 114012280848384.0_wp, -45835857428480.0_wp, 293629801267200.0_wp, 67071773769728.0_wp, &
        & 5659151564800.0_wp, -208048148709376.0_wp, -481612366086144.0_wp, -433593188876288.0_wp, &
        & -226548636450816.0_wp, 134071288070144.0_wp, -10270205280256.0_wp, -43194452541440.0_wp, &
        & 167194285572096.0_wp, 54813836443648.0_wp, -166942241456128.0_wp, -160219460009984.0_wp, &
        & -52526099464192.0_wp, -95187195920384.0_wp, 62042593558528.0_wp, 228031205474304.0_wp, &
        & 33220143874048.0_wp, 102279948533760.0_wp, -22992738320384.0_wp, -55479153721344.0_wp, &
        & -70000006135808.0_wp, 3649700352.0_wp, -22998261760.0_wp, 364953567232.0_wp, &
        & -14550808133632.0_wp, 37541709348864.0_wp, -12742241026048.0_wp, 13656178819072.0_wp, &
        & -34644922368.0_wp, -3490227159040.0_wp, 26806952394752.0_wp, 37100279824384.0_wp, &
        & 46542081753088.0_wp, -220548315480064.0_wp, 49818026115072.0_wp, 517177573376.0_wp, &
        & 33854037426176.0_wp, -169865050587136.0_wp, -96600357601280.0_wp, -3666028527616.0_wp, &
        & -107937200603136.0_wp, -267255782834176.0_wp, -326631161856.0_wp, -101818717700096.0_wp, &
        & 137193829957632.0_wp, 253388272959488.0_wp, 83654562807808.0_wp, 39764237484032.0_wp, &
        & -97539915251712.0_wp, -43193856950272.0_wp, 167245506412544.0_wp, 54521078218752.0_wp, &
        & -166915767009280.0_wp, -160290075312128.0_wp, -52409321652224.0_wp, -95048800665600.0_wp, &
        & 219685547147264.0_wp, -37582821916672.0_wp, 313610190454784.0_wp, -130229674704896.0_wp, &
        & -190633633382400.0_wp, -122988217237504.0_wp, -102163304939520.0_wp, -306926248263680.0_wp, &
        & -227037155426304.0_wp, 282085499600896.0_wp, 23684613931008.0_wp, -101101869203456.0_wp, &
        & -93109371273216.0_wp, -68428522061824.0_wp, -626205824.0_wp, -60243644416.0_wp, &
        & 91698118656.0_wp, 14890058121216.0_wp, -61957281415168.0_wp, 115017529688064.0_wp, &
        & -111387703508992.0_wp, -17716645888.0_wp, 4437155250176.0_wp, -39364746805248.0_wp, &
        & -17559058382848.0_wp, 77532950953984.0_wp, -120355561668608.0_wp, 234757443026944.0_wp, &
        & -132687011840.0_wp, -32572998418432.0_wp, 314521730154496.0_wp, -210923662868480.0_wp, &
        & 89139529646080.0_wp, 1918125867008.0_wp, -40775102496768.0_wp, -1797461508096.0_wp, &
        & 12520452521984.0_wp, -562270778163200.0_wp, 225676489654272.0_wp, 176155869052928.0_wp, &
        & 28933177212928.0_wp, -50709043085312.0_wp, 62040227971072.0_wp, 228004647141376.0_wp, &
        & 33249694842880.0_wp, 102154564009984.0_wp, -23034276610048.0_wp, -55338833281024.0_wp, &
        & -69866786652160.0_wp, -306928093757440.0_wp, -226987914297344.0_wp, 282249983426560.0_wp, &
        & 23678601396224.0_wp, -101079480008704.0_wp, -93052873998336.0_wp, -68385647886336.0_wp, &
        & 432118706470912.0_wp, -362020981440512.0_wp, 245497126191104.0_wp, 36628462567424.0_wp, &
        & -73996330598400.0_wp, -70029534035968.0_wp, -45340954722304.0_wp ]

    contains

    !> @brief Transform the two NO and one OO distance derivatives to Cartesian eV per angstrom.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_geometry, only: ordered_pair_distances, ordered_pair_distance_jacobian, &
            & transform_internal_gradient_to_cartesian
        use merit_units,  only: bohr_to_angstrom, hartree_to_electronvolt, hartree_per_bohr_to_ev_per_angstrom
        use merit_status, only: merit_status_t, status_invalid_input, status_derivative_unavailable
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(3,3)
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        type(merit_status_t), optional, intent(out) :: status
        integer, parameter  :: first(3) = [1, 3, 2], last(3) = [3, 2, 1]
        real(wp), parameter :: step     = 1.e-4_wp
        real(wp)            :: xyz(3,3), r(3), q(3), jac(3,9), radial(3), flat(9), plus, minus
        integer             :: i
        if( present(status) ) call status%clear()
        p = 0; g = 0; d = 0
        if( igrad < 0 .or. igrad > 1 )then
            if( present(status) ) call status%set(status_derivative_unavailable, 'DiNT NO2 provides energy and gradient')
            return
        endif
        xyz = x/bohr_to_angstrom
        call ordered_pair_distances(xyz, first, last, r)
        if( any(r <= 0) )then
            if( present(status) ) call status%set(status_invalid_input, 'Distinct NO2 positions required')
            return
        endif
        q    = r*fit_angstrom
        p(1) = energy(q)/fit_wavenumbers*hartree_to_electronvolt
        if( igrad == 0 ) return
        do i=1, 3
            q(i)      = q(i)+step
            plus      = energy(q)
            q(i)      = q(i)-2*step
            minus     = energy(q)
            q(i)      = q(i)+step
            radial(i) = (plus-minus)/(2*step)/fit_wavenumbers*fit_angstrom
        enddo
        call ordered_pair_distance_jacobian(xyz, first, last, r, jac)
        call transform_internal_gradient_to_cartesian(radial, jac, flat)
        g(1,:,:) = transpose(reshape(flat, [3, 3]))*hartree_per_bohr_to_ev_per_angstrom
    end subroutine evaluate

    !> @brief Evaluate the modified NO Morse curve in inverse centimeters.
    pure elemental function morse( r ) result( value )
        real(wp), intent(in) :: r
        real(wp), parameter  :: a = 2.7898495197296143_wp, b = 0.3673207759857178_wp, c = 0.24997711181640625_wp
        real(wp)             :: delta, value
        delta = r-1.1508_wp
        value = 53372._wp*(1-exp(-(a+b*delta+c*delta**2)*delta))**2-53372._wp
    end function morse

    !> @brief Sum the sixth-degree tensor polynomial in the release order to limit cancellation differences.
    pure function energy( r ) result( value )
        real(wp), intent(in) :: r(3)
        real(wp)             :: value, t(3), term, pair
        integer              :: i, j, k, n
        t     = exp(-r)
        value = 0; n = 0
        do i=0, 6
            do j=0, 6
                pair = t(1)**i*t(2)**j
                do k=0, 6
                    n     = n+1
                    term  = pair*t(3)**k
                    value = value+coeff(n)*term
                enddo
            enddo
        enddo
        value = value+sum(morse(r(:2)))-2*morse(1.19369055_wp)
    end function energy
end module merit_no2_dint_pes

!> @brief Expose the ordered DiNT NO2 evaluator to Python.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,        only: wp
    use merit_no2_dint_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
