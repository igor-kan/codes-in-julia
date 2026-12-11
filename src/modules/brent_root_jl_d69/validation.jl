function validate_nonempty_BrentRoot(xs::AbstractArray)
    if isempty(xs)
        throw(BrentRootError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
