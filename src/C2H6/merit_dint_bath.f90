!> @brief Hydrocarbon collision partners and DiNT intermolecular pair terms.
module merit_dint_bath
    use merit_kinds,        only: wp
    use merit_legacy_units, only: published_hartree_to_kcal_mol
    implicit none
    private
    public :: collision
    real(wp), parameter :: length_scale = 0.529177249_wp, wave = 219474.63067_wp, ev = 27.2113961_wp

    contains

    !> @brief Evaluate a diatomic bath bond in fitted angstroms, returning hartree and hartree per angstrom.
    pure subroutine diatomic( r, partner, v, slope )
        real(wp), intent(in)  :: r
        integer, intent(in)   :: partner
        real(wp), intent(out) :: v, slope
        real(wp)              :: q, de, a, b, c, ex, y, z
        if( partner == 25 )then
            q = r/length_scale
            y = 139.716_wp-123.8978_wp*q
            z = -6.8725_wp-23.044_wp*q
            v = (y*exp(-3.4031_wp*q)+z*q**2*exp(-2.032_wp*q)+real(4.74772265, wp))/ev
            slope = ((-123.8978_wp-3.4031_wp*y)*exp(-3.4031_wp*q) +((-23.044_wp-2.032_wp*z)*q**2+2*q*z)*exp(-2.032_wp* &
                & q))/(length_scale*ev)
            return
        endif
        select case( partner )
        case(27)
            q = r-1.128322_wp; de = 11.06_wp/ev
            a = 1._wp/.428_wp; b = 0; c = 0
        case(29)
            q = r-1.2075_wp; de = 42046.5_wp/wave
            a = 2.6938139_wp; b = 0.384763939_wp; c = 0.812506485_wp
        case default
            q = r-1.097679_wp; de = 79845._wp/wave
            a = real(2.68872341, wp); b = real(0.240070803, wp); c = real(0.472261727, wp)
        end select
        ex    = exp(-q*(a+b*q+c*q**2))
        v     = de*(1-ex)**2
        slope = 2*de*(1-ex)*ex*(a+2*b*q+3*c*q**2)
    end subroutine diatomic

    !> @brief Add the atom-pair interactions and bath vibration to the Wang-Mak target.
    subroutine collision( x, nc, nt, partner, params, igrad, p, g, d, status )
        use merit_dint_hydrocarbon, only: hydrocarbon
        use merit_units,            only: hartree_to_electronvolt, bohr_to_angstrom
        use merit_status,           only: merit_status_t, status_invalid_input
        real(wp), intent(in)  :: x(:,:), params(:,:)
        integer, intent(in)   :: nc, nt, partner, igrad
        real(wp), intent(out) :: p(1), g(:,:,:), d(:,:,:,:)
        type(merit_status_t), optional, intent(out) :: status
        type(merit_status_t) :: state
        real(wp) :: xyz(size(x, 1),3), delta(3), r, v, slope, rep, att, den, a, b, c, damping, grad(3)
        integer  :: i, j, k, n
        n   = size(x, 1)
        xyz = x/bohr_to_angstrom*length_scale
        g   = 0; d = 0
        call hydrocarbon(x(:nt,:), nc, .false., igrad, p, g(:,:nt,:), d(:,:,:nt,:), state, partner == 29)
        if( present(status) ) status = state
        if( state%failed() ) return
        ! The rare-gas drivers shift the zero by the methane minimum in hartree.
        if( nt == 5 .and. partner >= 21 .and. partner <= 24 ) p = p+real(0.666297194, wp)*hartree_to_electronvolt
        do j=nt+1, n
            do i=1, j-1
                delta = xyz(i,:)-xyz(j,:)
                r     = norm2(delta)
                if( r <= 0 )then
                    if( present(status) ) call status%set(status_invalid_input, 'Coincident bath atoms')
                    p = 0; g = 0
                    return
                endif
                if( i > nt )then
                    call diatomic(r, partner, v, slope)
                else
                    k = merge(2, 1, i<=nc)
                    if( partner == 36 .and. i == 1 ) k = 3
                    if( partner == 27 .and. j == n ) k = k+2
                    a = params(1,k); b = params(2,k); c = params(3,k); damping = params(4,k)
                    if( partner == 23 .or. partner == 24 )then
                        rep   = a*exp(-r*b)
                        v     = (rep+c/r**6)/published_hartree_to_kcal_mol
                        slope = (-b*rep-6*c/r**7)/published_hartree_to_kcal_mol
                    else
                        rep   = a*exp(-r/b)
                        den   = r**6+damping**6
                        att   = c**6/den
                        v     = (rep-att)/wave
                        slope = (-rep/b+6*att*r**5/den)/wave
                    endif
                endif
                p = p+v*hartree_to_electronvolt
                if( igrad == 0 ) cycle
                grad     = slope*delta/r*(length_scale/bohr_to_angstrom)*hartree_to_electronvolt
                g(1,i,:) = g(1,i,:)+grad
                g(1,j,:) = g(1,j,:)-grad
            enddo
        enddo
    end subroutine collision
end module merit_dint_bath
