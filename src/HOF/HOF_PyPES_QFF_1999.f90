! System: HOF
! Common name: HOF_PyPES_QFF_1999
! Number of derivatives: 1
! Number of bodies: 3
! Number of electronic surfaces: 1
! Interface: PES
! Data file: none
! Notes: Local bent geometries, atom order H,O,F.
! Reference: Breidung et al., J. Chem. Phys. 110, 3687 (1999).
! Functional form: local quartic force field, PyPES HOF option 1.
! Atom order: H, O, F. Energy relative to equilibrium.

module merit_hof_pypes_qff_1999_pes
    use merit_kinds,     only: wp
    use merit_constants, only: elementary_charge_coulomb
    implicit none
    private
    public :: evaluate
    integer, parameter :: natoms       = 3
    integer, parameter :: nstates      = 1
    integer, parameter :: powers(3,31) = reshape([ &
        0, 3, 1, 0, 4, 0, 1, 2, 0, 1, 1, 1, &
        0, 0, 2, 3, 0, 0, 2, 1, 0, 2, 0, 1, &
        0, 1, 2, 0, 3, 0, 0, 2, 1, 1, 2, 1, &
        1, 3, 0, 2, 1, 1, 0, 2, 2, 0, 0, 4, &
        0, 0, 3, 0, 1, 3, 1, 1, 2, 2, 0, 2, &
        0, 1, 1, 0, 2, 0, 1, 0, 3, 1, 0, 2, &
        2, 2, 0, 1, 0, 1, 1, 1, 0, 2, 0, 0, &
        3, 0, 1, 3, 1, 0, 4, 0, 0 ], [3, 31])
    real(wp), parameter :: coeff(31) = [ &
        0.985_wp, 6.17416666667_wp, -0.2085_wp, -0.211_wp, 0.499_wp, &
        -9.37933333333_wp, 0.4005_wp, -0.03_wp, -0.955_wp, -5.202_wp, &
        -1.314_wp, 0.81_wp, 1.12833333333_wp, -0.06_wp, 0.765_wp, &
        -0.0175_wp, -0.0996666666667_wp, 0.311666666667_wp, 0.275_wp, -0.1525_wp, &
        0.572_wp, 2.3615_wp, 0.14_wp, -0.1355_wp, -0.805_wp, &
        -0.027_wp, -0.139_wp, 4.0_wp, -0.103333333333_wp, -0.00166666666667_wp, &
        14.50375_wp ]

    contains

    !> @brief Evaluate the HOF polynomial and transform its derivatives to Cartesian coordinates.
    subroutine evaluate( x, igrad, p, g, d )
        real(wp), intent(in)  :: x(3,3)
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
        real(wp)              :: u(3), v(3), r, s, cosine, sine, q(3), dq(3), scale
        integer               :: i, j, exponents(3)
        u      = x(1,:) - x(2,:)
        v      = x(3,:) - x(2,:)
        r      = norm2(u)
        s      = norm2(v)
        u      = u/r
        v      = v/s
        cosine = max(-1.0_wp, min(1.0_wp, dot_product(u, v)))
        sine   = sqrt((1.0_wp-cosine)*(1.0_wp+cosine))
        q      = [r-0.9648_wp, s-1.4324_wp, acos(cosine)-1.707979206001651_wp]
        scale  = 1.e-18_wp/elementary_charge_coulomb
        p      = 0.0_wp
        g      = 0.0_wp
        d      = 0.0_wp
        dq     = 0.0_wp
        do i = 1, size(coeff)
            p(1) = p(1) + scale*coeff(i)*product(q**powers(:,i))
            if( igrad == 1 )then
                do j = 1, 3
                    exponents = powers(:,i)
                    if( exponents(j) == 0 ) cycle
                    exponents(j) = exponents(j)-1
                    dq(j)        = dq(j) + scale*coeff(i)*powers(j,i)*product(q**exponents)
                enddo
            endif
        enddo
        if( igrad == 1 )then
            g(1,1,:) = dq(1)*u + dq(3)*(cosine*u-v)/(r*sine)
            g(1,3,:) = dq(2)*v + dq(3)*(cosine*v-u)/(s*sine)
            g(1,2,:) = -g(1,1,:) - g(1,3,:)
        endif
    end subroutine evaluate
end module merit_hof_pypes_qff_1999_pes

!> @brief Evaluate the HOF quartic force field through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_hof_pypes_qff_1999_pes, only: evaluate
    use merit_kinds,                  only: wp
    implicit none
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(3,3)
    real(wp), intent(out) :: p(1), g(1,3,3), d(1,1,3,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
