using Test
@testset "rkf45_ode_jl_d69_props" begin
    @test sum(parallel_norms_Rkf45([[1.0, 2.0], [3.0]])) == 14.0
    for tf in [0.25, 0.5, 0.75]
        got = solve_rkf45((t, y) -> y, 0.0, tf, 1.0, RkfConfigD69(1e-9, 1e-11, 0.05))
        verify_close_Rkf45(got, exp(tf), 1e-7)
    end
    dec = solve_rkf45((t, y) -> -y, 0.0, 2.0, 1.0, RkfConfigD69(1e-9, 1e-11, 0.1))
    verify_close_Rkf45(dec, exp(-2.0), 1e-7)
    @test solve_rkf45((t, y) -> 0.0, 0.0, 1.0, 3.0, RkfConfigD69(1e-8, 1e-10, 0.1)) ≈ 3.0
end
