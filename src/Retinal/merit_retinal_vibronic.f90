! Retinal two-state diabatic model in the published vibrational coordinates.
module merit_retinal_vibronic
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate

    contains

    !> @brief Evaluate both diabatic states, their coupling and native-coordinate derivatives in eV.
    subroutine evaluate( q, h, dh )
        real(wp), intent(in)  :: q(2)
        real(wp), intent(out) :: h(2,2), dh(2,2,2)
        real(wp)              :: twist, harmonic
        twist     = 1.0_wp - cos(q(1))
        harmonic  = 0.095_wp*q(2)**2
        h(1,1)    = 1.8_wp*twist + harmonic
        h(2,2)    = 2.48_wp - 0.545_wp*twist + harmonic + 0.1_wp*q(2)
        h(1,2)    = 0.19_wp*q(2)
        dh(1,1,:) = [1.8_wp*sin(q(1)), h(1,2)]
        dh(2,2,:) = [-0.545_wp*sin(q(1)), h(1,2) + 0.1_wp]
        dh(1,2,:) = [0.0_wp, 0.19_wp]
        h(2,1)    = h(1,2)
        dh(2,1,:) = dh(1,2,:)
    end subroutine evaluate
end module merit_retinal_vibronic
