module merit_mbx_polynomial_graph
    use merit_kinds, only: wp
    implicit none
    private
    public :: apply

    contains

    !> @brief Evaluate an ordered block of polynomial additions and multiplications.
    subroutine apply( work, offset, operands )
        real(wp), intent(inout) :: work(:)
        integer, intent(inout)  :: offset
        integer, intent(in)     :: operands(:)
        integer                 :: i, left, right
        do i=1, size(operands), 2
            left   = operands(i); right = operands(i+1)
            offset = offset+1
            if( left < 0 )then
                work(offset) = work(-left)*work(right)
            else
                work(offset) = work(left)+work(right)
            endif
        enddo
    end subroutine apply
end module merit_mbx_polynomial_graph
