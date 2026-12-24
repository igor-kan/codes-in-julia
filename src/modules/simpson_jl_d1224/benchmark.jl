t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += simpson_quad(cos, 0.0, pi / 2.0, 16).integral
end
ms = (time_ns() - t0) / 1e6
println("simpson_jl_d1224 ms=", ms, " sink=", sink)
