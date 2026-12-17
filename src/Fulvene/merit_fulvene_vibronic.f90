! Fulvene two-state diabatic model in the published vibrational coordinates.
module merit_fulvene_vibronic
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate
    real(wp), parameter :: omega(30) = [ &
        0.0261_wp, 0.0453_wp, 0.06174_wp, 0.0776_wp, 0.0856_wp, &
        0.0875_wp, 0.09489_wp, 0.09766_wp, 0.10603_wp, 0.11074_wp, &
        0.11154_wp, 0.11242_wp, 0.11739_wp, 0.12811_wp, 0.12909_wp, &
        0.14578_wp, 0.14629_wp, 0.16851_wp, 0.18011_wp, 0.18285_wp, &
        0.19361_wp, 0.2031_wp, 0.20964_wp, 0.22047_wp, 0.41409_wp, &
        0.42437_wp, 0.42759_wp, 0.4279_wp, 0.43081_wp, 0.43248_wp]
    real(wp), parameter :: kappa_1(30) = [ &
        0.0_wp, 0.0_wp, 0.0_wp, 0.0_wp, 0.0_wp, &
        -0.00799_wp, 0.0_wp, 0.0_wp, 0.0_wp, 0.0_wp, &
        0.0_wp, 0.0_wp, 0.00608_wp, 0.0_wp, 0.00487_wp, &
        0.0_wp, -0.01463_wp, 0.0_wp, 0.0_wp, -0.01265_wp, &
        -0.00096_wp, -0.00421_wp, 0.0_wp, -0.0009_wp, 0.00464_wp, &
        0.0_wp, 0.0_wp, 0.01287_wp, 0.0_wp, 0.05083_wp]
    real(wp), parameter :: kappa_2(30) = [ &
        0.0_wp, 0.0_wp, 0.0_wp, 0.0_wp, 0.0_wp, &
        -0.16463_wp, 0.0_wp, 0.0_wp, 0.0_wp, 0.0_wp, &
        0.0_wp, 0.0_wp, 0.16902_wp, 0.0_wp, 0.2087_wp, &
        0.0_wp, -0.19129_wp, 0.0_wp, 0.0_wp, 0.12386_wp, &
        -0.06968_wp, -0.38302_wp, 0.0_wp, 0.49293_wp, -0.05766_wp, &
        0.0_wp, 0.0_wp, 0.0164_wp, 0.0_wp, 0.03264_wp]
    real(wp), parameter :: coupling(30) = [ &
        0.0_wp, -0.02235_wp, 0.0_wp, 0.0_wp, 0.0_wp, &
        0.0_wp, 0.0_wp, 0.0_wp, -0.14659_wp, 0.0_wp, &
        0.0_wp, 0.0_wp, 0.0_wp, 0.04999_wp, 0.0_wp, &
        0.02678_wp, 0.0_wp, -0.07546_wp, -0.14017_wp, 0.0_wp, &
        0.0_wp, 0.0_wp, 0.04228_wp, 0.0_wp, 0.0_wp, &
        0.00122_wp, 0.00416_wp, 0.0_wp, -0.00788_wp, 0.0_wp]

    contains

    !> @brief Evaluate both diabatic states, their coupling and native-coordinate derivatives in eV.
    subroutine evaluate( q, h, dh )
        real(wp), intent(in)  :: q(30)
        real(wp), intent(out) :: h(2,2), dh(2,2,30)
        real(wp)              :: slope(30), harmonic
        slope     = omega*q
        harmonic  = 0.5_wp*dot_product(slope, q)
        h(1,1)    = harmonic + dot_product(kappa_1, q)
        h(2,2)    = harmonic + dot_product(kappa_2, q) + 4.16142_wp
        h(1,2)    = dot_product(coupling, q)
        dh(1,1,:) = slope + kappa_1
        dh(2,2,:) = slope + kappa_2
        dh(1,2,:) = coupling
        h(2,1)    = h(1,2)
        dh(2,1,:) = dh(1,2,:)
    end subroutine evaluate
end module merit_fulvene_vibronic
