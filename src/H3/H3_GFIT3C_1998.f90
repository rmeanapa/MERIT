! System:                        H3
! Functional form:               Aguado-Paniagua many-body polynomial
! Common name:                   GFIT3C ground-state H3
! Reference:                     A. Aguado, C. Tablero and M. Paniagua, GFIT3C (1998), DOI 10.17632/tc4gzz6brk.1
! Number of derivatives:         1
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded Example-AAA fitout.f coefficients
! Notes:                         H + H2 exchange with energy relative to three separated H atoms

!> @brief Evaluate the GFIT3C doublet fit to the Siegbahn and Liu H3 energies.
module merit_h3_gfit3c_1998_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: pair_coeff(7) = [ &
        & 0.105453741192e+01_wp, -.246498866268e-01_wp, -.760001630817e+01_wp, &
        & 0.419152831718e+02_wp, -.132765545164e+03_wp, 0.228329487208e+03_wp, &
        & -.166138419593e+03_wp ]
    real(wp), parameter :: coeff(56) = [ &
        & 0.1461858547582841e+02_wp, 0.4640648737874199e+02_wp, -.1873563128918726e+03_wp, &
        & -.1806594025441005e+04_wp, 0.6453436555037549e+04_wp, -.1549190132987509e+03_wp, &
        & 0.9170608448589184e+04_wp, 0.3164945738650930e+05_wp, -.4116753516822663e+05_wp, &
        & 0.1528609785054987e+05_wp, -.2703215579115861e+05_wp, -.8842009199591220e+05_wp, &
        & 0.4505566894509360e+06_wp, -.1959693876531936e+06_wp, -.2210318776961514e+05_wp, &
        & -.1187415335914285e+06_wp, 0.6059351014372353e+06_wp, 0.4727469504809368e+05_wp, &
        & 0.3011840125180611e+06_wp, -.1179342292960508e+07_wp, 0.4117962028794849e+06_wp, &
        & 0.9099125689531649e+06_wp, 0.5181419066716872e+06_wp, 0.1940334988871901e+07_wp, &
        & -.8684165936330160e+07_wp, 0.2149009301898938e+07_wp, 0.6323510260070249e+07_wp, &
        & -.8398028381170528e+06_wp, -.2003343435000530e+07_wp, 0.1310407450466996e+07_wp, &
        & -.2557612496433970e+07_wp, -.1592929717190166e+07_wp, -.5028055846904650e+08_wp, &
        & 0.1722092318899880e+08_wp, 0.8850825306449402e+07_wp, 0.3445957166626178e+07_wp, &
        & -.2187852633508673e+08_wp, -.5695628745844613e+07_wp, 0.1155814946563189e+08_wp, &
        & 0.9464160194349930e+07_wp, -.9955025580246244e+07_wp, 0.1930908124272950e+07_wp, &
        & 0.3154326302661200e+07_wp, 0.1000847538877396e+08_wp, 0.8156306054829040e+08_wp, &
        & -.7961577534518215e+08_wp, -.6979413002206768e+07_wp, 0.1582528921284664e+08_wp, &
        & 0.6142726890684457e+08_wp, 0.3215953492412929e+08_wp, -.8851460294616800e+07_wp, &
        & -.2862236886260391e+08_wp, -.4613254572271651e+07_wp, 0.1641316111012423e+08_wp, &
        & 0.1495047541829769e+06_wp, -.2785345099362599e+07_wp ]
    ! Each column stores the three powers and the number of distinct permutations.
    integer, parameter :: terms(4,56) = reshape([ &
        & 0, 1, 1, 3, 1, 1, 1, 1, 2, 1, 0, 6, 2, 1, 1, 3, &
        & 0, 2, 2, 3, 3, 1, 0, 6, 1, 2, 2, 3, 3, 1, 1, 3, &
        & 3, 2, 0, 6, 4, 1, 0, 6, 2, 2, 2, 1, 3, 2, 1, 6, &
        & 0, 3, 3, 3, 4, 1, 1, 3, 4, 2, 0, 6, 5, 1, 0, 6, &
        & 3, 2, 2, 3, 1, 3, 3, 3, 4, 2, 1, 6, 4, 3, 0, 6, &
        & 5, 1, 1, 3, 5, 2, 0, 6, 6, 1, 0, 6, 2, 3, 3, 3, &
        & 4, 2, 2, 3, 4, 3, 1, 6, 0, 4, 4, 3, 5, 2, 1, 6, &
        & 5, 3, 0, 6, 6, 1, 1, 3, 6, 2, 0, 6, 7, 1, 0, 6, &
        & 3, 3, 3, 1, 4, 3, 2, 6, 1, 4, 4, 3, 5, 2, 2, 3, &
        & 5, 3, 1, 6, 5, 4, 0, 6, 6, 2, 1, 6, 6, 3, 0, 6, &
        & 7, 1, 1, 3, 7, 2, 0, 6, 8, 1, 0, 6, 4, 3, 3, 3, &
        & 2, 4, 4, 3, 5, 3, 2, 6, 5, 4, 1, 6, 0, 5, 5, 3, &
        & 6, 2, 2, 3, 6, 3, 1, 6, 6, 4, 0, 6, 7, 2, 1, 6, &
        & 7, 3, 0, 6, 8, 1, 1, 3, 8, 2, 0, 6, 9, 1, 0, 6 ], [4, 56])

    contains

    !> @brief Convert Cartesian angstrom coordinates to pair distances and project the analytic gradient.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_geometry, only: ordered_pair_distances, ordered_pair_distance_jacobian, &
            & transform_internal_gradient_to_cartesian
        use merit_units,  only: angstrom_to_bohr, hartree_to_electronvolt, hartree_per_bohr_to_ev_per_angstrom
        use merit_status, only: merit_status_t, status_invalid_input, status_derivative_unavailable
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(3,3)
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        type(merit_status_t), optional, intent(out) :: status
        integer, parameter :: first(3) = [1, 1, 2], last(3) = [2, 3, 3]
        real(wp)           :: r(3), radial(3), jac(3,9), flat(9)
        if( present(status) ) call status%clear()
        p = 0; g = 0; d = 0
        if( igrad < 0 .or. igrad > 1 )then
            if( present(status) ) call status%set(status_derivative_unavailable, 'GFIT3C supports energy and gradient')
            return
        endif
        call ordered_pair_distances(x, first, last, r)
        if( any(r <= 0) )then
            if( present(status) ) call status%set(status_invalid_input, 'GFIT3C requires distinct atoms')
            return
        endif
        call fit(r*angstrom_to_bohr, p(1), radial, igrad == 1)
        p = p*hartree_to_electronvolt
        if( igrad == 1 )then
            call ordered_pair_distance_jacobian(x, first, last, r, jac)
            call transform_internal_gradient_to_cartesian(radial, jac, flat)
            g(1,:,:) = transpose(reshape(flat, [3, 3]))*hartree_per_bohr_to_ev_per_angstrom
        endif
    end subroutine evaluate

    !> @brief Sum the H2 pair curves and symmetrized three-body expansion in atomic units.
    pure subroutine fit( r, energy, radial, gradient )
        real(wp), intent(in)  :: r(3)
        real(wp), intent(out) :: energy, radial(3)
        logical, intent(in)   :: gradient
        real(wp), parameter   :: a                 = 1.093463_wp, b = 2.304241_wp, c = 1.153180374484577_wp
        integer, parameter    :: cyclic(3,3)       = reshape([1, 2, 3, 3, 1, 2, 2, 3, 1], [3, 3])
        integer, parameter    :: permutations(3,6) = reshape([1, 2, 3, 1, 3, 2, 2, 1, 3, 2, 3, 1, 3, 1, 2, 3, 2, 1], [3, 6])
        real(wp)              :: pair(3), repulsion(3), t(3), power(3,-1:9), basis, deriv(3), three, slope(3)
        integer               :: i, j, k, l, m
        repulsion  = pair_coeff(1)*exp(-b*r)/r
        pair       = repulsion; radial = 0
        t          = r*exp(-a*r)
        power(:,0) = 1
        do i=1, 6
            power(:,i) = power(:,i-1)*t
            pair       = pair+pair_coeff(i+1)*power(:,i)
            if( gradient ) radial = radial+i*pair_coeff(i+1)*power(:,i-1)
        enddo
        if( gradient ) radial = radial*(1-a*r)*exp(-a*r)-(b+1/r)*repulsion
        t = r*exp(-c*r)
        ! A zero exponent contributes zero derivative even when its coordinate underflows.
        power(:,-1) = 0
        do i=1, 9
            power(:,i) = power(:,i-1)*t
        enddo
        three = 0; slope = 0
        do i=1, size(coeff)
            basis = 0; deriv = 0
            do j=1, terms(4,i)
                if( terms(4,i) == 3 )then
                    k = terms(cyclic(1,j),i); l = terms(cyclic(2,j),i); m = terms(cyclic(3,j),i)
                else
                    k = terms(permutations(1,j),i); l = terms(permutations(2,j),i); m = terms(permutations(3,j),i)
                endif
                basis = basis+power(1,k)*power(2,l)*power(3,m)
                if( .not. gradient ) cycle
                deriv(1) = deriv(1)+k*power(1,k-1)*power(2,l)*power(3,m)
                deriv(2) = deriv(2)+l*power(1,k)*power(2,l-1)*power(3,m)
                deriv(3) = deriv(3)+m*power(1,k)*power(2,l)*power(3,m-1)
            enddo
            three = three+coeff(i)*basis
            if( gradient ) slope = slope+coeff(i)*deriv
        enddo
        energy = sum(pair)+three
        if( gradient ) radial = radial+slope*(1-c*r)*exp(-c*r)
    end subroutine fit
end module merit_h3_gfit3c_1998_pes

!> @brief Expose H3_GFIT3C_1998 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,              only: wp
    use merit_h3_gfit3c_1998_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
