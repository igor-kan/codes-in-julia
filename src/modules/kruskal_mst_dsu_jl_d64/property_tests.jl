using Test
@testset "kruskal_mst_dsu_jl_d64_props" begin
    @test sum(parallel_norms_Kruskal([[1.0, 2.0], [3.0]])) == 14.0
    @test kruskal_mst(1, WeightedEdge[]).weight == 0
    cycle = WeightedEdge[WeightedEdge(1, 2, 4), WeightedEdge(2, 1, 4), WeightedEdge(1, 3, 2)]
    r2 = kruskal_mst(3, cycle)
    @test r2.weight == 6
    @test length(r2.chosen) == 2
    disconnected = WeightedEdge[WeightedEdge(1, 2, 7)]
    @test kruskal_mst(4, disconnected).weight == 7
end
