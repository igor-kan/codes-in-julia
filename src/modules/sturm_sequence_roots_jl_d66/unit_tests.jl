using Test
@testset "sturm_sequence_roots_jl_d66_unit" begin
    @test validate_nonempty_Sturm([1.0]) == 1
    p1 = [-1.0, 0.0, 1.0]
    @test sturm_real_roots(p1, -2.0, 2.0) == 2
    @test sturm_real_roots(p1, 0.0, 2.0) == 1
    @test sturm_real_roots([5.0], -10.0, 10.0) == 0
    p2 = [0.0, -1.0, 0.0, 1.0]
    @test sturm_real_roots(p2, -2.0, 2.0) == 3
end
