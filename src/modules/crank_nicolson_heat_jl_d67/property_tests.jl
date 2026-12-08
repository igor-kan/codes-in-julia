using Test
@testset "crank_nicolson_heat_jl_d67_props" begin
    @test sum(parallel_norms_CrankNicolson([[1.0, 2.0], [3.0]])) == 14.0
    grid = HeatGridCNJ67(6, 0.2, 0.5)
    u = [sin(pi * k / 5) for k in 0:5]
    v = crank_nicolson_step(u, grid, 0.005)
    @test length(v) == 6
    verify_close_CrankNicolson(v[1], 0.0, 1e-12)
    verify_close_CrankNicolson(v[end], u[end], 1e-12)
    @test maximum(abs.(v)) <= maximum(abs.(u)) + 1e-12
end
