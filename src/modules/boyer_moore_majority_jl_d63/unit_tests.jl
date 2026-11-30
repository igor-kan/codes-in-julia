using Test
@testset "boyer_moore_majority_jl_d63_unit" begin
    @test validate_nonempty_Majority([1.0]) == 1
    r = majority_vote(Int64[2, 2, 1, 1, 2, 2, 2])
    @test r.verified
    @test r.candidate == 2
    verify_close_Majority(Float64(r.count), 5.0, 0.0)
end
