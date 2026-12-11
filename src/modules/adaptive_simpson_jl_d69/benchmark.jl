t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += adaptive_simpson(x -> exp(x), 0.0, 1.0, SimpsonConfigD69(1e-9, 16))
end
ms = (time_ns() - t0) / 1e6
println("adaptive_simpson_jl_d69 ms=", ms, " sink=", sink)
