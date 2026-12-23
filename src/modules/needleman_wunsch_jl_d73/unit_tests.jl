using Test
@testset "needleman_wunsch_jl_d73_unit" begin
    @test validate_nonempty_NwAlign([1.0]) == 1
    r = needleman_wunsch("ABC", "ABC")
    @test r.score == 6
    @test r.first == "ABC" && r.second == "ABC"
    @test needleman_wunsch("", "").score == 0
    @test needleman_wunsch("AB", "").score == -4
    @test needleman_wunsch("", "XYZ").score == -6
    @test needleman_wunsch("A", "B").score == -1
end
