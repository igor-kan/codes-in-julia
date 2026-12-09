t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += eval_newton_poly(divided_differences([0.0, 1.0, 2.0], [1.0, 2.0, 5.0]), 1.5)
end
ms = (time_ns() - t0) / 1e6
println("newton_divided_difference_jl_d68 ms=", ms, " sink=", sink)
