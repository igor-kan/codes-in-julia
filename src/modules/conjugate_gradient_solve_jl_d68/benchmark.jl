t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += conjugate_gradient([4.0 1.0; 1.0 3.0], [1.0, 2.0], CgConfigD68(1e-8, 50))[1]
end
ms = (time_ns() - t0) / 1e6
println("conjugate_gradient_solve_jl_d68 ms=", ms, " sink=", sink)
