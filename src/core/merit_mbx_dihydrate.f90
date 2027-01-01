module merit_mbx_dihydrate
    use merit_kinds,                 only: wp
    use merit_mbx_dihydrate_core,    only: evaluate_cluster, taper
    use merit_mbx_alkali_polynomial, only: alkali_short_range
    use merit_mbx_dihydrate_basis,   only: trimer_poly => polynomial
    implicit none
    private
    public :: evaluate_dihydrate

    contains

    !> @brief Evaluate the MBX explicit ion-water-water three-body term in kcal/mol.
    function three_body( xyz, coeff, radial, radii ) result(e)
        real(wp), intent(in) :: xyz(3,7), coeff(:), radial(:), radii(2)
        integer, parameter   :: first(21) = [1, 1, 2, 4, 4, 5, 2, 2, 3, 3, 1, 1, 4, 4, 1, 2, 3, 5, 6, 1, 4]
        integer, parameter   :: last(21)  = [2, 3, 3, 5, 6, 6, 5, 6, 5, 6, 5, 6, 2, 3, 4, 7, 7, 7, 7, 7, 7]
        integer, parameter   :: group(21) = [1, 1, 2, 1, 1, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 6, 6, 6, 6, 7, 7]
        real(wp)             :: e, sw, ab, ac, bc, x(21), r
        integer              :: i
        ab = taper(norm2(xyz(:,1)-xyz(:,4)), radii)
        ac = taper(norm2(xyz(:,1)-xyz(:,7)), radii)
        bc = taper(norm2(xyz(:,4)-xyz(:,7)), radii)
        sw = ab*ac+ab*bc+ac*bc
        e  = 0
        if( sw <= 0 ) return
        do i=1, 21
            r    = norm2(xyz(:,first(i))-xyz(:,last(i)))
            x(i) = exp(radial(group(i))*(radial(7+group(i))-r))
        enddo
        e = sw*trimer_poly(x, coeff)
    end function three_body

    !> @brief Combine monomer, pair, explicit three-body, dispersion and jointly relaxed polarization terms.
    subroutine evaluate_dihydrate( ion, coeff, k, r0, radii, x, igrad, p, g, d, explicit_three_body )
        integer, intent(in)             :: ion, igrad
        real(wp), intent(in)            :: coeff(1016), k(7), r0(7), radii(2), x(7,3)
        real(wp), intent(out)           :: p(1), g(1,7,3), d(1,1,7,3)
        real(wp), optional, intent(out) :: explicit_three_body
        call evaluate_cluster(alkali_short_range, three_body, ion, coeff, [k, r0], radii, x, igrad, p, g, d, explicit_three_body)
    end subroutine evaluate_dihydrate
end module merit_mbx_dihydrate
