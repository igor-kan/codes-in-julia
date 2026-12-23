t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += bareiss_det([6.0 1.0 1.0; 4.0 -2.0 5.0; 2.0 8.0 7.0]).value
end
ms = (time_ns() - t0) / 1e6
println("bareiss_det_exact_jl_d73 ms=", ms, " sink=", sink)
