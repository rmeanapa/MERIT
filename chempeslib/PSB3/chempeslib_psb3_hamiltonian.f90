! Two-state, three-mode protonated Schiff base Hamiltonian (QuantumModelLib PSB3 option 1).
module chempeslib_psb3_hamiltonian
    use chempeslib_kinds,        only: wp
    use chempeslib_legacy_units, only: energy => published_hartree_to_kcal_mol
    implicit none
    private
    public :: diabatic_hamiltonian

    contains

    !> @brief Return the symmetric Hamiltonian in hartree and its internal-coordinate derivatives.
    pure subroutine diabatic_hamiltonian( bla_bohr, torsion, hoop, h, dh )
        real(wp), intent(in)  :: bla_bohr, torsion, hoop
        real(wp), intent(out) :: h(2,2), dh(2,2,3)
        ! Reproduce the unit convention of the QuantumModelLib atomic-unit interface.
        real(wp), parameter :: length = 0.52917721067121_wp, depth = 2000.0_wp
        real(wp), parameter :: alpha  = sqrt(3733.5_wp/(2*depth)), beta = sqrt(1097.19_wp/(2*depth))
        real(wp)            :: x, angle, s, c, p, q, m, n, ct, wag
        x         = bla_bohr*length
        angle     = torsion-hoop/2
        s         = sin(angle); c = cos(angle)
        p         = exp(-alpha*(x-0.025079167_wp)); q = exp(-beta*(x-0.0912615_wp))
        m         = depth*(p-1)**2+54.633_wp; n = depth*(q-1)**2
        ct        = 437.068_wp*x*x+16.7317_wp*x+7.35468_wp
        wag       = 155.749_wp*sin(hoop/4)**2
        h(1,1)    = s*s*m+3.8008_wp*cos(angle/2)**2+c*c*n+wag
        h(2,2)    = (1+5.95221_wp*s*s)*ct+88.517_wp*c*c+wag
        h(1,2)    = 24.0358_wp*sin(2*angle)
        h(2,1)    = h(1,2)
        dh(1,1,1) = -2*depth*(s*s*(p-1)*alpha*p+c*c*(q-1)*beta*q)*length
        dh(2,2,1) = (1+5.95221_wp*s*s)*(2*437.068_wp*x+16.7317_wp)*length
        dh(1,2,1) = 0; dh(2,1,1) = 0
        dh(1,1,2) = 2*s*c*(m-n)-3.8008_wp*s/2
        dh(2,2,2) = 2*s*c*(5.95221_wp*ct-88.517_wp)
        dh(1,2,2) = 2*24.0358_wp*cos(2*angle); dh(2,1,2) = dh(1,2,2)
        dh(:,:,3) = -dh(:,:,2)/2
        dh(1,1,3) = dh(1,1,3)+155.749_wp*sin(hoop/2)/4
        dh(2,2,3) = dh(2,2,3)+155.749_wp*sin(hoop/2)/4
        h         = h/energy; dh = dh/energy
    end subroutine diabatic_hamiltonian
end module chempeslib_psb3_hamiltonian
