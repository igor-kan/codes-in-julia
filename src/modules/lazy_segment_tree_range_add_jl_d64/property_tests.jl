using Test
@testset "lazy_segment_tree_range_add_jl_d64_props" begin
    @test sum(parallel_norms_LazySeg([[1.0, 2.0], [3.0]])) == 14.0
    emptyseg = lazy_seg_build(Int64[])
    @test lazy_max(emptyseg, 1, 1) == typemin(Int64)
    seg2 = lazy_seg_build(Int64[5, 5, 5, 5])
    lazy_add!(seg2, 1, 4, Int64(-3))
    @test lazy_max(seg2, 1, 4) == 2
    lazy_add!(seg2, 1, 2, Int64(10))
    @test lazy_max(seg2, 3, 4) == 2
    @test lazy_max(seg2, 1, 1) == 12
end
