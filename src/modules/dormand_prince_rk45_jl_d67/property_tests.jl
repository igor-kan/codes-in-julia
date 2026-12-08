using Test
@testset "dormand_prince_rk45_jl_d67_props" begin
    @test sum(parallel_norms_DormandPrince([[1.0, 2.0], [3.0]])) == 14.0
    c = dp45_integrate((t, y) -> 0.0, 0.0, 5.0, 3.25, 1e-8)
    verify_close_DormandPrince(c, 3.25, 1e-12)
    one = dp45_integrate((t, y) -> 1.0, 0.0, 2.0, 0.0, 1e-8)
    verify_close_DormandPrince(one, 2.0, 1e-7)
    @test isfinite(dp45_integrate((t, y) -> -y, 0.0, 1.0, 1.0, 1e-8))
end
