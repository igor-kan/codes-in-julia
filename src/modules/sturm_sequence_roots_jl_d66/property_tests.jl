using Test
@testset "sturm_sequence_roots_jl_d66_props" begin
    @test sum(parallel_norms_Sturm([[1.0, 2.0], [3.0]])) == 14.0
    p = [2.0, -3.0, 1.0]
    @test sturm_real_roots(p, 0.0, 3.0) == 2
    @test sturm_real_roots(p, 1.5, 3.0) == 1
    @test sturm_real_roots(p, 3.0, 4.0) == 0
    @test sturm_real_roots([-2.0, 1.0], 1.0, 3.0) == 1
end
