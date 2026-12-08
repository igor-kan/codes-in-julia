t0 = time_ns()
sink = 0.0
for _ in 1:100
    sink += bulirsch_stoer((t, y) -> y, 0.0, 1.0, 1.0, BsConfigJ66(4, 1e-8))
end
ms = (time_ns() - t0) / 1e6
println("bulirsch_stoer_ode_jl_d66 ms=", ms, " sink=", sink)
