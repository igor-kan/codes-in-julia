t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += hybrid_root(x -> x^2 - 3.0, 1.0, 2.0).root
end
ms = (time_ns() - t0) / 1e6
println("bisect_secant_jl_d1223 ms=", ms, " sink=", sink)
