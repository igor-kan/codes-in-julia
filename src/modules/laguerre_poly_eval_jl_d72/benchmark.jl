t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += laguerre_eval(6, 0.5)
end
ms = (time_ns() - t0) / 1e6
println("laguerre_poly_eval_jl_d72 ms=", ms, " sink=", sink)
