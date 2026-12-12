t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += sum(kaczmarz_solve([2.0 0.0; 0.0 2.0], [2.0, 4.0], KaczmarzConfigD70(8, 1e-9)))
end
ms = (time_ns() - t0) / 1e6
println("kaczmarz_solver_jl_d70 ms=", ms, " sink=", sink)
