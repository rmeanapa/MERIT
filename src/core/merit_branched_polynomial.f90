!> @brief Evaluate local valence polynomials for a central atom with three neighbors.
module merit_branched_polynomial
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_branched_polynomial

    contains

    !> @brief Evaluate a six-coordinate expansion in bohr and radians with a Cartesian gradient.
    subroutine evaluate_branched_polynomial( x, igrad, reference, powers, weights, p, g, d, status )
        use merit_geometry,             only: cross_product_3d, transform_internal_gradient_to_cartesian
        use merit_internal_coordinates, only: branched_tetratomic_coordinates
        use merit_polynomials,          only: evaluate_shifted_polynomial
        use merit_status,               only: merit_status_t, status_derivative_unavailable, status_invalid_input
        use merit_units,                only: angstrom_to_bohr, hartree_to_electronvolt
        real(wp), intent(in)  :: x(4,3), reference(6), weights(:)
        integer, intent(in)   :: igrad, powers(:,:)
        real(wp), intent(out) :: p(1), g(1,4,3), d(1,1,4,3)
        type(merit_status_t), optional, intent(out) :: status
        real(wp) :: q(6), delta(6), jac(6,12), slope(1,6), term, axis(3), bond(3), normal(3,2)
        real(wp) :: length, cosine, sine
        integer  :: i, j, k, n, col
        p = 0; g = 0; d = 0
        if( present(status) ) call status%clear()
        if( igrad < 0 .or. igrad > 1 )then
            if( present(status) ) call status%set(status_derivative_unavailable, 'Only energy and gradient available')
            return
        endif
        axis = x(2,:)-x(1,:)
        do i=1, 2
            normal(:,i) = cross_product_3d(x(i+2,:)-x(1,:), axis)
            if( norm2(normal(:,i)) <= epsilon(1.0_wp) )then
                if( present(status) ) call status%set(status_invalid_input, 'Undefined bond angle or torsion')
                return
            endif
        enddo
        call branched_tetratomic_coordinates(x, 1, 2, 3, 4, q)
        ! Fit order is two substituent bonds, central axis, two angles and azimuth difference.
        q      = q([2,4,1,3,5,6])
        q(1:3) = q(1:3)*angstrom_to_bohr
        p      = evaluate_shifted_polynomial(q, reference, powers, weights)*hartree_to_electronvolt
        if( igrad == 0 ) return
        ! Differentiate monomials without dividing by displacements at the expansion point.
        slope = 0
        delta = q-reference
        do k=1, size(weights)
            do j=1, 6
                n = powers(j,k)
                if( n == 0 ) cycle
                term = weights(k)*n*delta(j)**(n-1)
                do i=1, 6
                    if( i /= j ) term = term*delta(i)**powers(i,k)
                enddo
                slope(1,j) = slope(1,j)+term
            enddo
        enddo
        jac        = 0
        length     = norm2(axis)
        axis       = axis/length
        jac(3,4:6) = axis
        do i=1, 2
            col                = 3*(i+1)+1
            bond               = x(i+2,:)-x(1,:)
            bond               = bond/norm2(bond)
            cosine             = dot_product(axis, bond)
            sine               = norm2(cross_product_3d(axis, bond))
            jac(i,col:col+2)   = bond
            jac(i+3,col:col+2) = (cosine*bond-axis)/(sine*norm2(x(i+2,:)-x(1,:)))
            jac(i+3,4:6)       = (cosine*axis-bond)/(sine*length)
            jac(6,col:col+2)   = (2*i-3)*normal(:,i)*length/dot_product(normal(:,i), normal(:,i))
            jac(6,4:6)         = jac(6,4:6)-jac(6,col:col+2)*dot_product(axis, x(i+2,:)-x(1,:))/length
        enddo
        jac(:,1:3) = -jac(:,4:6)-jac(:,7:9)-jac(:,10:12)
        jac(1:3,:) = jac(1:3,:)*angstrom_to_bohr
        call transform_internal_gradient_to_cartesian(slope*hartree_to_electronvolt, jac, g)
    end subroutine evaluate_branched_polynomial
end module merit_branched_polynomial
