function validate_nonempty_NQueens(xs::AbstractArray)
    if isempty(xs)
        throw(NQueensError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
