t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += romberg_quad(sin, 0.0, pi, 4).estimate
end
ms = (time_ns() - t0) / 1e6
println("romberg_jl_d1224 ms=", ms, " sink=", sink)
