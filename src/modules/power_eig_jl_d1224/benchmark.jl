t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += power_eigen([2.0 1.0; 1.0 2.0]; max_iter = 20).lambda
end
ms = (time_ns() - t0) / 1e6
println("power_eig_jl_d1224 ms=", ms, " sink=", sink)
