using Test
@testset "held_karp_tsp_dp_jl_d65_props" begin
    @test sum(parallel_norms_HeldKarp([[1.0, 2.0], [3.0]])) == 14.0
    single = held_karp_tsp(zeros(1, 1))
    @test single.cost == 0.0
    @test single.path == Int[1]
    two = [0.0 5.0; 5.0 0.0]
    t2 = held_karp_tsp(two)
    verify_close_HeldKarp(t2.cost, 10.0, 0.0)
    @test sort(t2.path) == Int[1, 2]
end
