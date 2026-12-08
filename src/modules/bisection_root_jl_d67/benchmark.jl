t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += bisection_root(x -> x^2 - 2.0, 0.0, 2.0, BisectionConfigJ67(1e-8, 100))
end
ms = (time_ns() - t0) / 1e6
println("bisection_root_jl_d67 ms=", ms, " sink=", sink)
