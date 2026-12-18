t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += romberg_integrate(x -> x^2, 0.0, 1.0, RombergConfigD71(3))
end
ms = (time_ns() - t0) / 1e6
println("romberg_quadrature_jl_d71 ms=", ms, " sink=", sink)
