function validate_nonempty_ConjGrad(xs::AbstractArray)
    if isempty(xs)
        throw(ConjGradError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
