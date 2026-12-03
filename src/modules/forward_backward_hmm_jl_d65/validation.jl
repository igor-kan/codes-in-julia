function validate_nonempty_ForwardBackward(xs::AbstractArray)
    if isempty(xs)
        throw(ForwardBackwardError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
