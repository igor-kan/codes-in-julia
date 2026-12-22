t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += Float64(floyd_cycle([2, 3, 4, 2], 1).lambda)
end
ms = (time_ns() - t0) / 1e6
println("floyd_cycle_detection_jl_d72 ms=", ms, " sink=", sink)
