function validate_nonempty_Hull(xs::AbstractArray)
    if isempty(xs)
        throw(HullError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
