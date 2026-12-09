t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += romberg_integrate(x -> x^2, 0.0, 1.0, RombergConfigD68(6, 1e-10))
end
ms = (time_ns() - t0) / 1e6
println("romberg_integration_jl_d68 ms=", ms, " sink=", sink)
