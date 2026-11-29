using Test
@testset "monotone_chain_hull_jl_d62_unit" begin
    @test validate_nonempty_Hull([1.0]) == 1
    square = [HullPoint(0.0, 0.0), HullPoint(1.0, 0.0), HullPoint(1.0, 1.0), HullPoint(0.0, 1.0), HullPoint(0.5, 0.5)]
    h = convex_hull(square)
    verify_close_Hull(Float64(length(h)), 4.0, 0.0)
    @test all(p -> !(p.x == 0.5 && p.y == 0.5), h)
end
