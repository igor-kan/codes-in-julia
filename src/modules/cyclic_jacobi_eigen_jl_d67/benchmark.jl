t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += sum(jacobi_eigen([2.0 1.0; 1.0 2.0], JacobiEigenJ67(20, 1e-10))[1])
end
ms = (time_ns() - t0) / 1e6
println("cyclic_jacobi_eigen_jl_d67 ms=", ms, " sink=", sink)
