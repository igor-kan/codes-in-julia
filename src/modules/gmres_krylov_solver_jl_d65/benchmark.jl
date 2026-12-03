t0 = time_ns()
sink = 0.0
for _ in 1:100
    gr = gmres_solve([4.0 1.0; 1.0 3.0], [1.0, 1.0]); sink += gr.residual
end
ms = (time_ns() - t0) / 1e6
println("gmres_krylov_solver_jl_d65 ms=", ms, " sink=", sink)
