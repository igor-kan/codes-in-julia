using Test
@testset "monotone_chain_hull_jl_d62_props" begin
    @test sum(parallel_norms_Hull([[1.0, 2.0], [3.0]])) == 14.0
    ring = [HullPoint(cos(a), sin(a)) for a in 0.0:0.1:6.2]
    h2 = convex_hull(ring)
    @test length(h2) >= 8
    @test all(p -> hypot(p.x, p.y) <= 1.0 + 1e-12, h2)
    @test isempty(convex_hull(HullPoint[]))
end
