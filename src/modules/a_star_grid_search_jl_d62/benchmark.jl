t0 = time_ns()
sink = 0.0
for _ in 1:100
    g = trues(6, 6); sink += Float64(a_star_grid(g, GridCell(1, 1), GridCell(6, 6)).distance)
end
ms = (time_ns() - t0) / 1e6
println("a_star_grid_search_jl_d62 ms=", ms, " sink=", sink)
