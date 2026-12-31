! Generated from the released MBX 0e01b75b sources x1b_A1B2_deg4_v1x.cpp and poly_1b_A1B2_deg4_v1x.cpp.
module merit_mbx_fit_co2
    use merit_mbx_polynomial_graph, only: apply
    use merit_kinds, only: wp
    implicit none
    private
    public :: fit
    real(wp), parameter :: coeff0(21) = [ &
        -1.645734441711526e+01_wp, -2.811519309501759e+01_wp, 2.812464786974462e+00_wp, &
        -1.037329541815288e+00_wp, 7.711862844029446e-01_wp, 7.913896321274219e-01_wp, &
        3.005541855414814e-03_wp, -1.222605763830645e-02_wp, 1.239401252785214e-02_wp, &
        -3.582498850688396e-02_wp, 1.057324226557168e-02_wp, -5.356166050348692e-03_wp, &
        -6.550258588146693e-05_wp, 8.832821683619509e-06_wp, -3.433335550453666e-05_wp, &
        1.765975011972418e-05_wp, 1.118169151448979e-04_wp, -1.924761970754873e-05_wp, &
        4.119019009196602e-05_wp, 1.144904322884920e-05_wp, 1.134739977303551e-05_wp ]
    integer, parameter :: op0(122) = [ &
        -24, 3, 35, 15, -36, 3, 8, 37, -38, 3, -18, 3, &
        40, 12, -41, 3, 7, 42, -43, 3, -22, 3, 45, 11, &
        -46, 3, -17, 2, -21, 3, 48, 49, 50, 10, -51, 2, &
        9, 47, 53, 52, -54, 2, -20, 3, 56, 13, -57, 3, &
        -19, 2, -16, 3, 59, 60, 61, 14, -62, 2, 6, 58, &
        64, 63, -65, 2, -23, 2, 67, 60, 68, 14, -69, 2, &
        -17, 1, 71, 59, 72, 49, 73, 10, -74, 1, 9, 47, &
        76, 70, 77, 75, -78, 1, -25, 40, 80, 12, -81, 3, &
        -25, 45, -16, 2, 5, 39, -85, 3, 4, 44, 87, 55, &
        -88, 2, 86, 89, 4, 44, 91, 66, 92, 79, -93, 1, &
        90, 94 ]

    contains

    !> @brief Evaluate the MB-nrg permutationally invariant polynomial in kcal/mol.
    function fit( xyz ) result(energy)
        real(wp), intent(in) :: xyz(:,:)
        real(wp) :: energy, r
        real(wp) :: sites(3,5)
        real(wp), allocatable :: work(:)
        integer :: offset
        sites(:,1:3) = xyz
        allocate(work(95))
        r = norm2(sites(:,1)-sites(:,2))
        work(1) = exp(1.205203215552125e+00_wp*(4.735980599672855e+00_wp-r))
        r = norm2(sites(:,1)-sites(:,3))
        work(2) = exp(1.205203215552125e+00_wp*(4.735980599672855e+00_wp-r))
        r = norm2(sites(:,2)-sites(:,3))
        work(3) = exp(1.361445498514881e-01_wp*(4.280371549403782e+01_wp-r))
        work(4:24) = coeff0
        work(25) = 2.0_wp
        offset = 34
        call apply(work, offset, op0)
        energy = work(95)
    end function fit
end module merit_mbx_fit_co2
