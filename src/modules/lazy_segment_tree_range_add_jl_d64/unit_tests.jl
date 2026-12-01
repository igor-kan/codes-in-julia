using Test
@testset "lazy_segment_tree_range_add_jl_d64_unit" begin
    @test validate_nonempty_LazySeg([1.0]) == 1
    seg = lazy_seg_build(Int64[1, 3, 2, 6, 4])
    verify_close_LazySeg(Float64(lazy_max(seg, 1, 5)), 6.0, 0.0)
    lazy_add!(seg, 2, 4, Int64(5))
    verify_close_LazySeg(Float64(lazy_max(seg, 1, 5)), 11.0, 0.0)
    verify_close_LazySeg(Float64(lazy_max(seg, 2, 3)), 9.0, 0.0)
end
