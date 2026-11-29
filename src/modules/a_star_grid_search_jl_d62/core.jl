function grid_manhattan(a::GridCell, b::GridCell)
    return abs(a.row - b.row) + abs(a.col - b.col)
end

function a_star_grid(grid::Matrix{Bool}, start::GridCell, goal::GridCell)
    rows, cols = size(grid)
    inbounds(r, c) = 1 <= r <= rows && 1 <= c <= cols
    (inbounds(start.row, start.col) && inbounds(goal.row, goal.col)) || throw(ArgumentError("start or goal out of bounds"))
    (grid[start.row, start.col] && grid[goal.row, goal.col]) || throw(ArgumentError("start or goal blocked"))
    inf = typemax(Int) ÷ 4
    dist = fill(inf, rows, cols)
    dist[start.row, start.col] = 0
    prev_r = fill(0, rows, cols)
    prev_c = fill(0, rows, cols)
    closed = falses(rows, cols)
    frontier = Tuple{Int, Int, Int}[(grid_manhattan(start, goal), start.row, start.col)]
    while !isempty(frontier)
        sort!(frontier, by = p -> p[1])
        _, cr, cc = popfirst!(frontier)
        closed[cr, cc] && continue
        if cr == goal.row && cc == goal.col
            path = GridCell[]
            r, c = cr, cc
            pushfirst!(path, GridCell(r, c))
            while !(r == start.row && c == start.col)
                nr = prev_r[r, c]
                nc = prev_c[r, c]
                r, c = nr, nc
                pushfirst!(path, GridCell(r, c))
            end
            return AStarResult(dist[goal.row, goal.col], path)
        end
        closed[cr, cc] = true
        for (dr, dc) in ((1, 0), (-1, 0), (0, 1), (0, -1))
            nr = cr + dr
            nc = cc + dc
            inbounds(nr, nc) || continue
            grid[nr, nc] || continue
            cand = dist[cr, cc] + 1
            if cand < dist[nr, nc]
                dist[nr, nc] = cand
                prev_r[nr, nc] = cr
                prev_c[nr, nc] = cc
                push!(frontier, (cand + grid_manhattan(GridCell(nr, nc), goal), nr, nc))
            end
        end
    end
    return AStarResult(inf, GridCell[])
end
