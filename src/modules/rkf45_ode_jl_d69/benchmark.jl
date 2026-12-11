t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += solve_rkf45((t, y) -> y, 0.0, 0.5, 1.0, RkfConfigD69(1e-7, 1e-9, 0.1))
end
ms = (time_ns() - t0) / 1e6
println("rkf45_ode_jl_d69 ms=", ms, " sink=", sink)
