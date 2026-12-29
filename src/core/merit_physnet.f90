!> @brief Evaluate reusable PhysNet interaction and output blocks without surface-owned weights.
module merit_physnet
    use merit_kinds, only: wp
    implicit none
    private
    public :: physnet_block_t, physnet_residual_t, physnet_forward_block
    integer, parameter, public :: physnet_features = 128, physnet_radial_basis = 64
    type :: physnet_residual_t
    real(wp) :: dense_weight(128,128), dense_bias(128)
    real(wp) :: output_weight(128,128), output_bias(128)
    end type physnet_residual_t
    type :: physnet_block_t
    real(wp) :: radial_weight(128,64)
    real(wp) :: central_weight(128,128), central_bias(128)
    real(wp) :: neighbor_weight(128,128), neighbor_bias(128)
    type(physnet_residual_t) :: interaction_residual(3)
    real(wp) :: update_weight(128,128), update_bias(128), gate(128)
    type(physnet_residual_t) :: atomic_residual(2), output_residual
    real(wp) :: output_weight(2,128)
    end type physnet_block_t

    contains

    !> @brief Apply the shifted softplus activation used by the PhysNet release.
    pure elemental function shifted_softplus( value ) result( activated )
        real(wp), intent(in) :: value
        real(wp)             :: activated
        if( value > 0.0_wp )then
            activated = value+log(1.0_wp+exp(-value))-log(2.0_wp)
        else
            activated = log(1.0_wp+exp(value))-log(2.0_wp)
        endif
    end function shifted_softplus

    !> @brief Apply one preactivated two-layer residual transformation.
    pure subroutine apply_residual( features, parameters )
        real(wp), intent(inout) :: features(128)
        type(physnet_residual_t), intent(in)   :: parameters
        real(wp) :: hidden(128)
        hidden   = shifted_softplus(matmul(parameters%dense_weight, shifted_softplus(features))+ parameters%dense_bias)
        features = features+matmul(parameters%output_weight, hidden)+parameters%output_bias
    end subroutine apply_residual

    !> @brief Apply one PhysNet message-passing block to directed atomic pairs.
    pure subroutine physnet_forward_block( features, radial, pair_i, pair_j, parameters, energy, charge )
        real(wp), intent(inout) :: features(:,:)
        real(wp), intent(in)    :: radial(:,:)
        integer, intent(in)     :: pair_i(:), pair_j(:)
        type(physnet_block_t), intent(in)   :: parameters
        real(wp), intent(inout) :: energy(:), charge(:)
        real(wp)                :: activated(128,size(features, 2))
        real(wp)                :: central(128,size(features, 2)), neighbor(128,size(features, 2))
        real(wp)                :: message(128,size(features, 2)), output(2)
        integer                 :: atom, pair, layer
        activated = shifted_softplus(features)
        do atom = 1, size(features, 2)
            central(:,atom) = shifted_softplus(matmul(parameters%central_weight, activated(:,atom))+ &
                & parameters%central_bias)
            neighbor(:,atom) = shifted_softplus(matmul(parameters%neighbor_weight, activated(:,atom))+ &
                & parameters%neighbor_bias)
        enddo
        message = central
        do pair = 1, size(pair_i)
            message(:,pair_i(pair)) = message(:,pair_i(pair))+ matmul(parameters%radial_weight, radial(:,pair))* &
                & neighbor(:,pair_j(pair))
        enddo
        do atom = 1, size(features, 2)
            do layer = 1, 3
                call apply_residual(message(:,atom), parameters%interaction_residual(layer))
            enddo
            features(:,atom) = parameters%gate*features(:,atom)+ matmul(parameters%update_weight, &
                & shifted_softplus(message(:,atom)))+parameters%update_bias
            do layer = 1, 2
                call apply_residual(features(:,atom), parameters%atomic_residual(layer))
            enddo
            activated(:,atom) = features(:,atom)
            call apply_residual(activated(:,atom), parameters%output_residual)
            output       = matmul(parameters%output_weight, shifted_softplus(activated(:,atom)))
            energy(atom) = energy(atom)+output(1)
            charge(atom) = charge(atom)+output(2)
        enddo
    end subroutine physnet_forward_block
end module merit_physnet
