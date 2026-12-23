function validate_nonempty_HybRoot(xs::AbstractArray)
    if isempty(xs)
        throw(HybRootError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
