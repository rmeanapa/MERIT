!> @brief Evaluate DiNT hydrocarbon tight binding with one s and three p orbitals per carbon.
module merit_dint_hydrocarbon
    use merit_kinds, only: wp
    implicit none
    private
    public :: hydrocarbon
    real(wp), parameter :: angstrom      = 0.529177249_wp, ev = 27.2113961_wp
    real(wp), parameter :: onsite(3)     = [-18.62, -8.33, -8.83]
    real(wp), parameter :: identity(3,3) = reshape([1, 0, 0, 0, 1, 0, 0, 0, 1], [3, 3])

    contains

    !> @brief Calculate a Wang-Mak radial integral and its slope in fitted angstroms.
    pure subroutine radial( r, amplitude, r0, a, b, cutoff, c, value, slope )
        real(wp), intent(in)  :: r, amplitude, r0, a, b, cutoff, c
        real(wp), intent(out) :: value, slope
        real(wp)              :: t
        t     = (r/cutoff)**c
        value = amplitude*(r0/r)**a*exp(b*((r0/cutoff)**c-t))
        slope = -(a+b*c*t)*value/r
    end subroutine radial

    !> @brief Construct the Slater-Koster pair block and derivatives with respect to the first site.
    pure subroutine pair_block( delta, kind, aj, reverse_ch, block, db, rep, dr )
        real(wp), intent(in)  :: delta(3)
        integer, intent(in)   :: kind
        logical, intent(in)   :: aj, reverse_ch
        real(wp), intent(out) :: block(4,4), db(4,4,3), rep, dr
        real(wp)              :: r, u(3), du(3), ss, sp, sigma, pi_hop, dss, dsp, dsigma, dpi, a
        integer               :: i, j, k
        r     = norm2(delta)
        u     = delta/r
        block = 0; db = 0
        sp    = 0; dsp = 0; sigma = 0; dsigma = 0; pi_hop = 0; dpi = 0
        select case( kind )
        case(2)
            call radial(r, merge(20.356_wp, 22.68939_wp, aj), 1.312_wp, 2.72405_wp, 1._wp, 1.9_wp, 7._wp, rep, dr)
            call radial(r, merge(-7.948_wp, -8.42256_wp, aj), 1.312_wp, 1.29827_wp, 1._wp, 2._wp, 5._wp, ss, dss)
            call radial(r, merge(7.413_wp, 8.08162_wp, aj), 1.312_wp, .99055_wp, 1._wp, 2._wp, 5._wp, sp, dsp)
            call radial(r, merge(6.224_wp, 7.75792_wp, aj), 1.312_wp, 1.01545_wp, 1._wp, 2._wp, 5._wp, sigma, dsigma)
            call radial(r, merge(-2.980_wp, -3.67510_wp, aj), 1.312_wp, 1.8246_wp, 1._wp, 2._wp, 5._wp, pi_hop, dpi)
        case(1)
            call radial(r, merge(9.086_wp, 10.8647_wp, aj), 1.09_wp, 3.1_wp, 3.1_wp, 1.9_wp, 10._wp, rep, dr)
            a = merge(real(1.9, wp), real(1.97, wp), aj)
            call radial(r, merge(-6.921_wp, -6.9986_wp, aj), 1.09_wp, a, a, 2._wp, 9._wp, ss, dss)
            a = merge(1.603_wp, real(1.603, wp), reverse_ch)
            call radial(r, merge(real(5.594, wp), 7.39_wp, aj), 1.09_wp, a, a, 2._wp, 9._wp, sp, dsp)
        case default
            ! The WM release explicitly zeros both hydrogen-hydrogen terms.
            if( .not. aj )then
                rep = 0; dr = 0
                return
            endif
            call radial(r, 4.279_wp, .7414_wp, real(2.436, wp), real(3.309, wp), 1.162_wp, real(3.653, wp), rep, dr)
            call radial(r, -4.842_wp, .7414_wp, 2.049_wp, 1.762_wp, 4.176_wp, 5.609_wp, ss, dss)
        end select
        block(1,1) = ss; db(1,1,:) = dss*u
        if( kind == 0 ) return
        block(2:,1) = -sp*u; block(1,2:) = sp*u
        do k=1, 3
            du         = (identity(:,k)-u*u(k))/r
            db(2:,1,k) = -dsp*u(k)*u-sp*du
            db(1,2:,k) = -db(2:,1,k)
            if( kind /= 2 ) cycle
            do j=1, 3
                do i=1, 3
                    block(i+1,j+1) = identity(i,j)*pi_hop+(sigma-pi_hop)*u(i)*u(j)
                    db(i+1,j+1,k) = u(k)*(identity(i,j)*dpi+(dsigma-dpi)*u(i)*u(j)) +(sigma-pi_hop)*(du(i)*u(j)+du(j)* &
                        & u(i))
                enddo
            enddo
        enddo
    end subroutine pair_block

    !> @brief Fill the eigenstates with the DiNT double-occupancy penalty and form the density matrix.
    subroutine electronic( h, penalty, energy, density, info )
        use merit_linear_algebra, only: symmetric_eigendecomposition
        real(wp), intent(in)  :: h(:,:), penalty
        real(wp), intent(out) :: energy, density(:,:)
        integer, intent(out)  :: info
        real(wp)              :: levels(size(h, 1)), vectors(size(h, 1),size(h, 1)), weighted(size(h, 1),size(h, 1))
        integer               :: lo, hi, n, occ(size(h, 1)), i
        call symmetric_eigendecomposition(h, levels, vectors, info)
        if( info /= 0 ) return
        n   = size(levels)
        lo  = n/2; hi = lo+1+mod(n, 2)
        occ = 0; occ(:lo) = 2
        if( mod(n, 2) == 1 ) occ(lo+1) = 1
        do while( lo >= 1 .and. hi <= n )
            if( levels(lo)+penalty <= levels(hi) ) exit
            occ(lo) = 1; occ(hi) = 1
            lo      = lo-1; hi = hi+1
        enddo
        energy = sum(occ*levels)+count(occ == 2)*penalty
        do i=1, n
            weighted(:,i) = vectors(:,i)*occ(i)
        enddo
        density = matmul(weighted, transpose(vectors))
    end subroutine electronic

    !> @brief Return the binding energy and Hellmann-Feynman derivatives for carbon-first hydrocarbons.
    subroutine hydrocarbon( x, nc, aj, igrad, p, g, d, status, hydrogen_first )
        use merit_units,  only: hartree_to_electronvolt, bohr_to_angstrom
        use merit_status, only: merit_status_t, status_invalid_input, status_numerical_error, status_derivative_unavailable
        real(wp), intent(in)  :: x(:,:)
        integer, intent(in)   :: nc, igrad
        logical, intent(in)   :: aj
        real(wp), intent(out) :: p(1), g(:,:,:), d(:,:,:,:)
        type(merit_status_t), optional, intent(out) :: status
        real(wp)                      :: xyz(size(x, 1),3), h(size(x, 1)+3*nc,size(x, 1)+3*nc), density(size(h, 1),size(h, 2))
        real(wp)                      :: block(4,4), db(4,4,3), rep, dr, delta(3), force(3), binding, penalty, zero, core
        logical, optional, intent(in) :: hydrogen_first
        logical                       :: reverse_first
        integer                       :: i, j, k, a, b, na, nb, info, pass, n
        ! The O2 driver puts one H first. DiNT rounds C-H and H-C exponents differently.
        reverse_first = .false.
        if( present(hydrogen_first) ) reverse_first = hydrogen_first
        p = 0; g = 0; d = 0
        if( present(status) ) call status%clear()
        if( igrad < 0 .or. igrad > 1 )then
            if( present(status) ) call status%set(status_derivative_unavailable, 'Only first derivatives available')
            return
        endif
        n       = size(x, 1)
        penalty = merge(.64_wp, 3._wp, aj)
        xyz     = x/bohr_to_angstrom*angstrom
        zero    = nc*(2*sum(onsite(:2))+penalty)+(n-nc)*onsite(3)
        core    = 0; h = 0
        do i=1, 4*nc
            h(i,i) = merge(onsite(1), onsite(2), mod(i, 4)==1)
        enddo
        do i=4*nc+1, size(h, 1)
            h(i,i) = onsite(3)
        enddo
        do pass=1, 1+igrad
            a = 1
            do i=1, n-1
                na = merge(4, 1, i<=nc)
                b  = a+na
                do j=i+1, n
                    nb    = merge(4, 1, j<=nc)
                    delta = xyz(i,:)-xyz(j,:)
                    if( norm2(delta) <= 0 )then
                        if( present(status) ) call status%set(status_invalid_input, 'Coincident atoms')
                        return
                    endif
                    call pair_block(delta, (na+nb-2)/3, aj, reverse_first .and. j == nc+1, block, db, rep, dr)
                    if( pass == 1 )then
                        core                 = core+rep
                        h(a:a+na-1,b:b+nb-1) = block(:na,:nb)
                        h(b:b+nb-1,a:a+na-1) = transpose(block(:na,:nb))
                    else
                        force = dr*delta/norm2(delta)
                        do k=1, 3
                            force(k) = force(k)+2*sum(density(a:a+na-1,b:b+nb-1)*db(:na,:nb,k))
                        enddo
                        g(1,i,:) = g(1,i,:)+force
                        g(1,j,:) = g(1,j,:)-force
                    endif
                    b = b+nb
                enddo
                a = a+na
            enddo
            if( pass == 1 )then
                call electronic(h, penalty, binding, density, info)
                if( info /= 0 )then
                    if( present(status) ) call status%set(status_numerical_error, 'Tight binding diagonalization failed')
                    return
                endif
                p = (binding+core-zero)*hartree_to_electronvolt/ev
            endif
        enddo
        g = g*(hartree_to_electronvolt/ev)*(angstrom/bohr_to_angstrom)
    end subroutine hydrocarbon
end module merit_dint_hydrocarbon
