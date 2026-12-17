!> @brief Exercise repeated q-AQUA evaluations with changing cluster size.
program qaqua_driver
    use iso_fortran_env, only: real64
    use merit_qaqua,     only: evaluate
    implicit none
    integer :: n, i, ierr
    real(real64), allocatable :: x(:,:), gradient(:,:)
    real(real64) :: energy
    do
        read(*,*,iostat=ierr) n
        if( is_iostat_end(ierr) ) exit
        if( ierr /= 0 ) error stop 1
        allocate(x(n,3), gradient(n,3))
        do i = 1, n
            read(*,*) x(i,:)
        enddo
        call evaluate(x, energy, gradient, ierr)
        if( ierr /= 0 ) error stop 2
        write(*,*) energy
        do i = 1, n
            write(*,*) gradient(i,:)
        enddo
        deallocate(x, gradient)
    enddo
end program qaqua_driver
