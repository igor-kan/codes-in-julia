using Test
@testset "crc32_bitwise_jl_d73_props" begin
    @test sum(parallel_norms_Crc32Bit([[1.0, 2.0], [3.0]])) == 14.0
    samples = ["", "a", "abc", "123456789", "The quick brown fox"]
    for s in samples
        r = crc32_string(s)
        @test r.bytes == length(s)
        @test crc32_string(s).crc == r.crc
    end
    verify_close_Crc32Bit(Float64(crc32_string("123456789").crc), Float64(0xCBF43926), 0.0)
    first = crc32_string("hello")
    second = crc32_string("hello!")
    @test first.crc != second.crc
end
