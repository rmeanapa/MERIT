! Generated from the released HeH2+ adiabatic energies and six transformation angles.
module merit_heh2p_adt_grid
    use merit_kinds, only: wp
    implicit none
    private
    public :: rho_grid, grid_row
    real(wp), parameter :: rho_grid(50) = [ &
        2.00000000_wp, 2.25000000_wp, 2.50000000_wp, 2.75000000_wp, 3.00000000_wp, &
        3.25000000_wp, 3.50000000_wp, 3.75000000_wp, 4.00000000_wp, 4.25000000_wp, &
        4.50000000_wp, 4.75000000_wp, 5.00000000_wp, 5.25000000_wp, 5.50000000_wp, &
        5.75000000_wp, 6.00000000_wp, 6.25000000_wp, 6.50000000_wp, 6.75000000_wp, &
        7.00000000_wp, 7.25000000_wp, 7.50000000_wp, 7.75000000_wp, 8.00000000_wp, &
        8.25000000_wp, 8.50000000_wp, 8.75000000_wp, 9.00000000_wp, 9.25000000_wp, &
        9.50000000_wp, 9.75000000_wp, 10.00000000_wp, 10.25000000_wp, 10.50000000_wp, &
        10.75000000_wp, 11.00000000_wp, 11.50000000_wp, 12.00000000_wp, 12.50000000_wp, &
        13.00000000_wp, 13.50000000_wp, 14.00000000_wp, 14.50000000_wp, 15.00000000_wp, &
        16.00000000_wp, 17.00000000_wp, 18.00000000_wp, 19.00000000_wp, 20.00000000_wp ]

    contains

    !> @brief Select the radial block and return one encoded azimuthal slice.
    subroutine grid_row( ir, it, row )
        use merit_heh2p_adt_block_1, only: block_row_1
        use merit_heh2p_adt_block_2, only: block_row_2
        use merit_heh2p_adt_block_3, only: block_row_3
        use merit_heh2p_adt_block_4, only: block_row_4
        use merit_heh2p_adt_block_5, only: block_row_5
        integer, intent(in)           :: ir, it
        character(25270), intent(out) :: row
        select case( ir )
            case( 1:10 )
                call block_row_1(ir, it, row)
            case( 11:20 )
                call block_row_2(ir, it, row)
            case( 21:30 )
                call block_row_3(ir, it, row)
            case( 31:40 )
                call block_row_4(ir, it, row)
            case( 41:50 )
                call block_row_5(ir, it, row)
        end select
    end subroutine grid_row
end module merit_heh2p_adt_grid
