!   System:                        NH3
!   Functional form:               polynomial 2x2 diabatic fit
!   Common name:                   NH3 (code 1, not as optimized as code
!   Number of derivatives:         1
!   Number of bodies:              4
!   Number of electronic surfaces: 2
!   Interface:                     Section-2
!  Notes: This set of coupled potentials is from Ref. 2.  The earlier
!  potentials in  Ref. 1 are not included in POTLIB because they are
!  not recommended.  The potential routines give the ground (U11) and
!  first singlet excited (U22) diabats, the diabatic coupling (U12),
!  the ground (V1) and first singlet excited (V2) adiabats, and the
!  Cartesian gradients of U11, U22, U12, V1, and V2.
!  This potential has additional correction terms used for fitting
!  to the experimental dissociation limits.
!  This is code 1 for the ammonia potentials and diabatic coupling.
!  Code 1 differs from code 2 in the order in which the terms are
!  evaluated and so these two codes give slightly different answers
!  due to roundoff; both are correct within the limits of round off
!  error.  Code 2 is more efficient than code 1 (it runs faster).
!  For the convenience of users who may wish to modify the potential,
!  we include both versions in POTLIB.  We recommend using code 2 for
!  applications because it runs faster.
! References:
!      1) Nangia, S.; Truhlar, D.G. J. Chem. Phys. 2006, 124, 124309
!      2) Li, Z.H.; Valero, R., Truhlar, D.G. Theor. Chem. Acc. 2007,
!         118, 9-24.
!  Units:
!       energies    - hartrees
!       coordinates - bohrs
!  Input, Output: in atomic unit
!  All distances are in bohr
!  All energies are in hartree
!  All gradients are in hartree/bohr
!  Format for   Xcart
!  Xcart(1:3)   is N
!  Xcart(4:6)   is H1
!  Xcart(7:9)   is H2
!  Xcart(10:12) is H3

!> @brief Implement NH3_GEN_FFW1_2006, a potential energy surface for NH3.
module merit_nh3_gen_ffw1_2006_pes
    use merit_linear_algebra, only: symmetric_eigendecomposition
    use merit_nh3_ffw,        only: pot
    use merit_kinds,          only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Evaluate the NH3_GEN_FFW1_2006 potential energy surface for NH3.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_status, only: merit_status_t
        use merit_units,  only: hartree_per_bohr_to_ev_per_angstrom
        use merit_units,  only: bohr_to_angstrom, hartree_to_electronvolt
        use merit_kinds,  only: wp
        implicit none
        type(merit_status_t), intent(out), optional :: status
        ! number of electronic state
        integer, parameter    :: nstates = 2
        integer, parameter    :: natoms  = 4
        integer, intent(in)   :: igrad
        real(wp), intent(in)  :: x(natoms,3)
        real(wp), intent(out) :: p(nstates), g(nstates,natoms,3)
        real(wp), intent(out) :: d(nstates,nstates,natoms,3)
        real(wp)              :: v1, v2, u11, u12, u22
        real(wp)              :: tx(12), gu11(12), gu12(12), gu22(12)
        real(wp)              :: gv1(12), gv2(12)
        real(wp)              :: u(nstates,nstates), dudx(nstates,nstates,12)
        real(wp)              :: t(nstates,nstates)
        real(wp)              :: tmpmat(nstates,nstates)
        real(wp)              :: hx(nstates,nstates,12), gx(nstates,12)
        integer               :: iatom, idir, i, j, k
        !initialize
        u = 0.e0_wp; p = 0.e0_wp; g = 0.e0_wp; d = 0.e0_wp
        do iatom=1, natoms
            do idir=1, 3
                j     = (iatom-1)*3+idir
                tx(j) = x(iatom,idir)/bohr_to_angstrom
            enddo
        enddo
        call pot(tx, u11, u22, u12, v1, v2, gu11, gu22, gu12, gv1, gv2, .true.)
        u(1,1) = u11*hartree_to_electronvolt
        u(1,2) = u12*hartree_to_electronvolt
        u(2,1) = u12*hartree_to_electronvolt
        u(2,2) = u22*hartree_to_electronvolt
        hx     = 0.0_wp
        call symmetric_eigendecomposition(u, p, t)
        dudx(1,1,:) = gu11(:)*hartree_per_bohr_to_ev_per_angstrom
        dudx(2,2,:) = gu22(:)*hartree_per_bohr_to_ev_per_angstrom
        dudx(1,2,:) = gu12(:)*hartree_per_bohr_to_ev_per_angstrom
        dudx(2,1,:) = gu12(:)*hartree_per_bohr_to_ev_per_angstrom
        do i=1, 12
            tmpmat(:,:) = dudx(:,:,i)
            tmpmat      = matmul(transpose(t), matmul(tmpmat, t))
            do j=1, nstates
                do k=j+1, nstates
                    if( (p(k)-p(j)) > 1.e-8_wp )then
                        hx(j,k,i) = tmpmat(j,k)/(p(k)-p(j))
                    else
                        hx(j,k,i) = tmpmat(j,k)/1.e-8_wp
                    endif
                    hx(k,j,i) = -hx(j,k,i)
                enddo
            enddo
            do j=1, nstates
                gx(j,i) = tmpmat(j,j)
            enddo
        enddo
        do iatom=1, natoms
            do idir=1, 3
                j                 = (iatom-1)*3+idir
                g(:,iatom,idir)   = gx(:,j)
                d(:,:,iatom,idir) = hx(:,:,j)
            enddo
        enddo
    end subroutine evaluate
end module merit_nh3_gen_ffw1_2006_pes

!> @brief Expose NH3_GEN_FFW1_2006 through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_nh3_gen_ffw1_2006_pes, only: evaluate
    use merit_kinds,                 only: wp
    implicit none
    integer, parameter    :: natoms  = 4
    integer, parameter    :: nstates = 2
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates)
    real(wp), intent(out) :: g(nstates,natoms,3)
    real(wp), intent(out) :: d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
