t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += eval_cubic_spline(natural_cubic_spline([0.0, 1.0, 2.0, 3.0], [0.0, 1.0, 4.0, 9.0]), 1.5)
end
ms = (time_ns() - t0) / 1e6
println("natural_cubic_spline_jl_d69 ms=", ms, " sink=", sink)
