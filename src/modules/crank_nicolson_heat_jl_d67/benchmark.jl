t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += crank_nicolson_step([0.0, 1.0, 0.0], HeatGridCNJ67(3, 0.5, 1.0), 0.01)[2]
end
ms = (time_ns() - t0) / 1e6
println("crank_nicolson_heat_jl_d67 ms=", ms, " sink=", sink)
