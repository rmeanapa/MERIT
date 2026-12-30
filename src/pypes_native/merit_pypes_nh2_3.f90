! Native normal-mode Taylor expansion from PyPES (Sibaev and Crittenden, 2015).
! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.
module merit_pypes_nh2_3
    use merit_kinds, only: wp
    implicit none
    private
    public :: evaluate_native
    integer, parameter :: nq = 3
    integer, parameter :: idx1(6,51) = reshape([ &
        1, 1, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 1, 1, 1, 1, 0, 0, &
        1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, &
        1, 1, 1, 1, 2, 0, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 3, 3, &
        1, 1, 1, 2, 0, 0, 1, 1, 1, 2, 2, 0, 1, 1, 1, 2, 2, 2, &
        1, 1, 1, 2, 3, 3, 1, 1, 1, 3, 3, 0, 1, 1, 2, 0, 0, 0, &
        1, 1, 2, 2, 0, 0, 1, 1, 2, 2, 2, 0, 1, 1, 2, 2, 2, 2, &
        1, 1, 2, 2, 3, 3, 1, 1, 2, 3, 3, 0, 1, 1, 3, 3, 0, 0, &
        1, 1, 3, 3, 3, 3, 1, 2, 0, 0, 0, 0, 1, 2, 2, 0, 0, 0, &
        1, 2, 2, 2, 0, 0, 1, 2, 2, 2, 2, 0, 1, 2, 2, 2, 2, 2, &
        1, 2, 2, 2, 3, 3, 1, 2, 2, 3, 3, 0, 1, 2, 3, 3, 0, 0, &
        1, 2, 3, 3, 3, 3, 1, 3, 0, 0, 0, 0, 1, 3, 3, 0, 0, 0, &
        1, 3, 3, 3, 3, 0, 2, 2, 0, 0, 0, 0, 2, 2, 2, 0, 0, 0, &
        2, 2, 2, 2, 0, 0, 2, 2, 2, 2, 2, 0, 2, 2, 2, 2, 2, 2, &
        2, 2, 2, 2, 3, 3, 2, 2, 2, 3, 3, 0, 2, 2, 3, 0, 0, 0, &
        2, 2, 3, 3, 0, 0, 2, 2, 3, 3, 3, 3, 2, 3, 0, 0, 0, 0, &
        2, 3, 3, 0, 0, 0, 2, 3, 3, 3, 3, 0, 3, 3, 0, 0, 0, 0, &
        3, 3, 3, 0, 0, 0, 3, 3, 3, 3, 0, 0, 3, 3, 3, 3, 3, 3], [6,51])
    real(wp), parameter :: c1(51) = [ &
        2.31848583065000009e-05_wp, 8.45603118346666640e-08_wp, -7.12798711341666689e-10_wp, &
        -2.17631876291666656e-11_wp, -1.58307159887499994e-13_wp, 2.36616645060000016e-12_wp, &
        -7.27902772666666666e-11_wp, 4.13484031014583343e-12_wp, 6.38517327435416643e-12_wp, &
        -7.53904599035000045e-09_wp, 3.16962452995833334e-10_wp, -9.28013797297222218e-12_wp, &
        -2.59840728583333317e-11_wp, 3.82092968761666644e-10_wp, 4.69796041069499976e-07_wp, &
        -3.02442680740000032e-08_wp, 7.13011873395000033e-10_wp, -1.18965521967916676e-11_wp, &
        -8.69657269343749992e-11_wp, 2.51170382252499982e-09_wp, -3.63944500117500007e-08_wp, &
        -1.50915038061875002e-11_wp, -1.01643953671000006e-20_wp, -3.26704700917000023e-07_wp, &
        1.18979431845333324e-08_wp, -2.71090860122916658e-10_wp, 4.78429975928333329e-12_wp, &
        3.45106128525000005e-11_wp, -1.50703565564999995e-09_wp, 5.13216351075000027e-08_wp, &
        1.96291907292916666e-11_wp, -2.37169225231000007e-20_wp, -9.49626803499999959e-07_wp, &
        -2.84004172744583326e-10_wp, 1.12747441010500006e-04_wp, -2.29266136028333347e-06_wp, &
        2.87624163487500003e-08_wp, -2.97429843955000045e-10_wp, 2.93094415304166671e-12_wp, &
        5.54288651599999951e-11_wp, -3.33018414998333340e-09_wp, -1.84229666027999998e-20_wp, &
        1.79642293747500004e-07_wp, 6.03606293685416689e-11_wp, 3.55753837846999999e-20_wp, &
        -7.05068398774999996e-06_wp, -1.77400493946249986e-09_wp, 1.18771897147499999e-04_wp, &
        1.78891593808333347e-20_wp, 3.12283403325416702e-08_wp, 4.23516977266666636e-12_wp]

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
end module merit_pypes_nh2_3
