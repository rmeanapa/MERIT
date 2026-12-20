! System:                        C2H2Cl
! Functional form:               Fundamental-invariant neural network ensemble
! Common name:                   Cl + acetylene FI-NN
! Reference:                     Y. Bai et al., Nature Communications 16, 2732 (2025), doi:10.1038/s41467-025-58121-w
! Number of derivatives:         0
! Number of bodies:              5
! Number of electronic surfaces: 1
! Interface:                     PES
! Data file:                     Five author-supplied networks embedded at build time
! Notes:                         Cl + acetylene addition and roaming H abstraction to HCl + C2H.

!> @brief Evaluate the five-network Cl + acetylene reactive ground-state fit.
module merit_c2h2cl_fi_nn_2025_pes
    use merit_kinds, only: wp, sp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Transform the ten distances in Cl,H,H,C,C order into symmetry-invariant inputs.
    pure subroutine descriptors( x, p )
        use merit_geometry, only: all_pair_distances
        real(wp), intent(in)  :: x(5,3)
        real(wp), intent(out) :: p(16)
        real(wp)              :: r(10)
        call all_pair_distances(x, r)
        ! The released evaluator rounds the Morse coordinates and cube-root exponent in binary32.
        r        = exp(-0.5_sp*real(r, sp))
        p(1)     = r(1)+r(2)
        p(2)     = r(3)+r(4)
        p(3)     = sum(r(6:9))
        p(4)     = r(1)**2+r(2)**2
        p(5)     = r(3)**2+r(4)**2
        p(6)     = sum(r(6:9)**2)
        p(7)     = r(1)*(r(6)+r(7))+r(2)*(r(8)+r(9))
        p(8)     = r(3)*(r(6)+r(8))+r(4)*(r(7)+r(9))
        p(9)     = r(6)*r(7)+r(8)*r(9)
        p(10)    = r(6)*r(8)+r(7)*r(9)
        p(11)    = sum(r(6:9)**3)
        p(12)    = r(1)*(r(6)**2+r(7)**2)+r(2)*(r(8)**2+r(9)**2)
        p(13)    = r(3)*(r(6)**2+r(8)**2)+r(4)*(r(7)**2+r(9)**2)
        p(14)    = r(1)*r(3)*r(6)+r(1)*r(4)*r(7)+r(2)*r(3)*r(8)+r(2)*r(4)*r(9)
        p(15)    = r(5)
        p(16)    = r(10)
        p(4:10)  = sqrt(p(4:10))
        p(11:14) = p(11:14)**real(1.0_sp/3.0_sp, wp)
    end subroutine descriptors

    !> @brief Return the ensemble mean on the release's absolute electronic energy scale in eV.
    subroutine evaluate( x, igrad, p, g, d, status )
        use merit_c2h2cl_parameters, only: ranges, weights
        use merit_status,            only: merit_status_t, status_derivative_unavailable
        use merit_units,             only: hartree_to_electronvolt
        real(wp), intent(in)  :: x(5,3)
        integer, intent(in)   :: igrad
        real(wp), intent(out) :: p(1), g(1,5,3), d(1,1,5,3)
        type(merit_status_t), optional, intent(out) :: status
        real(wp), parameter :: fit_zero = -536.9101955_sp, fit_scale = 27.2114_sp
        real(wp)            :: inputs(16), layer(51), hidden(51), result
        integer             :: fit, node, start
        p = 0; g = 0; d = 0
        call descriptors(x, inputs)
        do fit = 1, 5
            layer(1:16) = 2*(inputs-ranges(1, :16, fit))/(ranges(2, :16, fit)-ranges(1, :16, fit))-1
            layer(17)   = 1
            do node = 1, 50
                start        = 17*(node-1)+1
                hidden(node) = dot_product(layer(:17), weights(start:start+16, fit))
            enddo
            hidden(:50) = hidden(:50)/sqrt(1+hidden(:50)**2)
            hidden(51)  = 1
            do node = 1, 50
                start       = 851+51*(node-1)
                layer(node) = dot_product(hidden, weights(start:start+50, fit))
            enddo
            layer(:50) = layer(:50)/sqrt(1+layer(:50)**2)
            layer(51)  = 1
            result     = dot_product(layer, weights(3401:, fit))
            p          = p+(result+1)*(ranges(2, 17, fit)-ranges(1, 17, fit))/2+ranges(1, 17, fit)
        enddo
        p = (p/(5*fit_scale)+fit_zero)*hartree_to_electronvolt
        if( present(status) )then
            call status%clear()
            if( igrad /= 0 ) call status%set(status_derivative_unavailable, "Cl + acetylene provides energy only")
        endif
    end subroutine evaluate
end module merit_c2h2cl_fi_nn_2025_pes

!> @brief Expose Cl + acetylene through the Python-facing PES entry point.
subroutine pes( x, igrad, p, g, d )
    use merit_kinds,                 only: wp
    use merit_c2h2cl_fi_nn_2025_pes, only: evaluate
    implicit none
    integer, parameter    :: natoms = 5, nstates = 1
    integer, intent(in)   :: igrad
    real(wp), intent(in)  :: x(natoms,3)
    real(wp), intent(out) :: p(nstates), g(nstates,natoms,3), d(nstates,nstates,natoms,3)
    call evaluate(x, igrad, p, g, d)
end subroutine pes
