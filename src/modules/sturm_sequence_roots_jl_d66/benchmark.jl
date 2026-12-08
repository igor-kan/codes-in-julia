t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += Float64(sturm_real_roots([-1.0, 0.0, 1.0], -2.0, 2.0))
end
ms = (time_ns() - t0) / 1e6
println("sturm_sequence_roots_jl_d66 ms=", ms, " sink=", sink)
