t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += moving_least_squares([0.0, 1.0, 2.0], [1.0, 3.0, 5.0], 0.5, MlsConfigD70(1.0))
end
ms = (time_ns() - t0) / 1e6
println("moving_least_squares_jl_d70 ms=", ms, " sink=", sink)
