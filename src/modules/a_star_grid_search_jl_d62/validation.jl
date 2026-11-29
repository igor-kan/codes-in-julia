function validate_nonempty_AStar(xs::AbstractArray)
    if isempty(xs)
        throw(AStarError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
