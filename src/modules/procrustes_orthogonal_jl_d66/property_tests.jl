using Test
@testset "procrustes_orthogonal_jl_d66_props" begin
    @test sum(parallel_norms_Procrustes([[1.0, 2.0], [3.0]])) == 14.0
    X = [1.0 2.0; 3.0 4.0; 5.0 6.0]
    Q0 = [0.0 -1.0; 1.0 0.0]
    Y = X * Q0
    Q = orthogonal_procrustes(X, Y)
    verify_close_Procrustes(maximum(abs.(Q .- Q0)), 0.0, 1e-10)
    verify_close_Procrustes(procrustes_residual(X, Y, Q), 0.0, 1e-10)
    level = Matrix{Float64}(I, 2, 2)
    verify_close_Procrustes(procrustes_residual(X, X, level), 0.0, 1e-12)
end
