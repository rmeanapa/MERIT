!> @brief Decode immutable CO2 ground-state RKHS fast-cache columns.
module merit_co2_ground_lookup
    use, intrinsic :: iso_fortran_env,    only: int64
    use merit_kinds,                      only: wp
    use merit_co2_ground_lookup_block_01, only: block_column_01
    use merit_co2_ground_lookup_block_02, only: block_column_02
    use merit_co2_ground_lookup_block_03, only: block_column_03
    use merit_co2_ground_lookup_block_04, only: block_column_04
    use merit_co2_ground_lookup_block_05, only: block_column_05
    use merit_co2_ground_lookup_block_06, only: block_column_06
    use merit_co2_ground_lookup_block_07, only: block_column_07
    use merit_co2_ground_lookup_block_08, only: block_column_08
    use merit_co2_ground_lookup_block_09, only: block_column_09
    use merit_co2_ground_lookup_block_10, only: block_column_10
    use merit_co2_ground_lookup_block_11, only: block_column_11
    use merit_co2_ground_lookup_block_12, only: block_column_12
    implicit none
    private
    public :: lookup_column

    contains

    !> @brief Decode all 96 binary64 sums for one fast RKHS lookup column.
    pure subroutine lookup_column( column, sums )
        integer, intent(in)     :: column
        real(wp), intent(out)   :: sums(96)
        character(1536)         :: encoded
        character(*), parameter :: hexadecimal = '0123456789ABCDEF'
        integer                 :: digit, position, value_index
        integer(int64)          :: bits
        select case( column )
        case( 1:756 )
            call block_column_01(column, encoded)
        case( 757:1512 )
            call block_column_02(column, encoded)
        case( 1513:2268 )
            call block_column_03(column, encoded)
        case( 2269:3024 )
            call block_column_04(column, encoded)
        case( 3025:3780 )
            call block_column_05(column, encoded)
        case( 3781:4536 )
            call block_column_06(column, encoded)
        case( 4537:5292 )
            call block_column_07(column, encoded)
        case( 5293:6048 )
            call block_column_08(column, encoded)
        case( 6049:6804 )
            call block_column_09(column, encoded)
        case( 6805:7560 )
            call block_column_10(column, encoded)
        case( 7561:8316 )
            call block_column_11(column, encoded)
        case( 8317:9072 )
            call block_column_12(column, encoded)
        case default
            sums = 0.0_wp
            return
        end select
        do value_index=1, 96
            bits = 0_int64
            do digit=1, 16
                position = 16*(value_index-1)+digit
                bits     = ior(shiftl(bits, 4), int(index(hexadecimal, encoded(position:position))-1, int64))
            enddo
            sums(value_index) = transfer(bits, 0.0_wp)
        enddo
    end subroutine lookup_column
end module merit_co2_ground_lookup
