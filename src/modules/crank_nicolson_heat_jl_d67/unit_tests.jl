using Test
@testset "crank_nicolson_heat_jl_d67_unit" begin
    @test validate_nonempty_CrankNicolson([1.0]) == 1
    grid = HeatGridCNJ67(5, 0.25, 1.0)
    u = fill(2.0, 5)
    u2 = crank_nicolson_step(u, grid, 0.01)
    verify_close_CrankNicolson(maximum(abs.(u2 .- 2.0)), 0.0, 1e-12)
    lin = [0.0, 1.0, 2.0, 3.0, 4.0]
    step = crank_nicolson_step(lin, grid, 0.0)
    verify_close_CrankNicolson(maximum(abs.(step .- lin)), 0.0, 1e-12)
end
