t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += sum(jacobi_eigen([2.0 1.0; 1.0 2.0], JacobiConfigD69(1e-10, 80)).values)
end
ms = (time_ns() - t0) / 1e6
println("jacobi_eigenvalue_jl_d69 ms=", ms, " sink=", sink)
