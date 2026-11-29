using Test
@testset "manacher_palindrome_jl_d62_unit" begin
    @test validate_nonempty_Manacher([1.0]) == 1
    r = manacher("babad")
    verify_close_Manacher(Float64(r.maxlen), 3.0, 0.0)
    @test r.maxlen == 3
end
