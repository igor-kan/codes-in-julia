using Test
@testset "bisect_secant_jl_d1223_props" begin
    @test sum(parallel_norms_HybRoot([[1.0, 2.0], [3.0]])) == 14.0
    r = hybrid_root(x -> x^3 - x - 2.0, 1.0, 2.0)
    verify_close_HybRoot(r.f_val, 0.0, 1e-9)
end
