! System:                        H3p
! Functional form:               DIM with symmetric polynomial and spectroscopic corrections
! Common name:                   MiZATeP
! Reference:                     Mizus et al., MNRAS 468, 1717 (2017)
! Number of derivatives:         0
! Number of bodies:              3
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     ExoMol MiZATeP coefficients embedded during preparation
! Notes:                         Equal proton masses in the released adiabatic correction.

module chempeslib_h3p_mizatep_2017_pes
    use chempeslib_kinds,               only: wp, real32
    use chempeslib_mizatep_parameters,  only: three, gap, adi, rel, neutral_ai, ion_ai, neutral_c, ion_c
    use chempeslib_mizatep_corrections, only: mizatep_correction
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Evaluate the ground singlet energy of three protons in eV.
    subroutine evaluate( x, igrad, p, g, d, status )
        use chempeslib_geometry, only: ordered_pair_distances
        use chempeslib_units,    only: angstrom_to_bohr, hartree_to_electronvolt
        use chempeslib_status,   only: chempeslib_status_t, status_invalid_input, status_derivative_unavailable, &
            status_numerical_error
        use, intrinsic :: ieee_arithmetic, only: ieee_is_finite, ieee_quiet_nan, ieee_value
        integer, parameter    :: natoms = 3, nstates = 1
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(natoms,3)
        real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
        type(chempeslib_status_t), intent(out), optional :: status
        type(chempeslib_status_t) :: checked
        real(wp) :: r(3), energy
        call ordered_pair_distances(x, [1, 2, 1], [2, 3, 3], r)
        call checked%clear()
        if( igrad /= 0 )then
            call checked%set(status_derivative_unavailable, 'The MiZATeP release supplies energies only')
        elseif( .not. all(ieee_is_finite(r)) .or. minval(r) <= tiny(1.0_wp) )then
            call checked%set(status_invalid_input, 'MiZATeP requires three distinct finite positions')
        endif
        if( present(status) ) status = checked
        if( checked%failed() )then
            p = ieee_value(0.0_wp, ieee_quiet_nan); g = p(1); d = p(1)
            return
        endif
        r      = r*angstrom_to_bohr
        energy = born_oppenheimer(r)+real(1.343835625028_real32, wp)+mizatep_correction(r, 1.007537_wp, adi, rel)
        p      = energy*hartree_to_electronvolt; g = 0; d = 0
        if( .not. all(ieee_is_finite(p)) .or. .not. all(ieee_is_finite(g)) )then
            if( present(status) ) call status%set(status_numerical_error, 'Nonfinite result outside fit domain')
            p = ieee_value(0.0_wp, ieee_quiet_nan); g = p(1); d = p(1)
        endif
    end subroutine evaluate

    !> @brief Diagonalize the three localized charge configurations with fitted diagonal and exchange shifts.
    function born_oppenheimer( r ) result( energy )
        use chempeslib_linear_algebra, only: symmetric_eigendecomposition
        real(wp), intent(in) :: r(3)
        real(wp)             :: energy, matrix(3,3), eigen(3), average(3), exchange(3), diag, off, term
        integer              :: i, j, k, offset
        diag = 0; off = 0; offset = 0
        if( sum(r)-minval(r) <= 18 .and. minval(r) <= 3.5_wp )then
            diag = polynomial(r, 15, offset)
            off  = polynomial(r, 13, offset)
        endif
        do i=1, 3
            term        = exp(horner(gap, r(i)))
            average(i)  = pair(r(i), .false.)+0.5_wp*term
            exchange(i) = -0.5_wp*(term+off**2)
        enddo
        do i=1, 3
            j           = mod(i, 3)+1; k = mod(j, 3)+1
            matrix(i,i) = average(j)+average(k)+pair(r(i), .true.)+diag-1
            matrix(j,k) = exchange(i); matrix(k,j) = exchange(i)
        enddo
        call symmetric_eigendecomposition(matrix, eigen)
        energy = minval(eigen)
    end function born_oppenheimer

    !> @brief Evaluate the two fitted invariant expansions in their published order.
    function polynomial( r, degree, offset ) result( value )
        real(wp), intent(in)   :: r(3)
        integer, intent(in)    :: degree
        integer, intent(inout) :: offset
        real(wp)               :: value, y(3), q(3), a, b
        integer                :: l, i, j, k
        y     = 1-exp(1-r/2.5_wp)
        a     = (y(2)-y(3))/sqrt(2.0_wp)
        b     = (2*y(1)-y(2)-y(3))/sqrt(6.0_wp)
        q     = [sum(y)/sqrt(3.0_wp), a*a+b*b, b**3-3*b*a*a]
        value = 0
        do l=0, degree
            do i=0, l
                do j=0, l-i, 2
                    k = l-i-j
                    if( mod(k, 3) /= 0 ) cycle
                    offset = offset+1
                    value  = value+three(offset)*q(1)**i*q(2)**(j/2)*q(3)**(k/3)
                enddo
            enddo
        enddo
        value = value/product(1+exp(0.3_wp*([r, q]-14)))*product(1-1/(1+exp(10*(r-0.8_wp))))
    end function polynomial

    !> @brief Evaluate a polynomial stored from lowest to highest power.
    pure function horner( coeff, x ) result( value )
        real(wp), intent(in) :: coeff(:), x
        real(wp)             :: value
        integer              :: i
        value = coeff(size(coeff))
        do i=size(coeff)-1, 1, -1
            value = value*x+coeff(i)
        enddo
    end function horner

    !> @brief Sum the neutral or ionic hydrogen pair repulsion, exchange and damped dispersion.
    pure function pair( r, neutral ) result( v )
        real(wp), intent(in) :: r
        logical, intent(in)  :: neutral
        real(wp)             :: v, x, z, damping, gamma, coeff
        integer              :: n, low, high
        if( neutral )then
            low   = 6; high=16; x=r-1.401_wp; z=r/(0.5_wp*(11+2.5_wp*6.9282032_wp))
            gamma = 1.02072511539524680_wp*(1+1.82599688484061118_wp*tanh(0.269916332495592104_wp*x))
            v     = -0.229794389784158_wp*(1+x*horner(neutral_ai, x))*exp(-gamma*x)/r
        else
            low   = 4; high=11; x=r-2; z=r/(0.5_wp*(11+2.5_wp*3.4641_wp))
            gamma = 0.960151039243191562_wp*(1-0.353946173857859037_wp*tanh(-0.496213155382123572_wp*x))
            v     = 0.180395506614312_wp*(1+x*horner(ion_ai, x))*exp(-gamma*x)/r
        endif
        do n=low, high
            damping = (1-exp(-16.36606_wp/n**0.70172_wp*z-17.19338_wp*exp(-0.09574_wp*n)*z*z))**n
            if( neutral )then
                coeff = neutral_c(n-low+1)
                if( n == 6 ) v=v-0.8205_wp*r**2.5_wp*exp(-2*r)*damping
            else
                coeff = ion_c(n-low+1)
            endif
            v = v-coeff*damping*r**(-n)
        enddo
    end function pair
end module chempeslib_h3p_mizatep_2017_pes

!> @brief Expose H3p_MiZATeP_2017 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use chempeslib_h3p_mizatep_2017_pes, only: evaluate
    use chempeslib_kinds,                only: wp
    implicit none
    integer, parameter    :: natoms = 3, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
