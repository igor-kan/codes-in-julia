t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += dp45_integrate((t, y) -> y, 0.0, 1.0, 1.0, 1e-6)
end
ms = (time_ns() - t0) / 1e6
println("dormand_prince_rk45_jl_d67 ms=", ms, " sink=", sink)
