t0 = time_ns()
sink = 0.0
for _ in 1:100
    f = ldlt_factor([4.0 1.0; 1.0 3.0]); sink += f.d[2]
end
ms = (time_ns() - t0) / 1e6
println("cholesky_ldlt_sym_jl_d73 ms=", ms, " sink=", sink)
