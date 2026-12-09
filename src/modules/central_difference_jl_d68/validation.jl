function validate_nonempty_CentralDiff(xs::AbstractArray)
    if isempty(xs)
        throw(CentralDiffError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
