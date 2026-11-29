using Test
@testset "a_star_grid_search_jl_d62_props" begin
    @test sum(parallel_norms_AStar([[1.0, 2.0], [3.0]])) == 14.0
    straight = a_star_grid(trues(4, 4), GridCell(1, 1), GridCell(4, 4))
    verify_close_AStar(Float64(straight.distance), 6.0, 0.0)
    verify_close_AStar(Float64(length(straight.path) - 1), 6.0, 0.0)
    blocked = trues(3, 3)
    blocked[1, 2] = false
    blocked[2, 1] = false
    @test isempty(a_star_grid(blocked, GridCell(1, 1), GridCell(3, 3)).path)
end
