! MBX 0e01b75b: gas-phase ion-water dispersion and polarizable electrostatics.
module merit_mbx_ion_long_range
    use merit_dispersion, only: tang_toennies_damping
    use merit_kinds,      only: wp
    implicit none
    private
    public :: long_range, h_charges, upper_gamma, ion_parameters
    integer, parameter :: idxd0(84) = [ &
        1, 1, 1, 2, &
        1, 1, 1, 2, &
        2, 3, 1, 1, &
        1, 1, 2, 2, &
        2, 3, 3, 4, &
        1, 1, 1, 1, &
        1, 2, 2, 2, &
        2, 3, 3, 3, &
        4, 4, 5, 1, &
        1, 1, 1, 1, &
        1, 2, 2, 2, &
        2, 2, 3, 3, &
        3, 3, 4, 4, &
        4, 5, 5, 6, &
        1, 1, 1, 1, &
        1, 1, 1, 2, &
        2, 2, 2, 2, &
        2, 3, 3, 3, &
        3, 3, 4, 4, &
        4, 4, 5, 5, &
        5, 6, 6, 7 ]
    integer, parameter :: idxd1(84) = [ &
        1, 1, 2, 1, &
        1, 2, 3, 1, &
        2, 1, 1, 2, &
        3, 4, 1, 2, &
        3, 1, 2, 1, &
        1, 2, 3, 4, &
        5, 1, 2, 3, &
        4, 1, 2, 3, &
        1, 2, 1, 1, &
        2, 3, 4, 5, &
        6, 1, 2, 3, &
        4, 5, 1, 2, &
        3, 4, 1, 2, &
        3, 1, 2, 1, &
        1, 2, 3, 4, &
        5, 6, 7, 1, &
        2, 3, 4, 5, &
        6, 1, 2, 3, &
        4, 5, 1, 2, &
        3, 4, 1, 2, &
        3, 1, 2, 1 ]
    integer, parameter :: idxd2(84) = [ &
        1, 2, 1, 1, &
        3, 2, 1, 2, &
        1, 1, 4, 3, &
        2, 1, 3, 2, &
        1, 2, 1, 1, &
        5, 4, 3, 2, &
        1, 4, 3, 2, &
        1, 3, 2, 1, &
        2, 1, 1, 6, &
        5, 4, 3, 2, &
        1, 5, 4, 3, &
        2, 1, 4, 3, &
        2, 1, 3, 2, &
        1, 2, 1, 1, &
        7, 6, 5, 4, &
        3, 2, 1, 6, &
        5, 4, 3, 2, &
        1, 5, 4, 3, &
        2, 1, 4, 3, &
        2, 1, 3, 2, &
        1, 2, 1, 1 ]
    real(wp), parameter :: coefd(84) = [ &
        -2.1689686086730e-03_wp, 1.4910379754728e-02_wp, 5.3546078430060e-02_wp, -7.4055995388666e-02_wp, &
        -3.7764333017616e-03_wp, 1.4089887256484e-01_wp, -6.2584207687264e-02_wp, -1.1260393113022e-01_wp, &
        -5.7824159269319e-02_wp, 1.4360743650655e-02_wp, -1.5469680141070e-02_wp, -1.3036350092795e-02_wp, &
        2.7515837781556e-02_wp, 1.4098478875076e-01_wp, -2.7663168397781e-02_wp, -5.2378176254797e-03_wp, &
        -1.0237198381792e-02_wp, 8.9571999265473e-02_wp, 7.2920263098603e-03_wp, -2.6873260551686e-01_wp, &
        2.0220870325864e-02_wp, -7.0764766270927e-02_wp, 1.2140640273760e-01_wp, 2.0978491966341e-02_wp, &
        -1.9443840512668e-01_wp, 4.0826835370618e-02_wp, -4.5365190474650e-02_wp, 6.2779900072132e-02_wp, &
        -1.3194351021000e-01_wp, -1.4673032718563e-01_wp, 1.1894031277247e-01_wp, -6.4952851564679e-03_wp, &
        8.8503610374493e-02_wp, 1.4899437409291e-01_wp, 1.3962841511565e-01_wp, -2.6459446720450e-02_wp, &
        -5.0128914532773e-02_wp, 1.8329676428116e-01_wp, -1.5559089125095e-01_wp, -4.0176879767592e-02_wp, &
        3.6192059996636e-01_wp, 1.0202887240343e-01_wp, 1.9318668580051e-01_wp, -4.3435977107932e-01_wp, &
        -4.2080828803311e-02_wp, 1.9144626027273e-01_wp, -1.7851138969948e-01_wp, 1.0524533875070e-01_wp, &
        -1.7954071602185e-02_wp, 5.2022455612120e-02_wp, -2.8891891146828e-01_wp, -4.7452036576319e-02_wp, &
        -1.0939400546289e-01_wp, 3.5916564473568e-01_wp, -2.0162789820172e-01_wp, -3.5838629543696e-01_wp, &
        5.6706523551202e-03_wp, 1.3849337488211e-01_wp, -4.1733982195604e-01_wp, 4.1641570764241e-01_wp, &
        -1.2243429796296e-01_wp, 4.7141730971228e-02_wp, -1.8224510249551e-01_wp, -1.8880981556620e-01_wp, &
        -3.1992359561800e-01_wp, -1.8567550546587e-01_wp, 6.1850530431280e-01_wp, -6.1142756235141e-02_wp, &
        -1.6996135584933e-01_wp, 5.4252879499871e-01_wp, 6.6128603899427e-01_wp, 1.2107016404639e-02_wp, &
        -1.9633639729189e-01_wp, 2.7652059420824e-03_wp, -2.2684111109778e-01_wp, -4.7924491598635e-01_wp, &
        2.4287790137314e-01_wp, -1.4296023329441e-01_wp, 8.9664665907006e-02_wp, -1.4003228575602e-01_wp, &
        -1.3321543452254e-01_wp, -1.8340983193745e-01_wp, 2.3426707273520e-01_wp, 1.5141050914514e-01_wp ]

    contains

    !> @brief Geometry-dependent water H charges in electron charge units before M-site redistribution.
    pure function h_charges( u, v ) result(q)
        real(wp), intent(in) :: u(3), v(3)
        real(wp)             :: q(2), r, s, c, x, y, z, fac, pc
        integer              :: i, j, k, l
        r   = norm2(u)
        s   = norm2(v)
        c   = dot_product(u, v)/(r*s)
        x   = r/0.958649_wp-1
        y   = s/0.958649_wp-1
        z   = c+0.24780227221366464506_wp
        fac = exp(-((r-0.958649_wp)**2+(s-0.958649_wp)**2))
        pc  = 0.52917721067_wp*0.2999_wp*(r**(-0.6932_wp)+s**(-0.6932_wp))* (1.0099_wp-0.1801_wp*c+0.0892_wp*(3*c*c- &
            & 1)/2)
        q = 0
        do i=2, 84
            j = idxd0(i)-1
            k = idxd1(i)-1
            l = idxd2(i)-1
            q = q+coefd(i)*z**l*[x**j*y**k, x**k*y**j]
        enddo
        q = q*fac+coefd(1)+pc
    end function

    !> @brief Upper incomplete gamma at shape 3/4 in the Thole potential.
    pure function upper_gamma( x ) result(val)
        real(wp), intent(in) :: x
        real(wp), parameter  :: a = 0.75_wp
        real(wp)             :: val, t, s, b, c, d, h, an
        integer              :: i
        if( x < 1.75_wp )then
            t = 1/a
            s = t
            do i=1, 100
                t = t*x/(a+i)
                s = s+t
                if( abs(t) < epsilon(t)*s ) exit
            enddo
            val = gamma(a)-x**a*exp(-x)*s
        else
            b = x+1-a
            c = 1.e200_wp
            d = 1/b
            h = d
            do i=1, 100
                an = -i*(i-a)
                b  = b+2
                d  = 1/(an*d+b)
                c  = b+an/c
                t  = d*c
                h  = h*t
                if( abs(t-1) < 2*epsilon(t) ) exit
            enddo
            val = x**a*exp(-x)*h
        endif
    end function

    !> @brief Read the embedded MBX ion polarizability, dispersion coefficients and charge.
    pure subroutine ion_parameters( ion, pol, c6, beta, ion_charge )
        integer, intent(in)   :: ion
        real(wp), intent(out) :: pol, c6(2), beta(2), ion_charge
        ion_charge = -1.0_wp
        select case(ion)
        case(9)
            pol  = 2.4669_wp
            c6   = [348.864_wp, 128.678_wp]
            beta = [3.57999_wp, 2.70536_wp]
        case(17)
            pol  = 5.3602_wp
            c6   = [746.199_wp, 306.890_wp]
            beta = [3.27293_wp, 2.79252_wp]
        case(35)
            pol  = 7.1668_wp
            c6   = [942.65_wp, 394.168_wp]
            beta = [3.05463_wp, 2.81519_wp]
        case(53)
            pol  = 10.1184_wp
            c6   = [1294.68_wp, 568.1559999999999_wp]
            beta = [2.72259_wp, 2.80139_wp]
        case(3)
            ion_charge = 1.0_wp
            pol        = 0.0285_wp
            c6         = [43.147_wp, 18.7122_wp]
            beta       = [4.02333_wp, 4.00663_wp]
        case(11)
            ion_charge = 1.0_wp
            pol        = 0.1476_wp
            c6         = [176.255_wp, 85.7869_wp]
            beta       = [3.76953_wp, 3.82255_wp]
        case(19)
            ion_charge = 1.0_wp
            pol        = 0.8184_wp
            c6         = [409.583_wp, 218.192_wp]
            beta       = [3.40125_wp, 3.32139_wp]
        case(37)
            ion_charge = 1.0_wp
            pol        = 1.3614_wp
            c6         = [531.804_wp, 286.131_wp]
            beta       = [3.23653_wp, 3.31364_wp]
        case(55)
            ion_charge = 1.0_wp
            pol        = 2.3660_wp
            c6         = [704.540_wp, 384.567_wp]
            beta       = [3.02864_wp, 3.27153_wp]
        case default
            pol = 0; c6 = 0; beta = 0; ion_charge = 0
        end select
    end subroutine ion_parameters

    !> @brief Return dispersion and electrostatic energies in kcal/mol for O,H,H,X in angstrom.
    pure subroutine long_range( ion, xyz, disp, elec )
        integer, intent(in)   :: ion
        real(wp), intent(in)  :: xyz(3,4)
        real(wp), intent(out) :: disp, elec
        real(wp), parameter   :: gm = 0.426706882_wp, coul=(299792458.0_wp*1.602176565e-19_wp)**2*1.e3_wp*6.02214129e23_wp/4184
        real(wp)              :: pos(3,5), alpha(4), pf(5), q(5), qh(2), dvec(3), r, t, beta(2), c6(2), pol, ion_charge
        real(wp)              :: a(12,12), field(12), mu(12), scale, damp, s1, s2, val, fac
        integer               :: i, j, k, l, ii, jj
        call ion_parameters(ion, pol, c6, beta, ion_charge)
        if( pol <= 0 )then
            disp = 0; elec = 0
            return
        endif
        ! Sites 1:4 carry induced dipoles; site 5 is the water virtual charge site.
        pos(:,1:4) = xyz
        pos(:,5)   = (1-gm)*xyz(:,1)+gm*(xyz(:,2)+xyz(:,3))/2
        qh         = h_charges(xyz(:,2)-xyz(:,1), xyz(:,3)-xyz(:,1))
        q          = [0.0_wp, qh+gm/(2*(1-gm))*sum(qh), ion_charge, -sum(qh)/(1-gm)]
        alpha      = [1.310_wp, 0.294_wp, 0.294_wp, pol]
        pf         = [alpha, 1.310_wp]
        field      = 0
        elec       = 0
        disp       = 0
        a          = 0
        do i=1, 5
            if( i == 4 ) cycle
            dvec         = pos(:,i)-pos(:,4)
            r            = norm2(dvec)
            scale        = (pf(i)*pol)**(-1.0_wp/6)
            t            = 0.4_wp*(r*scale)**4
            s1           = (1-exp(-t))/r**3
            elec         = elec+q(i)*q(4)*((1-exp(-t))/r+0.4_wp**0.25_wp*scale*upper_gamma(t))
            field(10:12) = field(10:12)-q(i)*dvec*s1
            if( i < 4 )then
                field(3*i-2:3*i) = q(4)*dvec*s1
                k                = min(i, 2)
                disp             = disp-c6(k)*tang_toennies_damping(6, beta(k)*r)/r**6
            endif
        enddo
        ! Couple each pair of induced dipoles with the damped interaction tensor.
        do i=1, 4
            do k=3*i-2, 3*i
                a(k,k) = 1/alpha(i)
            enddo
            do j=i+1, 4
                dvec = pos(:,i)-pos(:,j)
                r    = norm2(dvec)
                damp = 0.055_wp
                if( i == 1 .and. j < 4 ) damp=0.626_wp
                t  = damp*r**4/(alpha(i)*alpha(j))**(2.0_wp/3)
                s1 = (1-exp(-t))/r**3
                s2 = (3-(3+4*t)*exp(-t))/r**5
                do k=1, 3
                    do l=1, 3
                        ii  = 3*i-3+k
                        jj  = 3*j-3+l
                        val = -s2*dvec(k)*dvec(l)
                        if( k == l ) val=val+s1
                        a(ii,jj) = val
                        a(jj,ii) = val
                    enddo
                enddo
            enddo
        enddo
        ! Eliminate the symmetric positive-definite inverse polarizability matrix.
        mu = field
        do k=1, 11
            do i=k+1, 12
                fac       = a(i,k)/a(k,k)
                a(i,k+1:) = a(i,k+1:)-fac*a(k,k+1:)
                mu(i)     = mu(i)-fac*mu(k)
            enddo
        enddo
        do k=12, 1, -1
            mu(k) = (mu(k)-dot_product(a(k,k+1:), mu(k+1:)))/a(k,k)
        enddo
        elec = coul*(elec-dot_product(mu, field)/2)
    end subroutine
end module
