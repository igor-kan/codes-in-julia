t0 = time_ns()
sink = 0.0
for _ in 1:100
    cfg = TanhSinhConfigJ65(0.25, 40); sink += tanh_sinh_integrate(x -> x^2, 0.0, 1.0, cfg)
end
ms = (time_ns() - t0) / 1e6
println("tanh_sinh_quadrature_jl_d65 ms=", ms, " sink=", sink)
