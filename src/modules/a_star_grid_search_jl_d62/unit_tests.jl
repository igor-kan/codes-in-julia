using Test
@testset "a_star_grid_search_jl_d62_unit" begin
    @test validate_nonempty_AStar([1.0]) == 1
    grid = trues(5, 5)
    grid[2, 2] = false
    res = a_star_grid(grid, GridCell(1, 1), GridCell(5, 5))
    verify_close_AStar(Float64(res.distance), 8.0, 0.0)
    @test res.path[1] == GridCell(1, 1)
    @test res.path[end] == GridCell(5, 5)
end
