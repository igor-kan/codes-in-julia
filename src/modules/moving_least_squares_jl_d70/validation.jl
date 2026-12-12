function validate_nonempty_MlsFit(xs::AbstractArray)
    if isempty(xs)
        throw(MlsFitError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
