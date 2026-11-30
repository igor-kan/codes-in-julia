using Test
@testset "fenwick_tree_sum_jl_d63_unit" begin
    @test validate_nonempty_Fenwick([1.0]) == 1
    ft = fenwick_build(Int64[1, 2, 3, 4, 5])
    verify_close_Fenwick(Float64(fenwick_prefix(ft, 5)), 15.0, 0.0)
    verify_close_Fenwick(Float64(fenwick_range_sum(ft, 2, 4)), 9.0, 0.0)
    fenwick_add(ft, 3, Int64(10))
    verify_close_Fenwick(Float64(fenwick_range_sum(ft, 3, 3)), 13.0, 0.0)
end
