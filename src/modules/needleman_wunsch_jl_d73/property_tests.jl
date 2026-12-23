using Test
@testset "needleman_wunsch_jl_d73_props" begin
    @test sum(parallel_norms_NwAlign([[1.0, 2.0], [3.0]])) == 14.0
    pairs = [("GATTACA", "GATTACA"), ("AAAA", "AA"), ("XYZ", "XYZ"), ("ACGT", "ACGT")]
    for (a, b) in pairs
        r = needleman_wunsch(a, b)
        @test length(r.first) == length(r.second)
        cleaned_a = replace(r.first, "-" => "")
        cleaned_b = replace(r.second, "-" => "")
        @test cleaned_a == a && cleaned_b == b
        @test r.score == 2 * length(a)
    end
    for s in ("", "A", "ACG", "TTAA")
        verify_close_NwAlign(Float64(needleman_wunsch(s, s).score), Float64(2 * length(s)), 0.0)
    end
end
