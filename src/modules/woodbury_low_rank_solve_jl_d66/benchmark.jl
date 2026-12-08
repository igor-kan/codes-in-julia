t0 = time_ns()
sink = 0.0
for _ in 1:100
    A = [4.0 1.0; 1.0 3.0]; U = reshape([1.0, 1.0], 2, 1); C = reshape([0.25], 1, 1); V = reshape([1.0, -1.0], 1, 2); sink += sum(woodbury_solve(A, U, C, V, [1.0, 1.0]))
end
ms = (time_ns() - t0) / 1e6
println("woodbury_low_rank_solve_jl_d66 ms=", ms, " sink=", sink)
