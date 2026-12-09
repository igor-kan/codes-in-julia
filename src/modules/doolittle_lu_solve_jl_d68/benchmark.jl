t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += maximum(abs.([2.0 1.0; 1.0 2.0] * lu_solve(lu_decompose([2.0 1.0; 1.0 2.0]), [1.0, 1.0]) .- [1.0, 1.0]))
end
ms = (time_ns() - t0) / 1e6
println("doolittle_lu_solve_jl_d68 ms=", ms, " sink=", sink)
