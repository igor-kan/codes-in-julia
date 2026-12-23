using Test
@testset "crc32_bitwise_jl_d73_unit" begin
    @test validate_nonempty_Crc32Bit([1.0]) == 1
    res = crc32_string("123456789")
    @test res.crc == 0xCBF43926
    @test res.bytes == 9
    @test crc32_string("").crc == 0x00000000
    @test crc32_string("a").crc != crc32_string("b").crc
    @test crc32_bitwise(UInt8[]).crc == 0x00000000
end
