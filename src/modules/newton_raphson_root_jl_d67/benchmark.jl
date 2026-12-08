t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += newton_raphson_root(x -> x^2 - 2.0, x -> 2.0 * x, 1.0, NewtonConfigJ67(1e-8, 30))
end
ms = (time_ns() - t0) / 1e6
println("newton_raphson_root_jl_d67 ms=", ms, " sink=", sink)
