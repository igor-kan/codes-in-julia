function validate_nonempty_SecantRoot(xs::AbstractArray)
    if isempty(xs)
        throw(SecantRootError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
