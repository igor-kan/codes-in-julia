t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += Float64(gf2_rank(Bool[1 1 0; 0 1 1; 1 0 1]).rank)
end
ms = (time_ns() - t0) / 1e6
println("gf2_gauss_elim_jl_d72 ms=", ms, " sink=", sink)
