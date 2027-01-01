module merit_mbx_halide_dihydrate
    use merit_kinds,                      only: wp
    use merit_mbx_dihydrate_core,         only: evaluate_cluster, taper, water_sites
    use merit_mbx_halide_dihydrate_basis, only: polynomial
    use merit_mbx_halide_polynomial,      only: short_range
    implicit none
    private
    public :: evaluate_dihydrate

    contains

    !> @brief Evaluate the halide-water-water polynomial and its three-distance switch.
    function three_body( xyz, coeff, k, radii ) result(e)
        real(wp), intent(in) :: xyz(3,7), coeff(:), k(:), radii(2)
        integer, parameter   :: first(41) = [ &
            11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, &
            4, 4, 2, 2, 2, 2, 2, 3, 3, 3, 3, 5, 5, 5, 6, 6, 7, 7, 8, 8]
        integer, parameter :: last(41) = [ &
            1, 4, 2, 3, 5, 6, 7, 8, 9, 10, 4, 2, 3, 5, 6, 9, 10, 2, 3, 5, 6, &
            7, 8, 3, 5, 6, 9, 10, 5, 6, 9, 10, 6, 7, 8, 7, 8, 9, 10, 9, 10]
        integer, parameter :: group(41) = [ &
            1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 5, 5, 6, 6, 7, 7, 6, 6, 5, 5, &
            7, 7, 8, 9, 9, 10, 10, 9, 9, 10, 10, 8, 10, 10, 10, 10, 11, 11, 11, 11]
        real(wp) :: e, ab, ac, bc, sw, sites(3,11), x(41), r
        integer  :: i
        ab = taper(norm2(xyz(:,7)-xyz(:,1)), radii)
        ac = taper(norm2(xyz(:,7)-xyz(:,4)), radii)
        bc = taper(norm2(xyz(:,1)-xyz(:,4)), radii)
        sw = ab*ac+ab*bc+ac*bc-2*ab*bc*ac
        e  = 0
        if( sw <= 0 ) return
        call water_sites(xyz(:,:6), sites(:,:10))
        sites(:,11) = xyz(:,7)
        do i=1, 41
            r    = norm2(sites(:,first(i))-sites(:,last(i)))
            x(i) = exp(-k(group(i))*r)
            select case(group(i))
            case(1, 2, 4, 6, 9)
                x(i) = x(i)/r
            end select
        enddo
        e = sw*polynomial(x, coeff)
    end function three_body

    !> @brief Return the halide dihydrate total, its Cartesian gradient and optional explicit three-body energy.
    subroutine evaluate_dihydrate( ion, coeff, k, radii, x, igrad, p, g, d, explicit_three_body )
        integer, intent(in)             :: ion, igrad
        real(wp), intent(in)            :: coeff(3173), k(11), radii(2), x(7,3)
        real(wp), intent(out)           :: p(1), g(1,7,3), d(1,1,7,3)
        real(wp), optional, intent(out) :: explicit_three_body
        call evaluate_cluster(short_range, three_body, ion, coeff, k, radii, x, igrad, p, g, d, explicit_three_body)
    end subroutine evaluate_dihydrate
end module merit_mbx_halide_dihydrate
