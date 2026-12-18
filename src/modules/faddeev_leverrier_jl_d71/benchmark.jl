t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += charpoly_eval(charpoly_coeffs([2.0 0.0; 0.0 3.0]), 2.0)
end
ms = (time_ns() - t0) / 1e6
println("faddeev_leverrier_jl_d71 ms=", ms, " sink=", sink)
