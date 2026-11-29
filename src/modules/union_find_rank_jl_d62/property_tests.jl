using Test
@testset "union_find_rank_jl_d62_props" begin
    @test sum(parallel_norms_UnionFind([[1.0, 2.0], [3.0]])) == 14.0
    big = union_find(10)
    for k in 1:9
        union_sets(big, k, k + 1)
    end
    verify_close_UnionFind(Float64(big.components), 1.0, 0.0)
    roots = Set(find_root(big, i) for i in 1:10)
    @test length(roots) == 1
    @test union_find(0).components == 0
end
