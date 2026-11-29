using Test
@testset "union_find_rank_jl_d62_unit" begin
    @test validate_nonempty_UnionFind([1.0]) == 1
    uf = union_find(5)
    @test uf.components == 5
    @test union_sets(uf, 1, 2)
    @test union_sets(uf, 2, 3)
    @test !union_sets(uf, 1, 3)
    verify_close_UnionFind(Float64(uf.components), 3.0, 0.0)
    @test find_root(uf, 3) == find_root(uf, 1)
end
