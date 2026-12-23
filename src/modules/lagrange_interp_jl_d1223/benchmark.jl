t0 = time_ns()
sink = 0.0
for _ in 1:100
    m = build_lagrange([0.0, 1.0, 2.0])
    sink += eval_lagrange(m, [0.0, 1.0, 4.0], 1.5)
end
ms = (time_ns() - t0) / 1e6
println("lagrange_interp_jl_d1223 ms=", ms, " sink=", sink)
