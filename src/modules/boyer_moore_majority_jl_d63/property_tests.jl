using Test
@testset "boyer_moore_majority_jl_d63_props" begin
    @test sum(parallel_norms_Majority([[1.0, 2.0], [3.0]])) == 14.0
    @test !majority_vote(Int64[1, 2, 3]).verified
    @test majority_vote(Int64[]).candidate === nothing
    @test majority_vote(Int64[7]).verified
    @test majority_vote(Int64[4, 4, 4]).count == 3
end
