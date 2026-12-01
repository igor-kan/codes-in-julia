t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += Float64(n_queens_count(7))
end
ms = (time_ns() - t0) / 1e6
println("n_queens_backtracking_jl_d64 ms=", ms, " sink=", sink)
