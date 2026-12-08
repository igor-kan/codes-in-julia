t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += adaptive_simpson(x -> x^2, 0.0, 1.0, SimpsonConfigJ67(1e-8, 30))
end
ms = (time_ns() - t0) / 1e6
println("adaptive_simpson_quad_jl_d67 ms=", ms, " sink=", sink)
