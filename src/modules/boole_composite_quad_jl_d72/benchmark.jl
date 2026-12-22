t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += boole_integrate(x -> x^4, 0.0, 1.0, BooleConfigD72(2))
end
ms = (time_ns() - t0) / 1e6
println("boole_composite_quad_jl_d72 ms=", ms, " sink=", sink)
