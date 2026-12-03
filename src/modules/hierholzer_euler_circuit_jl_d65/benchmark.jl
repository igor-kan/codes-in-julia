t0 = time_ns()
sink = 0.0
for _ in 1:100
    cyc = Tuple{Int, Int}[(1, 2), (2, 3), (3, 4), (4, 1)]; sink += Float64(length(euler_circuit(4, cyc).circuit))
end
ms = (time_ns() - t0) / 1e6
println("hierholzer_euler_circuit_jl_d65 ms=", ms, " sink=", sink)
