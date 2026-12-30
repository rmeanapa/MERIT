! Native normal-mode Taylor expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_f2o_3
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 3
    integer, parameter :: idx1(6,46) = reshape([ &
        1, 1, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 1, 1, 1, 1, 0, 0, &
        1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, &
        1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 3, 0, 1, 1, 1, 1, 3, 3, &
        1, 1, 1, 2, 2, 0, 1, 1, 1, 2, 2, 3, 1, 1, 1, 3, 0, 0, &
        1, 1, 1, 3, 3, 0, 1, 1, 1, 3, 3, 3, 1, 1, 2, 2, 0, 0, &
        1, 1, 2, 2, 2, 2, 1, 1, 2, 2, 3, 0, 1, 1, 2, 2, 3, 3, &
        1, 1, 3, 0, 0, 0, 1, 1, 3, 3, 0, 0, 1, 1, 3, 3, 3, 0, &
        1, 1, 3, 3, 3, 3, 1, 2, 2, 0, 0, 0, 1, 2, 2, 2, 2, 0, &
        1, 2, 2, 2, 2, 3, 1, 2, 2, 3, 0, 0, 1, 2, 2, 3, 3, 0, &
        1, 2, 2, 3, 3, 3, 1, 3, 3, 0, 0, 0, 1, 3, 3, 3, 0, 0, &
        1, 3, 3, 3, 3, 0, 1, 3, 3, 3, 3, 3, 2, 2, 0, 0, 0, 0, &
        2, 2, 2, 2, 0, 0, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 0, &
        2, 2, 2, 2, 3, 3, 2, 2, 3, 0, 0, 0, 2, 2, 3, 3, 0, 0, &
        2, 2, 3, 3, 3, 0, 2, 2, 3, 3, 3, 3, 3, 3, 0, 0, 0, 0, &
        3, 3, 3, 0, 0, 0, 3, 3, 3, 3, 0, 0, 3, 3, 3, 3, 3, 0, &
        3, 3, 3, 3, 3, 3], [6,46])
    real(wp), parameter :: c1(46) = [ &
        2.32976803003000020e-06_wp, -7.27387676961666671e-09_wp, 1.82645753367500011e-11_wp, &
        3.57550769330833340e-14_wp, -3.12893911968055539e-16_wp, 3.38095156026666670e-16_wp, &
        2.41075066368750018e-15_wp, -2.70905945034583355e-13_wp, 1.90075904263541657e-15_wp, &
        5.87973802174166707e-14_wp, -8.32122194160833316e-15_wp, 4.59427172543333359e-11_wp, &
        -1.15219686224166659e-13_wp, -8.57850885027777730e-16_wp, -1.63684064551750010e-10_wp, &
        -5.29108422618749994e-15_wp, 3.83508402172500026e-12_wp, -2.99252881268749996e-14_wp, &
        -6.79905637900000016e-09_wp, -4.37106583909999992e-11_wp, 4.38104359619166676e-13_wp, &
        -1.15191360882708330e-15_wp, -2.54368792488999988e-08_wp, 1.13541354430833331e-12_wp, &
        -2.04824275085416690e-14_wp, 4.67628931804999973e-10_wp, -5.86130884602499966e-12_wp, &
        4.17029302235833353e-14_wp, -1.96320443164500011e-08_wp, 2.20368636171666652e-10_wp, &
        -1.14684782807083337e-12_wp, 2.86285763610000004e-15_wp, 7.83099246650000064e-06_wp, &
        2.11603567052083346e-10_wp, -1.54295206038888888e-15_wp, -3.00319138877916680e-12_wp, &
        1.64048415988541676e-14_wp, -1.68744436561500006e-07_wp, 1.29738706357750004e-09_wp, &
        -4.74257172161666675e-12_wp, 3.06604706660416673e-15_wp, 9.46316945240000032e-06_wp, &
        -5.28433885993333324e-08_wp, 1.13252134043749997e-10_wp, 1.33049784727499984e-13_wp, &
        -1.71879336052777778e-15_wp]

    contains

    !> @brief Evaluate energy and derivatives in released normal coordinates.
    pure subroutine evaluate_native( q, energy, gradient )
        real(wp), intent(in)  :: q(nq)
        real(wp), intent(out) :: energy, gradient(nq)
        energy = 0.0_wp
        gradient = 0.0_wp
        call accumulate(q, idx1, c1, energy, gradient)
    end subroutine evaluate_native

    !> @brief Accumulate monomials without division at zero displacement.
    pure subroutine accumulate( q, idx, c, energy, gradient )
        real(wp), intent(in)    :: q(:), c(:)
        integer, intent(in)     :: idx(:,:)
        real(wp), intent(inout) :: energy, gradient(:)
        real(wp) :: term, factors(size(idx,1))
        integer :: i, j, k
        do i = 1, size(c)
            factors = 1.0_wp
            do j = 1, size(idx,1)
                k = idx(j,i)
                if( k == 0 ) exit
                factors(j) = q(k)
            enddo
            energy = energy + c(i)*product(factors)
            do j = 1, size(idx,1)
                k = idx(j,i)
                if( k == 0 ) exit
                term = c(i)*product(factors(:j-1))*product(factors(j+1:))
                gradient(k) = gradient(k) + term
            enddo
        enddo
    end subroutine accumulate
end module merit_pypes_f2o_3
