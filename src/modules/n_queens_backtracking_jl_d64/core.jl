function n_queens_count(n::Int)
    n >= 0 || throw(ArgumentError("n must be non-negative"))
    full = (1 << n) - 1
    placements = 0
    function place(columns::Int, diag1::Int, diag2::Int)
        if columns == full
            placements += 1
            return
        end
        available = full & ~(columns | diag1 | diag2)
        while available != 0
            bit = available & (-available)
            available -= bit
            place(columns | bit, (diag1 | bit) << 1, (diag2 | bit) >> 1)
        end
    end
    place(0, 0, 0)
    return placements
end

function n_queens_solutions(n::Int)
    n >= 0 || throw(ArgumentError("n must be non-negative"))
    solutions = Vector{Int}[]
    board = zeros(Int, n)
    function search(row::Int)
        if row == n
            push!(solutions, copy(board))
            return
        end
        for col in 1:n
            ok = true
            for prev in 1:row
                if board[prev] == col || abs(board[prev] - col) == row - prev + 1
                    ok = false
                    break
                end
            end
            if ok
                board[row + 1] = col
                search(row + 1)
            end
        end
    end
    search(0)
    return [QueenSolution(sol, length(sol)) for sol in solutions]
end
