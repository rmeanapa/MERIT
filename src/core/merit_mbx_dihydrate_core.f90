module merit_mbx_dihydrate_core
    use merit_kinds,                       only: wp
    use merit_constants,                   only: PI
    use merit_units,                       only: electronvolt_to_kilocalorie_per_mole
    use merit_geometry,                    only: cross_product_3d
    use merit_mbx_neutral,                 only: water_fit, water, long_range
    use merit_mbx_water_pair_basis,        only: pair_poly => polynomial
    use merit_mbx_water_pair_coefficients, only: water_coeff => coeff, radial, pair_switch => switch_r, virtual_site
    implicit none
    private
    public :: evaluate_cluster, taper, water_sites
    abstract interface
        !> @brief Evaluate the short-range ion-water pair fit in kcal/mol.
        pure function pair_fit( ion, xyz ) result(e)
            import wp
            integer, intent(in)  :: ion
            real(wp), intent(in) :: xyz(3,4)
            real(wp)             :: e
        end function pair_fit

        !> @brief Evaluate the short-range ion-water-water fit in kcal/mol.
        function trimer_fit( xyz, coeff, radial, radii ) result(e)
            import wp
            real(wp), intent(in) :: xyz(3,7), coeff(:), radial(:), radii(2)
            real(wp)             :: e
        end function trimer_fit
    end interface

    contains

    !> @brief Apply the cosine cutoff between the published inner and outer radii.
    pure function taper( distance, radii ) result(value)
        real(wp), intent(in) :: distance, radii(2)
        real(wp)             :: value
        if( distance >= radii(2) )then
            value = 0
        elseif( distance <= radii(1) )then
            value = 1
        else
            value = (1+cos(PI*(distance-radii(1))/(radii(2)-radii(1))))/2
        endif
    end function taper

    !> @brief Evaluate the MB-pol short-range water-water fit including the four lone-pair sites.
    function water_pair( xyz ) result(e)
        real(wp), intent(in) :: xyz(3,6)
        integer, parameter   :: first(31) = [2, 5, 1, 1, 4, 4, 2, &
            & 2, 3, 3, 1, 1, 4, 4, 1, 7, 7, 8, 8, 9, 9, 10, 10, 1, 1, 4, 4, 7, 7, 8, 8]
        integer, parameter :: last(31) = [3, 6, 2, 3, 5, 6, 5, &
            & 6, 5, 6, 5, 6, 2, 3, 4, 5, 6, 5, 6, 2, 3, 2, 3, 9, 10, 7, 8, 9, 10, 9, 10]
        integer, parameter :: group(31) = [1, 1, 2, 2, 2, 2, 3, &
            & 3, 3, 3, 4, 4, 4, 4, 5, 6, 6, 6, 6, 6, 6, 6, 6, 7, 7, 7, 7, 8, 8, 8, 8]
        real(wp) :: e, sw, r, x(31), sites(3,10)
        integer  :: i
        sw = taper(norm2(xyz(:,1)-xyz(:,4)), pair_switch)
        e  = 0
        if( sw <= 0 ) return
        call water_sites(xyz, sites)
        do i=1, 31
            r    = norm2(sites(:,first(i))-sites(:,last(i)))
            x(i) = exp(radial(group(i))*(merge(1, 4, i<=6)-r))
            if( i >= 7 .and. i <= 15 ) x(i)=x(i)/r
        enddo
        e = sw*pair_poly(x, water_coeff)
    end function water_pair

    !> @brief Place the four MB-pol lone-pair sites after the six atoms of two waters.
    pure subroutine water_sites( xyz, sites )
        real(wp), intent(in)  :: xyz(3,6)
        real(wp), intent(out) :: sites(3,10)
        real(wp)              :: u(3), v(3), mid(3), normal(3)
        integer               :: i, o, j
        sites(:,:6) = xyz
        do i=0, 1
            o          = 1+3*i; j=7+2*i
            u          = xyz(:,o+1)-xyz(:,o); v=xyz(:,o+2)-xyz(:,o)
            mid        = xyz(:,o)+virtual_site(1)*(u+v)/2
            normal     = virtual_site(2)*cross_product_3d(u, v)
            sites(:,j) = mid+normal; sites(:,j+1)=mid-normal
        enddo
    end subroutine water_sites

    !> @brief Combine monomer, pair, explicit three-body, dispersion and jointly relaxed polarization terms.
    subroutine evaluate_cluster( pair, triplet, ion, coeff, radial, radii, x, igrad, p, g, d, explicit_three_body )
        procedure(pair_fit) :: pair
        procedure(trimer_fit) :: triplet
        integer, intent(in)             :: ion, igrad
        real(wp), intent(in)            :: coeff(:), radial(:), radii(2), x(7,3)
        real(wp), intent(out)           :: p(1), g(1,7,3), d(1,1,7,3)
        real(wp), optional, intent(out) :: explicit_three_body
        real(wp), parameter             :: step = 0.0002_wp
        real(wp)                        :: xyz(3,7), shift(3,7), energy(2), sample(4)
        integer, parameter              :: stencil(4) = [-2, -1, 1, 2]
        integer                         :: i, j, l
        xyz    = transpose(x)
        energy = terms(xyz); p=sum(energy); g=0; d=0
        if( present(explicit_three_body) ) explicit_three_body=energy(2)
        if( igrad /= 1 ) return
        do i=1, 7
            do j=1, 3
                shift = 0; shift(j,i)=step
                do l=1, 4
                    sample(l) = sum(terms(xyz+stencil(l)*shift))
                enddo
                g(1,i,j) = (sample(1)-8*sample(2)+8*sample(3)-sample(4))/(12*step)
            enddo
        enddo

        contains

        !> @brief Return the remainder of the total energy and the explicit three-body contribution in eV.
        function terms( coords ) result(values)
            real(wp), intent(in) :: coords(3,7)
            real(wp), parameter  :: c6(4) = [237.3212214147944_wp, &
                & 83.49556669872743_wp, 83.49556669872743_wp, 20.09358600184719_wp]
            real(wp), parameter :: beta(4) = [9.295485815062264_wp, &
                & 9.775202425217957_wp, 9.775202425217957_wp, 9.406475169954112_wp]
            real(wp) :: values(2), first_pair(3,4)
            first_pair(:,:3) = coords(:,:3); first_pair(:,4)=coords(:,7)
            values(1)=water_fit(coords(:,:3))+water_fit(coords(:,4:6))+water_pair(coords(:,:6)) + pair(ion, &
                & first_pair)+pair(ion, coords(:,4:7)) +long_range(coords, 3, [water, water], c6, beta, ion)
            values(2) = triplet(coords, coeff, radial, radii)
            values    = values/electronvolt_to_kilocalorie_per_mole
        end function terms
    end subroutine evaluate_cluster
end module merit_mbx_dihydrate_core
