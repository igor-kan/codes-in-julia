using Test
@testset "woodbury_low_rank_solve_jl_d66_unit" begin
    @test validate_nonempty_Woodbury([1.0]) == 1
    A = [3.0 0.0; 0.0 5.0]
    U = reshape([1.0, 2.0], 2, 1)
    C = reshape([0.5], 1, 1)
    V = reshape([4.0, -1.0], 1, 2)
    b = [7.0, 9.0]
    x = woodbury_solve(A, U, C, V, b)
    verify_close_Woodbury(woodbury_residual(A, U, C, V, b, x), 0.0, 1e-10)
    verify_close_Woodbury(maximum(abs.(x .- ((A + U * C * V) \ b))), 0.0, 1e-10)
end
