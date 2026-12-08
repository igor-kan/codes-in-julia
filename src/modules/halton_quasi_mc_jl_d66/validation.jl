function validate_nonempty_HaltonQmc(xs::AbstractArray)
    if isempty(xs)
        throw(HaltonQmcError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
