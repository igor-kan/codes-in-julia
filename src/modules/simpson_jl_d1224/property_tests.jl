using Test
@testset "simpson_jl_d1224_props" begin
    @test sum(parallel_norms_Simp24([[1.0, 2.0], [3.0]])) == 14.0
    r = simpson_quad(sin, 0.0, pi, 64)
    verify_close_Simp24(r.integral, 2.0, 1e-7)
end
