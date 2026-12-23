t0 = time_ns()
sink = 0.0
for _ in 1:100
    a = [4.0 1.0; 1.0 3.0]
    sink += cg_solve(a, [1.0, 2.0]).x[1]
end
ms = (time_ns() - t0) / 1e6
println("conjugate_grad_jl_d1223 ms=", ms, " sink=", sink)
