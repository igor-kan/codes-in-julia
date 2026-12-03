t0 = time_ns()
sink = 0.0
for _ in 1:100
    dm = [0.0 1.0 4.0; 1.0 0.0 2.0; 4.0 2.0 0.0]; sink += held_karp_tsp(dm).cost
end
ms = (time_ns() - t0) / 1e6
println("held_karp_tsp_dp_jl_d65 ms=", ms, " sink=", sink)
