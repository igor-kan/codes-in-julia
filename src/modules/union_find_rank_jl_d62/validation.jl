function validate_nonempty_UnionFind(xs::AbstractArray)
    if isempty(xs)
        throw(UnionFindError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
