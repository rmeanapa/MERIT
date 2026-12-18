! System:                        NH3
! Functional form:               Two-state polynomial fit without experimental dissociation shifts
! Common name:                   ANT nh3potnocg
! Reference:                     Li, Valero and Truhlar, Theor. Chem. Acc. 118, 9–24 (2007)
! Number of derivatives:         1
! Number of bodies:              4
! Number of electronic surfaces: 2
! Interface:                     DPEM
! Data file:                     Embedded in merit_nh3_ffw
! Notes:                         N,H,H,H in angstrom. ANT 2023.B, doi:10.5281/zenodo.10011563

!> @brief Describe ammonia photodissociation without empirical asymptotic shifts.
module merit_nh3_ant_noc_2023_dpem_pes
    use merit_nh3_ffw, only: pot
    use merit_kinds,   only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Evaluate the NH3_ANT_NOC_2023 diabatic potential matrix for NH3.
    subroutine evaluate( x, igrad, u, ug, status )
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
        real(wp), intent(out) :: u(nstates,nstates)
        real(wp), intent(out) :: ug(nstates,nstates,natoms,3)
        real(wp)              :: v1, v2, u11, u12, u22
        real(wp)              :: tx(12), gu11(12), gu12(12), gu22(12)
        real(wp)              :: gv1(12), gv2(12)
        real(wp)              :: dudx(nstates,nstates,12)
        integer               :: iatom, idir, j
        !initialize
        u = 0.e0_wp; ug = 0.e0_wp
        do iatom=1, natoms
            do idir=1, 3
                j     = (iatom-1)*3+idir
                tx(j) = x(iatom,idir)/bohr_to_angstrom
            enddo
        enddo
        call pot(tx, u11, u22, u12, v1, v2, gu11, gu22, gu12, gv1, gv2, .false.)
        u(1,1)      = u11*hartree_to_electronvolt
        u(1,2)      = u12*hartree_to_electronvolt
        u(2,1)      = u12*hartree_to_electronvolt
        u(2,2)      = u22*hartree_to_electronvolt
        dudx(1,1,:) = gu11(:)*hartree_per_bohr_to_ev_per_angstrom
        dudx(2,2,:) = gu22(:)*hartree_per_bohr_to_ev_per_angstrom
        dudx(1,2,:) = gu12(:)*hartree_per_bohr_to_ev_per_angstrom
        dudx(2,1,:) = gu12(:)*hartree_per_bohr_to_ev_per_angstrom
        do iatom=1, natoms
            do idir=1, 3
                j                  = (iatom-1)*3+idir
                ug(:,:,iatom,idir) = dudx(:,:,j)
            enddo
        enddo
    end subroutine evaluate
end module merit_nh3_ant_noc_2023_dpem_pes

!> @brief Expose NH3_ANT_NOC_2023 through the Python-facing DPEM entry point.
subroutine dpem( x, igrad, u, ug )
    use merit_nh3_ant_noc_2023_dpem_pes, only: evaluate
    use merit_kinds,                     only: wp
    implicit none
    integer, parameter    :: natoms  = 4
    integer, parameter    :: nstates = 2
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: u(nstates,nstates)
    real(wp), intent(out) :: ug(nstates,nstates,natoms,3)
    call evaluate(x, igrad, u, ug)
end subroutine dpem
