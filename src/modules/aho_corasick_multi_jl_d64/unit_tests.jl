using Test
@testset "aho_corasick_multi_jl_d64_unit" begin
    @test validate_nonempty_AhoCorasick([1.0]) == 1
    ac = ac_new()
    ac_add!(ac, "he")
    ac_add!(ac, "she")
    ac_add!(ac, "his")
    ac_add!(ac, "hers")
    found = ac_search(ac, "ushers")
    @test length(found) == 3
    @test count(m -> m.pattern == "she", found) == 1
    @test count(m -> m.pattern == "hers", found) == 1
    verify_close_AhoCorasick(Float64(length(found)), 3.0, 0.0)
end
