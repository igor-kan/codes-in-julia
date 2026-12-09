t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += secant_root(x -> x^2 - 2.0, 1.0, 2.0, SecantConfigD68(1e-8, 40))
end
ms = (time_ns() - t0) / 1e6
println("secant_root_jl_d68 ms=", ms, " sink=", sink)
