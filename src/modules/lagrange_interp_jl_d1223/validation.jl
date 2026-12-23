function validate_nonempty_BaryLag(xs::AbstractArray)
    if isempty(xs)
        throw(BaryLagError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
