t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += rk4_pendulum_step(0.5, 0.1, 1.0, 0.01).theta
end
ms = (time_ns() - t0) / 1e6
println("rk4_pendulum_jl_d1223 ms=", ms, " sink=", sink)
