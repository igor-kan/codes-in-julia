using Test
@testset "kmp_pattern_search_jl_d63_props" begin
    @test sum(parallel_norms_Kmp([[1.0, 2.0], [3.0]])) == 14.0
    @test isempty(kmp_search("abc", "").positions)
    multi = kmp_search("aaaa", "aa")
    @test multi.positions == [1, 2, 3]
    @test kmp_prefix("ababaca") == [0, 0, 1, 2, 3, 0, 1]
    @test isempty(kmp_search("", "a").positions)
end
