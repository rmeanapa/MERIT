! System:                        HeH2p
! Functional form:               Aguado-Paniagua many-body polynomial
! Common name:                   GFIT3C ABB
! Reference:                     A. Aguado, C. Tablero and M. Paniagua, GFIT3C, DOI 10.17632/tc4gzz6brk.1
! Number of derivatives:         1
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Embedded Example-ABB fitout.f
! Notes:                         He + H2+ to HeH+ + H proton transfer on the ground doublet surface

!> @brief Evaluate the GFIT3C ABB fit in H,H,He order with zero at He + H + H+.
module merit_heh2p_gfit3c_abb_pes
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: heh(4) = [ &
        & 0.413843520461e+01_wp, -.592244215865e-02_wp, -.281102629343e-01_wp, -.119259543897e+01_wp ]
    real(wp), parameter :: hh(4) = [ &
        & 0.631215132243e+00_wp, -.754580470180e+00_wp, 0.113494216143e+01_wp, -.207158667184e+01_wp ]
    real(wp), parameter :: coeff(55) = [ &
        & 0.1384708611479121e+02_wp, 0.3992050184837932e+02_wp, 0.4355154377591587e+03_wp, &
        & -.1681656966190653e+02_wp, -.6863339731442215e+03_wp, -.2027142613010469e+03_wp, &
        & -.3450222526228208e+02_wp, -.3027979554831712e+04_wp, 0.8864983676553029e+03_wp, &
        & 0.6814104254595847e+04_wp, -.4421021117812800e+03_wp, 0.4478024996742726e+04_wp, &
        & 0.1228186410536110e+04_wp, 0.1677109526381841e+05_wp, -.1441553020752074e+05_wp, &
        & -.1075535225306761e+05_wp, 0.2618876900229516e+04_wp, 0.1630224934668185e+04_wp, &
        & -.2676436418181877e+05_wp, -.6124333595049520e+04_wp, 0.6691775073292119e+03_wp, &
        & -.1700194663500262e+05_wp, -.3722639373012364e+04_wp, 0.1106189526487090e+06_wp, &
        & 0.1901000715514778e+05_wp, -.2429418436064202e+05_wp, -.7820110021221092e+05_wp, &
        & 0.6659816665316823e+04_wp, 0.9624464096283927e+05_wp, 0.1266751248099635e+05_wp, &
        & 0.1878729377320655e+05_wp, -.1497053014334766e+05_wp, 0.6240256341301309e+05_wp, &
        & 0.1527766402607779e+05_wp, 0.1019874076248850e+05_wp, 0.3850716011040463e+05_wp, &
        & 0.5754291347564171e+04_wp, 0.3130394552767503e+06_wp, -.4129747352615009e+06_wp, &
        & 0.9078136096833958e+03_wp, -.8568056295253421e+05_wp, -.2562502646672080e+05_wp, &
        & -.2794189337098933e+06_wp, 0.1250268136030467e+06_wp, 0.8996766570810003e+04_wp, &
        & -.3170209246355018e+05_wp, -.1650536120761219e+05_wp, 0.2580670051792444e+05_wp, &
        & -.3784949205342636e+05_wp, 0.1754060720149028e+05_wp, 0.4249686005231903e+04_wp, &
        & -.1368460917384169e+05_wp, -.2924997305372335e+05_wp, -.3790300598924277e+05_wp, &
        & -.3734075602699440e+04_wp ]
    ! Powers in evaluator order (He-H, He-H, H-H), with the exchanged term implicit.
    integer, parameter :: powers(3,55) = reshape([ &
        & 1, 0, 1, 1, 1, 0, 1, 1, 1, 2, 0, 1, 2, 1, 0, 0, 1, 2, 2, 1, 1, &
        & 1, 1, 2, 2, 0, 2, 2, 2, 0, 3, 0, 1, 3, 1, 0, 0, 1, 3, 2, 1, 2, &
        & 2, 2, 1, 3, 1, 1, 1, 1, 3, 3, 0, 2, 3, 2, 0, 0, 2, 3, 4, 0, 1, &
        & 4, 1, 0, 0, 1, 4, 2, 2, 2, 3, 1, 2, 3, 2, 1, 1, 2, 3, 3, 0, 3, &
        & 3, 3, 0, 4, 1, 1, 1, 1, 4, 4, 0, 2, 4, 2, 0, 0, 2, 4, 5, 0, 1, &
        & 5, 1, 0, 0, 1, 5, 3, 2, 2, 2, 2, 3, 3, 1, 3, 3, 3, 1, 4, 1, 2, &
        & 4, 2, 1, 1, 2, 4, 4, 0, 3, 4, 3, 0, 0, 3, 4, 5, 1, 1, 1, 1, 5, &
        & 5, 0, 2, 5, 2, 0, 0, 2, 5, 6, 0, 1, 6, 1, 0, 0, 1, 6 ], [3, 55])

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
        integer, parameter :: first(3) = [3, 3, 1], last(3) = [1, 2, 2]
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

    !> @brief Add the two HeH+ pair terms, the H2+ term and the hydrogen-symmetric three-body correction.
    pure subroutine fit( r, energy, radial, gradient )
        real(wp), intent(in)  :: r(3)
        real(wp), intent(out) :: energy, radial(3)
        logical, intent(in)   :: gradient
        real(wp), parameter   :: a(3)            = [0.8806966_wp, 0.8806966_wp, 0.9988377_wp]
        real(wp), parameter   :: b(3)            = [3.809416_wp, 3.809416_wp, 0.8281128_wp]
        real(wp), parameter   :: c(3)            = [1.526382751528541_wp, 1.526382751528541_wp, 1.051104252421964_wp]
        real(wp), parameter   :: pair_coeff(3,4) = transpose(reshape([heh, heh, hh], [4, 3]))
        real(wp)              :: pair(3), repulsion(3), t(3), power(3,-1:6), basis, deriv(3), three, slope(3)
        integer               :: i, k, l, m
        repulsion  = pair_coeff(:,1)*exp(-b*r)/r
        pair       = repulsion; radial = 0
        t          = r*exp(-a*r)
        power(:,0) = 1
        do i=1, 3
            power(:,i) = power(:,i-1)*t
            pair       = pair+pair_coeff(:,i+1)*power(:,i)
            if( gradient ) radial = radial+i*pair_coeff(:,i+1)*power(:,i-1)
        enddo
        if( gradient ) radial = radial*(1-a*r)*exp(-a*r)-(b+1/r)*repulsion
        t = r*exp(-c*r)
        ! A zero exponent contributes zero derivative, even in the dissociation limit.
        power(:,-1) = 0
        do i=1, 6
            power(:,i) = power(:,i-1)*t
        enddo
        three = 0; slope = 0
        do i=1, size(coeff)
            k     = powers(1,i); l = powers(2,i); m = powers(3,i)
            basis = power(1,k)*power(2,l)
            if( k /= l ) basis = basis+power(1,l)*power(2,k)
            three = three+coeff(i)*(basis*power(3,m))
            if( .not. gradient ) cycle
            deriv(1) = k*power(1,k-1)*power(2,l)
            deriv(2) = l*power(1,k)*power(2,l-1)
            if( k /= l )then
                deriv(1) = deriv(1)+l*power(1,l-1)*power(2,k)
                deriv(2) = deriv(2)+k*power(1,l)*power(2,k-1)
            endif
            deriv(1:2) = deriv(1:2)*power(3,m)
            deriv(3)   = basis*m*power(3,m-1)
            slope      = slope+coeff(i)*deriv
        enddo
        energy = sum(pair)+three
        if( gradient ) radial = radial+slope*(1-c*r)*exp(-c*r)
    end subroutine fit
end module merit_heh2p_gfit3c_abb_pes

!> @brief Expose HeH2p_GFIT3C_ABB through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                only: wp
    use merit_heh2p_gfit3c_abb_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
