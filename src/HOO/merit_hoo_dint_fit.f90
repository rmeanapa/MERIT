!> @brief Shared DiNT hydroperoxyl fit and radial difference stencil for isolated and colliding HO2.
module merit_hoo_dint_fit
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_dint
    real(wp), parameter :: wavenumbers = 219474.63067_wp
    ! Preserve the default-real rounding of the 343 released coefficients.
    real(wp), parameter :: target(343) = [ &
        & 2885756.0_wp, -51878704.0_wp, 391345440.0_wp, -1565117824.0_wp, &
        & 3485101824.0_wp, -4096488704.0_wp, 1990397184.0_wp, -51875020.0_wp, &
        & 1038949248.0_wp, -8485105664.0_wp, 36080418816.0_wp, -84240834560.0_wp, &
        & 102491586560.0_wp, -50838310912.0_wp, 391289760.0_wp, -8484890112.0_wp, &
        & 75671560192.0_wp, -353787576320.0_wp, 912405889024.0_wp, -1233830936576.0_wp, &
        & 686778744832.0_wp, -1564785408.0_wp, 36080308224.0_wp, -353818804224.0_wp, &
        & 1858845671424.0_wp, -5436257861632.0_wp, 8425218506752.0_wp, -5440821264384.0_wp, &
        & 3484120064.0_wp, -84246118400.0_wp, 912642080768.0_wp, -5437150724096.0_wp, &
        & 18086962921472.0_wp, -31987337265152.0_wp, 23653370560512.0_wp, -4095055104.0_wp, &
        & 102508716032.0_wp, -1234410799104.0_wp, 8427843092480.0_wp, -31990719971328.0_wp, &
        & 64041720479744.0_wp, -53603460972544.0_wp, 1989569024.0_wp, -50853871616.0_wp, &
        & 687248637952.0_wp, -5442966650880.0_wp, 23656438693888.0_wp, -53604463411200.0_wp, &
        & 51318823583744.0_wp, -62996276.0_wp, 1080106752.0_wp, -7745801728.0_wp, &
        & 29706156032.0_wp, -64086335488.0_wp, 73557458944.0_wp, -35038072832.0_wp, &
        & 1079988224.0_wp, -17755668480.0_wp, 123059535872.0_wp, -440433278976.0_wp, &
        & 827096432640.0_wp, -726320283648.0_wp, 193346109440.0_wp, -7743630848.0_wp, &
        & 123039129600.0_wp, -872914681856.0_wp, 3218662227968.0_wp, -6039384096768.0_wp, &
        & 4755381813248.0_wp, -494394572800.0_wp, 29690656768.0_wp, -440254562304.0_wp, &
        & 3218514116608.0_wp, -12802492203008.0_wp, 26210268610560.0_wp, -24222984306688.0_wp, &
        & 6366899470336.0_wp, -64032759808.0_wp, 826437730304.0_wp, -6039890034688.0_wp, &
        & 26218114056192.0_wp, -60039616266240.0_wp, 73872665739264.0_wp, -43788714115072.0_wp, &
        & 73467764736.0_wp, -725190311936.0_wp, 4758258581504.0_wp, -24248261279744.0_wp, &
        & 73906220171264.0_wp, -146617265029120.0_wp, 147371920982016.0_wp, -34979794944.0_wp, &
        & 192609943552.0_wp, -497486692352.0_wp, 6388237467648.0_wp, -43817361211392.0_wp, &
        & 147377642012672.0_wp, -207495842758656.0_wp, 580027776.0_wp, -9329047552.0_wp, &
        & 65750122496.0_wp, -262434603008.0_wp, 615681622016.0_wp, -790664839168.0_wp, &
        & 429903216640.0_wp, -9328528384.0_wp, 121061523456.0_wp, -706463465472.0_wp, &
        & 2256831512576.0_wp, -3948542164992.0_wp, 3357944053760.0_wp, -953040306176.0_wp, &
        & 65738141696.0_wp, -706312273920.0_wp, 3769605554176.0_wp, -10979892002816.0_wp, &
        & 15068485910528.0_wp, -1755317010432.0_wp, -10997827895296.0_wp, -262331383808.0_wp, &
        & 2255099789312.0_wp, -10976970670080.0_wp, 33056194822144.0_wp, -46219267145728.0_wp, &
        & -5179611545600.0_wp, 49801374728192.0_wp, 615276609536.0_wp, -3940707991552.0_wp, &
        & 15057882710016.0_wp, -46237424287744.0_wp, 43935590252544.0_wp, 76754932727808.0_wp, &
        & -106617244745728.0_wp, -789925265408.0_wp, 3342394720256.0_wp, -1741184040960.0_wp, &
        & -5115695071232.0_wp, 76671700959232.0_wp, -203949223182336.0_wp, 89767467286528.0_wp, &
        & 429391151104.0_wp, -941786202112.0_wp, -11002919780352.0_wp, 49748790738944.0_wp, &
        & -106568129445888.0_wp, 89788153593856.0_wp, 183612418818048.0_wp, -2840444928.0_wp, &
        & 42657996800.0_wp, -304382607360.0_wp, 1329893081088.0_wp, -3440430809088.0_wp, &
        & 4723703283712.0_wp, -2676487880704.0_wp, 42662715392.0_wp, -398917238784.0_wp, &
        & 1855415255040.0_wp, -6159583412224.0_wp, 13687770316800.0_wp, -17074695962624.0_wp, &
        & 9304596807680.0_wp, -304441032704.0_wp, 1855526141952.0_wp, -5309611900928.0_wp, &
        & 10451608928256.0_wp, -14242802565120.0_wp, -2895227650048.0_wp, 24388235689984.0_wp, &
        & 1330116165632.0_wp, -6156135170048.0_wp, 10447922135040.0_wp, -9790798430208.0_wp, &
        & 29881171705856.0_wp, -1240816287744.0_wp, -77854696013824.0_wp, -3440730701824.0_wp, &
        & 13660546138112.0_wp, -14207146786816.0_wp, 29898794074112.0_wp, -126835048316928.0_wp, &
        & 107700004323328.0_wp, -28551885619200.0_wp, 4723650330624.0_wp, -17008079929344.0_wp, &
        & -2976087015424.0_wp, -1269567062016.0_wp, 107723685363712.0_wp, -21279411273728.0_wp, &
        & -31002403536896.0_wp, -2676175667200.0_wp, 9251164520448.0_wp, 24436669415424.0_wp, &
        & -77848723324928.0_wp, -28491431018496.0_wp, -31079280934912.0_wp, -53585228333056.0_wp, &
        & 7758651904.0_wp, -108500131840.0_wp, 796458876928.0_wp, -3786954244096.0_wp, &
        & 10034981371904.0_wp, -12826289635328.0_wp, 6441317433344.0_wp, -108544483328.0_wp, &
        & 581610242048.0_wp, -1547406934016.0_wp, 8677643255808.0_wp, -29582122024960.0_wp, &
        & 39541167620096.0_wp, -23007802163200.0_wp, 797127933952.0_wp, -1551049031680.0_wp, &
        & -6375456899072.0_wp, 15419533426688.0_wp, 11675913682944.0_wp, -12027950006272.0_wp, &
        & -16238673657856.0_wp, -3790840791040.0_wp, 8688916496384.0_wp, 15393727971328.0_wp, &
        & -101171763085312.0_wp, 93015687299072.0_wp, -52250374307840.0_wp, 119279764635648.0_wp, &
        & 10046630002688.0_wp, -29565210591232.0_wp, 11689045000192.0_wp, 92974465679360.0_wp, &
        & -43108171513856.0_wp, -4891520532480.0_wp, 75772719005696.0_wp, -12843887886336.0_wp, &
        & 39437601865728.0_wp, -11976848703488.0_wp, -52256829341696.0_wp, -4894436098048.0_wp, &
        & -91876422057984.0_wp, -46038517809152.0_wp, 6451748667392.0_wp, -22904383209472.0_wp, &
        & -16248299585536.0_wp, 119300971036672.0_wp, 75759146237952.0_wp, -46122072539136.0_wp, &
        & -67965294739456.0_wp, -11212929024.0_wp, 144860168192.0_wp, -1093171806208.0_wp, &
        & 5409505542144.0_wp, -12685393526784.0_wp, 9538003533824.0_wp, 388678680576.0_wp, &
        & 144985374720.0_wp, -104935809024.0_wp, -2236229615616.0_wp, -3779133964288.0_wp, &
        & 24396758515712.0_wp, 11706808926208.0_wp, -31999337168896.0_wp, -1095109640192.0_wp, &
        & -2225878335488.0_wp, 25855692636160.0_wp, -18968179900416.0_wp, -105577040576512.0_wp, &
        & 54621317890048.0_wp, 7360365461504.0_wp, 5421429948416.0_wp, -3824195993600.0_wp, &
        & -18923665752064.0_wp, 90846032560128.0_wp, 36945325457408.0_wp, -73394204704768.0_wp, &
        & 26373164892160.0_wp, -12723634044928.0_wp, 24456661565440.0_wp, -105632891928576.0_wp, &
        & 36944469819392.0_wp, -53544652636160.0_wp, -12525907214336.0_wp, 55289768312832.0_wp, &
        & 9598936285184.0_wp, 11733525594112.0_wp, 54674627493888.0_wp, -73343529123840.0_wp, &
        & -12527165505536.0_wp, 3307742167040.0_wp, 27559779631104.0_wp, 351235964928.0_wp, &
        & -32082006900736.0_wp, 7241072640000.0_wp, 26380263751680.0_wp, 55256968855552.0_wp, &
        & 27504823762944.0_wp, 11335972683776.0_wp, 6728522752.0_wp, -78845796352.0_wp, &
        & 600918327296.0_wp, -2872782094336.0_wp, 3918911504384.0_wp, 7991960535040.0_wp, &
        & -13955126788096.0_wp, -78965669888.0_wp, -398078279680.0_wp, 4072253423616.0_wp, &
        & -3555893444608.0_wp, 7779565174784.0_wp, -107167243829248.0_wp, 118019292397568.0_wp, &
        & 602771685376.0_wp, 4063511183360.0_wp, -25045248245760.0_wp, 9382231277568.0_wp, &
        & 124218263994368.0_wp, 43802693730304.0_wp, -82802414452736.0_wp, -2884434657280.0_wp, &
        & -3517810475008.0_wp, 9396945944576.0_wp, -103323399094272.0_wp, 4180202487808.0_wp, &
        & -117544832729088.0_wp, -125451901075456.0_wp, 3957361737728.0_wp, 7709797122048.0_wp, &
        & 124148697268224.0_wp, 4172806356992.0_wp, 57004873744384.0_wp, 46555058929664.0_wp, &
        & 25299339182080.0_wp, 7930029015040.0_wp, -107139292987392.0_wp, 43884281331712.0_wp, &
        & -117507838967808.0_wp, 46547010060288.0_wp, 84835175497728.0_wp, 63054742028288.0_wp, &
        & -13917458792448.0_wp, 118058106486784.0_wp, -82806835249152.0_wp, -125444527489024.0_wp, &
        & 25269756755968.0_wp, 63024236855296.0_wp, 46066682560512.0_wp ]

    contains

    !> @brief Assemble the HO2 energy and optional noble gas contribution using the original length scales.
    subroutine evaluate_dint( x, igrad, p, g, d, status, helium, exp6 )
        use merit_status,   only: merit_status_t, status_invalid_input, status_derivative_unavailable
        use merit_units,    only: bohr_to_angstrom, hartree_to_electronvolt, hartree_per_bohr_to_ev_per_angstrom
        use merit_geometry, only: ordered_pair_distances, ordered_pair_distance_jacobian, &
            & transform_internal_gradient_to_cartesian
        real(wp), intent(in)  :: x(:,:)
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: p(1), g(:,:,:), d(:,:,:,:)
        type(merit_status_t), optional, intent(out) :: status
        real(wp), optional, intent(in) :: helium(:), exp6(8)
        real(wp), parameter            :: fit_length = 0.529177249_wp, fit_wavenumbers = 219474.63067_wp
        real(wp)                       :: distance, repulsion, attraction, denominator
        integer                        :: i, k
        integer, parameter             :: first(6) = [2, 3, 1, 2, 4, 3], last(6) = [3, 1, 2, 1, 1, 1]
        integer                        :: n, shift, a(6), b(6)
        real(wp)                       :: xyz(size(x, 1),3), r(6), jac(6,3*size(x, 1)), flat(3*size(x, 1)), radial(6), value
        if( present(status) ) call status%clear()
        p = 0; g = 0; d = 0
        if( igrad < 0 .or. igrad > 1 )then
            if( present(status) ) call status%set(status_derivative_unavailable, 'DiNT supports energy and gradient')
            return
        endif
        shift = merge(1, 0, present(helium) .or. present(exp6))
        n     = 3+3*shift
        a     = first; b = last
        a(:3) = a(:3)+shift; b(:3) = b(:3)+shift
        xyz   = x/bohr_to_angstrom
        call ordered_pair_distances(xyz, a(:n), b(:n), r(:n))
        if( any(r(:n) <= 0) )then
            if( present(status) ) call status%set(status_invalid_input, 'DiNT requires distinct atoms')
            return
        endif
        call contribution(r(:3), target, igrad, p(1), radial(:3))
        if( present(helium) )then
            call contribution(r(4:6), helium, igrad, value, radial(4:6))
            p(1) = p(1)+value
        elseif( present(exp6) )then
            do i = 4, 6
                k           = merge(1, 5, i == 4)
                distance    = r(i)*fit_length
                repulsion   = 10._wp**exp6(k)*exp(-distance/exp6(k+1))
                denominator = distance**6+exp6(k+3)**6
                attraction  = exp6(k+2)**6/denominator
                p(1)        = p(1)+(repulsion-attraction)/fit_wavenumbers
                radial(i)   = (-repulsion/exp6(k+1)+6*attraction*distance**5/denominator)*fit_length/fit_wavenumbers
            enddo
        endif
        p = p*hartree_to_electronvolt
        if( igrad == 0 ) return
        call ordered_pair_distance_jacobian(xyz, a(:n), b(:n), r(:n), jac(:n,:))
        call transform_internal_gradient_to_cartesian(radial(:n), jac(:n,:), flat)
        g(1,:,:) = transpose(reshape(flat, [3, size(x, 1)]))*hartree_per_bohr_to_ev_per_angstrom
    end subroutine evaluate_dint

    !> @brief Difference the isolated fit in angstrom and the collision contribution in bohr.
    pure subroutine contribution( r, coeff, igrad, value, slope )
        real(wp), intent(in)  :: r(3), coeff(:)
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: value, slope(3)
        real(wp), parameter   :: h = 0.0001_wp
        real(wp)              :: q(3), scale, plus, minus
        integer               :: i
        scale = merge(0.52917706_wp, 1.0_wp, size(coeff) == size(target))
        q     = r*scale
        value = polynomial(q, coeff)/wavenumbers
        slope = 0
        if( igrad == 0 ) return
        do i=1, 3
            q(i)     = q(i)+h
            plus     = polynomial(q, coeff)
            q(i)     = q(i)-2*h
            minus    = polynomial(q, coeff)
            q(i)     = q(i)+h
            slope(i) = (plus-minus)/(2*h)/wavenumbers*scale
        enddo
    end subroutine contribution

    !> @brief Evaluate the ordered target or LS expansion, pairing oxygen powers only for LS2.
    pure function polynomial( q, coeff ) result( value )
        real(wp), intent(in) :: q(3), coeff(:)
        real(wp)             :: value, t(3), term
        integer              :: degree, i, j, k, n
        logical              :: symmetric
        symmetric = size(coeff) == 40
        degree    = merge(6, 3, size(coeff) == size(target))
        t         = exp(-q*merge(1.0_wp, 0.529177249_wp, degree == 6))
        n         = 0; value = 0
        do i=0, degree
            do j=0, degree
                do k=merge(j, 0, symmetric), degree
                    n    = n+1
                    term = t(1)**i*t(2)**j*t(3)**k
                    if( symmetric .and. n > 1 ) term = t(1)**i*(t(2)**j*t(3)**k+t(3)**j*t(2)**k)
                    value = value+coeff(n)*term
                enddo
            enddo
        enddo
    end function polynomial
end module merit_hoo_dint_fit
