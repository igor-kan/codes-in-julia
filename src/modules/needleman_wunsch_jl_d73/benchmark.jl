t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += Float64(needleman_wunsch("GATTACA", "GCATGCU").score)
end
ms = (time_ns() - t0) / 1e6
println("needleman_wunsch_jl_d73 ms=", ms, " sink=", sink)
