function validate_nonempty_BisectionRoot(xs::AbstractArray)
    if isempty(xs)
        throw(BisectionRootError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
