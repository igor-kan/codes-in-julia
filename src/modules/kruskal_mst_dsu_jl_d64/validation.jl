function validate_nonempty_Kruskal(xs::AbstractArray)
    if isempty(xs)
        throw(KruskalError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
