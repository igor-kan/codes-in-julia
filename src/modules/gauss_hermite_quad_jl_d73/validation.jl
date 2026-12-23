function validate_nonempty_GaussHermite(xs::AbstractArray)
    if isempty(xs)
        throw(GaussHermiteError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
