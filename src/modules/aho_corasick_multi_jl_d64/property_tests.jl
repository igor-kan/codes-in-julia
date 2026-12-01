using Test
@testset "aho_corasick_multi_jl_d64_props" begin
    @test sum(parallel_norms_AhoCorasick([[1.0, 2.0], [3.0]])) == 14.0
    empty_ac = ac_new()
    @test isempty(ac_search(empty_ac, "anything"))
    ac2 = ac_new()
    ac_add!(ac2, "aa")
    @test length(ac_search(ac2, "aaaa")) == 3
    ac3 = ac_new()
    ac_add!(ac3, "ab")
    ac_add!(ac3, "bc")
    @test length(ac_search(ac3, "abc")) == 2
    @test isempty(ac_search(ac3, "xyz"))
end
