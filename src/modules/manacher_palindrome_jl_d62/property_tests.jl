using Test
@testset "manacher_palindrome_jl_d62_props" begin
    @test sum(parallel_norms_Manacher([[1.0, 2.0], [3.0]])) == 14.0
    r2 = manacher("abacdfgdcaba")
    verify_close_Manacher(Float64(r2.maxlen), 3.0, 0.0)
    r3 = manacher("forgeeksskeegfor")
    verify_close_Manacher(Float64(r3.maxlen), 10.0, 0.0)
    @test manacher("").maxlen == 0
    @test manacher("a").maxlen == 1
end
