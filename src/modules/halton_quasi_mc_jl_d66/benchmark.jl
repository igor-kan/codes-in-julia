t0 = time_ns()
sink = 0.0
for _ in 1:100
    cfg = HaltonConfigJ66(2, 500); sink += halton_integrate(x -> x[1] * x[2], cfg)
end
ms = (time_ns() - t0) / 1e6
println("halton_quasi_mc_jl_d66 ms=", ms, " sink=", sink)
