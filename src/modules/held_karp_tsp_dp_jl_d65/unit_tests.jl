using Test
@testset "held_karp_tsp_dp_jl_d65_unit" begin
    @test validate_nonempty_HeldKarp([1.0]) == 1
    dist = [0.0 2.0 9.0 10.0; 2.0 0.0 6.0 4.0; 9.0 6.0 0.0 3.0; 10.0 4.0 3.0 0.0]
    tour = held_karp_tsp(dist)
    verify_close_HeldKarp(tour.cost, 18.0, 0.0)
    @test length(tour.path) == 4
    @test tour.path[1] == 1
    @test sort(tour.path) == Int[1, 2, 3, 4]
end
