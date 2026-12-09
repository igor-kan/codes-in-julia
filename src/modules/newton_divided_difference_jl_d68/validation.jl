function validate_nonempty_DivDiff(xs::AbstractArray)
    if isempty(xs)
        throw(DivDiffError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
