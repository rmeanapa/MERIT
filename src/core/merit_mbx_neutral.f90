module merit_mbx_neutral
    use merit_kinds,              only: wp
    use merit_units,              only: electronvolt_to_kilocalorie_per_mole
    use merit_dispersion,         only: tang_toennies_damping
    use merit_mbx_ion_long_range, only: h_charges, upper_gamma, ion_parameters
    use merit_ps_water_monomer,   only: water_energy => evaluate
    implicit none
    private
    public :: long_range, evaluate_dimer, water_fit, water, carbon_dioxide, methane, ammonia
    integer, parameter :: water = 1, carbon_dioxide=2, methane=3, ammonia=4
    abstract interface
        !> @brief Return a one-body or two-body fitted energy in kcal/mol.
        function polynomial( xyz ) result(e)
            import wp
            real(wp), intent(in) :: xyz(:,:)
            real(wp)             :: e
        end function polynomial
    end interface

    contains

    !> @brief Evaluate the flexible water monomer on the MBX wavenumber scale in kcal/mol.
    function water_fit( xyz ) result(e)
        real(wp), intent(in) :: xyz(:,:)
        real(wp)             :: p(1), g(1,3,3), d(1,1,3,3), water_xyz(3,3), e
        real(wp), parameter  :: scale = 100.0_wp*299792458.0_wp*6.62606957e-34_wp*6.02214129e23_wp/4184/ &
            0.00285914375100642899_wp
        water_xyz = transpose(xyz)
        call water_energy(water_xyz, 0, p, g, d)
        e = p(1)*electronvolt_to_kilocalorie_per_mole*scale
    end function water_fit

    !> @brief Compute gas-phase damped dispersion and relaxed induced-dipole electrostatics.
    function long_range( xyz, n1, species, c6, beta, ion ) result(e)
        real(wp), intent(in)          :: xyz(:,:), c6(4), beta(4)
        integer, intent(in)           :: n1, species(:)
        integer, intent(in), optional :: ion
        real(wp), parameter           :: gm               = 0.426706882_wp
        real(wp), parameter           :: coul             = (299792458.0_wp*1.602176565e-19_wp)**2*1.e3_wp*6.02214129e23_wp/4184
        real(wp), parameter           :: central_alpha(4) = [1.310_wp, 1.2046_wp, 1.3932677_wp, .9556_wp]
        real(wp), parameter           :: outer_alpha(4)   = [.294_wp, .6722_wp, .38978363_wp, .3624_wp]
        real(wp), parameter           :: outer_q(4)       = [0.0_wp, -.251371_wp, .13464325_wp, .2735_wp]
        real(wp)                      :: pos(3,11), pf(11), q(11), qh(2), field(30), mu(30), a(30,30)
        real(wp)                      :: e, disp, dr(3), r, t, s1, s2, scale, damp, value, factor
        integer                       :: group(11), n, ns, nd, first, last, m, sp, i, j, k, l, ii, jj, idx
        real(wp)                      :: ion_c6(2), ion_beta(2), ion_pol, charge
        n = size(xyz, 2); ns=n; nd=3*n
        if( present(ion) )then
            call ion_parameters(ion, ion_pol, ion_c6, ion_beta, charge)
            q(n) = charge; pf(n)=ion_pol; group(n)=3
        endif
        pos(:,1:n) = xyz
        do m=1, 2
            first = merge(1, n1+1, m==1); last=merge(n1, n, m==1); sp=species(m)
            if( present(ion) .and. m == 2 ) last=n-1
            group(first:last) = m
            pf(first)         = central_alpha(sp); pf(first+1:last)=outer_alpha(sp)
            q(first+1:last)   = outer_q(sp); q(first)=-(last-first)*outer_q(sp)
            if( sp == water )then
                ns              = ns+1; group(ns)=m; pf(ns)=pf(first)
                pos(:,ns)       = (1-gm)*xyz(:,first)+gm*(xyz(:,first+1)+xyz(:,last))/2
                qh              = h_charges(xyz(:,first+1)-xyz(:,first), xyz(:,last)-xyz(:,first))
                q(first+1:last) = qh+gm/(2*(1-gm))*sum(qh); q(ns)=-sum(qh)/(1-gm)
            endif
        enddo
        e = 0; disp=0; field=0; a=0
        do i=1, ns
            if( i <= n )then
                do k=3*i-2, 3*i
                    a(k,k) = 1/pf(i)
                enddo
            endif
            do j=i+1, ns
                dr    = pos(:,i)-pos(:,j); r=norm2(dr)
                scale = (pf(i)*pf(j))**(-1.0_wp/6)
                if( group(i) /= group(j) )then
                    t = .4_wp*(r*scale)**4; s1=(1-exp(-t))/r**3
                    e = e+q(i)*q(j)*((1-exp(-t))/r+.4_wp**.25_wp*scale*upper_gamma(t))
                    if( i <= n ) field(3*i-2:3*i)=field(3*i-2:3*i)+q(j)*s1*dr
                    if( j <= n ) field(3*j-2:3*j)=field(3*j-2:3*j)-q(i)*s1*dr
                    if( j <= n )then
                        if( present(ion) .and. j == n )then
                            idx  = merge(1, 2, i==1 .or. i==n1+1)
                            disp = disp-ion_c6(idx)*tang_toennies_damping(6, ion_beta(idx)*r)/r**6
                        else
                            idx  = 1+merge(0, 2, i==1)+merge(0, 1, j==n1+1)
                            disp = disp-c6(idx)*tang_toennies_damping(6, beta(idx)*r)/r**6
                        endif
                    endif
                endif
                if( j > n ) cycle
                damp = .055_wp
                if( group(i) == group(j) )then
                    if( species(group(i)) == water )then
                        if( i == 1 .or. i == n1+1 ) damp=.626_wp
                    else
                        damp = .3_wp
                    endif
                endif
                t = damp*(r*scale)**4; s1=(1-exp(-t))/r**3; s2=(3-(3+4*t)*exp(-t))/r**5
                do k=1, 3
                    do l=1, 3
                        ii = 3*i-3+k; jj=3*j-3+l; value=-s2*dr(k)*dr(l)
                        if( k == l ) value=value+s1
                        a(ii,jj) = value; a(jj,ii)=value
                    enddo
                enddo
            enddo
        enddo
        mu = field
        do k=1, nd-1
            do i=k+1, nd
                factor      = a(i,k)/a(k,k)
                a(i,k+1:nd) = a(i,k+1:nd)-factor*a(k,k+1:nd)
                mu(i)       = mu(i)-factor*mu(k)
            enddo
        enddo
        do k=nd, 1, -1
            mu(k) = (mu(k)-dot_product(a(k,k+1:nd), mu(k+1:nd)))/a(k,k)
        enddo
        e = disp+coul*(e-dot_product(mu, field)/2)
    end function long_range

    !> @brief Return total and frozen-monomer interaction energies and optional Cartesian derivatives.
    subroutine evaluate_dimer( x, igrad, p, g, d, interaction, n1, species, c6, beta, mon1, mon2, pair )
        real(wp), intent(in)            :: x(:,:), c6(4), beta(4)
        integer, intent(in)             :: igrad, n1, species(2)
        real(wp), intent(out)           :: p(:), g(:,:,:), d(:,:,:,:)
        real(wp), intent(out), optional :: interaction
        procedure(polynomial) :: mon1, mon2, pair
        real(wp), parameter :: h = 2.e-4_wp
        real(wp)            :: xyz(3,size(x, 1)), shift(3,size(x, 1)), components(2), e(4)
        integer             :: i, j, k
        integer, parameter  :: stencil(4) = [-2, -1, 1, 2]
        xyz = transpose(x); components=terms(xyz); p=sum(components); g=0; d=0
        if( present(interaction) ) interaction=components(2)
        if( igrad /= 1 ) return
        do i=1, size(x, 1)
            do j=1, 3
                shift = 0; shift(j,i)=h
                do k=1, 4
                    e(k) = sum(terms(xyz+stencil(k)*shift))
                enddo
                g(1,i,j) = (e(1)-8*e(2)+8*e(3)-e(4))/(12*h)
            enddo
        enddo

        contains

        !> @brief Separate the monomer deformation and intermolecular energy in eV.
        function terms( coords ) result(values)
            real(wp), intent(in) :: coords(:,:)
            real(wp)             :: values(2)
            values(1) = mon1(coords(:,:n1))+mon2(coords(:,n1+1:))
            values(2) = pair(coords)+long_range(coords, n1, species, c6, beta)
            values    = values/electronvolt_to_kilocalorie_per_mole
        end function terms
    end subroutine evaluate_dimer
end module merit_mbx_neutral
