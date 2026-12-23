function validate_nonempty_RkPend(xs::AbstractArray)
    if isempty(xs)
        throw(RkPendError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
