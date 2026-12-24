t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += welford_moments([1.0, 2.0, 3.0, 4.0]).svar
end
ms = (time_ns() - t0) / 1e6
println("welford_jl_d1224 ms=", ms, " sink=", sink)
