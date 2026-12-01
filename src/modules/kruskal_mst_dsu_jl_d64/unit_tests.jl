using Test
@testset "kruskal_mst_dsu_jl_d64_unit" begin
    @test validate_nonempty_Kruskal([1.0]) == 1
    edges = WeightedEdge[WeightedEdge(1, 2, 1), WeightedEdge(2, 3, 2), WeightedEdge(1, 3, 5), WeightedEdge(3, 4, 3)]
    res = kruskal_mst(4, edges)
    verify_close_Kruskal(Float64(res.weight), 6.0, 0.0)
    @test length(res.chosen) == 3
    @test res.weight == Int64(6)
end
