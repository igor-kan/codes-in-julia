using Test
@testset "woodbury_low_rank_solve_jl_d66_props" begin
    @test sum(parallel_norms_Woodbury([[1.0, 2.0], [3.0]])) == 14.0
    A = [4.0 1.0; 1.0 3.0]
    U = zeros(2, 1)
    C = reshape([2.0], 1, 1)
    V = zeros(1, 2)
    b = [1.0, 2.0]
    verify_close_Woodbury(maximum(abs.(woodbury_solve(A, U, C, V, b) .- (A \ b))), 0.0, 1e-12)
    A3 = Matrix{Float64}(I, 3, 3) * 2.0
    U3 = reshape([1.0, 0.0, 1.0], 3, 1)
    V3 = reshape([0.0, 1.0, 0.0], 1, 3)
    C3 = reshape([1.5], 1, 1)
    b3 = [3.0, 4.0, 5.0]
    x3 = woodbury_solve(A3, U3, C3, V3, b3)
    verify_close_Woodbury(woodbury_residual(A3, U3, C3, V3, b3, x3), 0.0, 1e-10)
end
