! System:                        PSB3
! Functional form:               Two-state three-mode diabatic Hamiltonian
! Common name:                   Marsili PSB3, QuantumModelLib option 1
! Reference:                     J. Chem. Theory Comput. 16, 6032–6048 (2020)
! Number of derivatives:         1
! Number of bodies:              14
! Number of electronic surfaces: 2
! Interface:                     DPEM
! Data file:                     none
! Notes:                         C1-C5, N, H1-H4, H5a,H5b,HNa,HNb. Principal HOOP sheet.

module chempeslib_psb3_marsili_2020_dpem_pes
    use chempeslib_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Project the two-state Hamiltonian derivatives onto ordered Cartesian coordinates.
    subroutine evaluate( x, igrad, u, ug )
        use chempeslib_geometry,           only: ordered_pair_distances
        use chempeslib_units,              only: angstrom_to_bohr, hartree_to_electronvolt
        use chempeslib_psb3_hamiltonian,   only: diabatic_hamiltonian
        use, intrinsic :: ieee_arithmetic, only: ieee_is_finite, ieee_value, ieee_quiet_nan
        integer, parameter    :: natoms = 14, nstates=2
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(natoms,3)
        real(wp), intent(out) :: u(nstates,nstates), ug(nstates,nstates,natoms,3)
        integer, parameter    :: left(5)    = [1, 3, 6, 2, 4], right(5)=[2, 4, 1, 3, 5]
        real(wp), parameter   :: weights(5) = [0.5_wp, 0.5_wp, -1.0_wp/3, -1.0_wp/3, -1.0_wp/3]
        real(wp)              :: r(5), jac(3,natoms,3), dh(2,2,3), delta(3), tors, hydrogen, hoop
        integer               :: i, j
        logical               :: valid
        u = ieee_value(0.0_wp, ieee_quiet_nan); ug=u(1,1)
        if( igrad < 0 .or. igrad > 1 .or. .not.all(ieee_is_finite(x)) ) return
        call ordered_pair_distances(x, left, right, r)
        if( minval(r) <= tiny(1.0_wp) ) return
        jac = 0
        do i=1, 5
            delta             = weights(i)*angstrom_to_bohr*(x(left(i),:)-x(right(i),:))/r(i)
            jac(1,left(i),:)  = jac(1,left(i),:)+delta
            jac(1,right(i),:) = jac(1,right(i),:)-delta
        enddo
        call torsion_jacobian(x, [1, 2, 3, 4], tors, jac(2,:,:), valid)
        if( .not.valid ) return
        call torsion_jacobian(x, [8, 2, 3, 9], hydrogen, jac(3,:,:), valid)
        if( .not.valid ) return
        hoop       = atan2(sin(tors-hydrogen), cos(tors-hydrogen))
        jac(3,:,:) = jac(2,:,:)-jac(3,:,:)
        call diabatic_hamiltonian(dot_product(weights, r)*angstrom_to_bohr, tors, hoop, u, dh)
        u  = u*hartree_to_electronvolt
        ug = 0
        if( igrad == 0 ) return
        if( abs(abs(hoop)-acos(-1.0_wp)) <= 16*epsilon(hoop) )then
            ug = ieee_value(0.0_wp, ieee_quiet_nan)
            return
        endif
        do i=1, 2
            do j=1, 2
                ug(i,j,:,:) = hartree_to_electronvolt*(dh(i,j,1)*jac(1,:,:)+dh(i,j,2)*jac(2,:,:)+dh(i,j,3)*jac(3,:,:))
            enddo
        enddo
    end subroutine evaluate

    !> @brief Differentiate the signed angle between the two planes of a four-atom torsion.
    pure subroutine torsion_jacobian( x, atoms, angle, jac, valid )
        use chempeslib_geometry, only: cross_product_3d
        real(wp), intent(in)  :: x(14,3)
        integer, intent(in)   :: atoms(4)
        real(wp), intent(out) :: angle, jac(:,:)
        logical, intent(out)  :: valid
        real(wp)              :: a(3), b(3), c(3), n(3), m(3), length
        integer               :: i, j, k, l
        i     = atoms(1); j=atoms(2); k=atoms(3); l=atoms(4)
        a     = x(j,:)-x(i,:); b=x(k,:)-x(j,:); c=x(l,:)-x(k,:)
        n     = cross_product_3d(a, b); m=cross_product_3d(b, c); length=norm2(b)
        valid = min(dot_product(n, n), dot_product(m, m), length)>tiny(length)
        angle = 0; jac=0
        if( .not.valid ) return
        angle    = atan2(dot_product(cross_product_3d(n, m), b/length), dot_product(n, m))
        jac(i,:) = -length*n/dot_product(n, n)
        jac(l,:) = length*m/dot_product(m, m)
        jac(j,:) = -(1+dot_product(a, b)/length**2)*jac(i,:)+dot_product(c, b)/length**2*jac(l,:)
        jac(k,:) = -jac(i,:)-jac(j,:)-jac(l,:)
    end subroutine torsion_jacobian
end module chempeslib_psb3_marsili_2020_dpem_pes

!> @brief Expose the PSB3 matrix and Cartesian derivatives through the Python-facing DPEM entry point.
subroutine dpem( x, igrad, u, ug )
    use chempeslib_psb3_marsili_2020_dpem_pes, only: evaluate
    use chempeslib_kinds,                      only: wp
    implicit none
    integer, parameter    :: natoms = 14, nstates=2
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: u(nstates,nstates), ug(nstates,nstates,natoms,3)
    call evaluate(x, igrad, u, ug)
end subroutine dpem
