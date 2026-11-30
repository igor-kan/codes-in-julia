using Test
@testset "fenwick_tree_sum_jl_d63_props" begin
    @test sum(parallel_norms_Fenwick([[1.0, 2.0], [3.0]])) == 14.0
    ft2 = fenwick_build(Int64[0, 0, 0, 0])
    verify_close_Fenwick(Float64(fenwick_prefix(ft2, 4)), 0.0, 0.0)
    fenwick_add(ft2, 1, Int64(7))
    fenwick_add(ft2, 4, Int64(2))
    @test fenwick_range_sum(ft2, 1, 4) == 9
    @test fenwick_prefix(ft2, 0) == 0
    @test fenwick_range_sum(ft2, 2, 3) == 0
end
