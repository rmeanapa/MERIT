! System:                        CHFClBr
! Functional form:               bound quartic force field in nine normal coordinates
! Common name:                   QML CHFClBr bQFF
! Reference:                     QuantumModelLib 32f646a55d557c55c51c8a572c6d9dd5d0550203
! Number of derivatives:         1 analytic, 2 numerical in native coordinates
! Number of bodies:              5
! Number of electronic surfaces: 1
! Interface:                     native Q coordinates; no Cartesian mapping supplied
! Data file:                     none; QML coefficients are embedded
! Notes:                         Energy in Hartree, Q in bohr, derivatives per bohr.

!> @brief Evaluate the released CHFClBr quartic force field in its nine QML coordinates.
module merit_chfclbr_qml_bqff
    use merit_kinds,                  only: wp
    use merit_chfclbr_qff_parameters, only: quadratic, cubic, quartic, idx3, idx4
    implicit none
    private
    public :: evaluate_native
    real(wp), parameter :: mixed_scale = 4.25_wp

    contains

    !> @brief Return the QML energy, analytic Q gradient and optional numerical Q Hessian.
    pure subroutine evaluate_native( q, energy, gradient, hessian )
        real(wp), intent(in)            :: q(9)
        real(wp), intent(out)           :: energy, gradient(9)
        real(wp), intent(out), optional :: hessian(9,9)
        real(wp), parameter             :: step = 1.0e-5_wp
        real(wp)                        :: q_plus(9), q_minus(9), gradient_plus(9), gradient_minus(9), work
        integer                         :: index
        call evaluate_energy_gradient(q, energy, gradient)
        if( present(hessian) )then
            do index = 1, 9
                q_plus         = q; q_minus = q
                q_plus(index)  = q_plus(index)+step
                q_minus(index) = q_minus(index)-step
                call evaluate_energy_gradient(q_plus, work, gradient_plus)
                call evaluate_energy_gradient(q_minus, work, gradient_minus)
                hessian(:,index) = (gradient_plus-gradient_minus)/(2.0_wp*step)
            enddo
            hessian = 0.5_wp*(hessian+transpose(hessian))
        endif
    end subroutine evaluate_native

    !> @brief Contract the QML quadratic, bounded cubic and bounded quartic terms.
    pure subroutine evaluate_energy_gradient( q, energy, gradient )
        real(wp), intent(in)  :: q(9)
        real(wp), intent(out) :: energy, gradient(9)
        real(wp)              :: factor
        integer               :: index, indices(4)
        energy   = 0.5_wp*sum(quadratic*q*q)
        gradient = quadratic*q
        do index = 1, size(cubic)
            indices(:3) = idx3(:, index)
            factor      = cubic(index)/6.0_wp
            call add_term(3, indices, factor, q, energy, gradient)
        enddo
        do index = 1, size(quartic)
            indices = idx4(:, index)
            factor  = quartic(index)/24.0_wp
            call add_term(4, indices, factor, q, energy, gradient)
        enddo
    end subroutine evaluate_energy_gradient

    !> @brief Add one possibly damped QML polynomial and all nine partial derivatives.
    pure subroutine add_term( order, indices, coefficient, q, energy, gradient )
        integer, intent(in)     :: order, indices(4)
        real(wp), intent(in)    :: coefficient, q(9)
        real(wp), intent(inout) :: energy, gradient(9)
        real(wp)                :: polynomial, polynomial_derivative, exponent_derivative
        real(wp)                :: damping, exponent, term
        integer                 :: mode, slot, other
        logical                 :: mixed
        polynomial = 1.0_wp
        do slot = 1, order
            polynomial = polynomial*q(indices(slot))
        enddo
        damping = 1.0_wp
        mixed   = any(indices(1:order) /= indices(1))
        if( mixed )then
            exponent = 0.0_wp
            do slot = 1, order
                exponent = exponent+(q(indices(slot))/mixed_scale)**8
            enddo
            damping = exp(-exponent)
        endif
        term   = coefficient*polynomial*damping
        energy = energy+term
        do mode = 1, 9
            polynomial_derivative = 0.0_wp
            exponent_derivative   = 0.0_wp
            do slot = 1, order
                if( indices(slot) /= mode ) cycle
                exponent_derivative = exponent_derivative+8.0_wp*q(mode)**7/mixed_scale**8
                exponent            = 1.0_wp
                do other = 1, order
                    if( other /= slot ) exponent = exponent*q(indices(other))
                enddo
                polynomial_derivative = polynomial_derivative+exponent
            enddo
            if( .not. mixed ) exponent_derivative = 0.0_wp
            gradient(mode) = gradient(mode)+coefficient*damping* (polynomial_derivative-polynomial*exponent_derivative)
        enddo
    end subroutine add_term
end module merit_chfclbr_qml_bqff
