using Test
@testset "kmp_pattern_search_jl_d63_unit" begin
    @test validate_nonempty_Kmp([1.0]) == 1
    res = kmp_search("abababcab", "ab")
    @test res.positions == [1, 3, 5, 8]
    verify_close_Kmp(Float64(length(res.positions)), 4.0, 0.0)
    @test res.prefix == kmp_prefix("ab")
end
