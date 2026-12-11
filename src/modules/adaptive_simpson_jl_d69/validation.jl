function validate_nonempty_SimpsonD69(xs::AbstractArray)
    if isempty(xs)
        throw(SimpsonD69Error(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
