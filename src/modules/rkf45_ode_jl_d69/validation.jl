function validate_nonempty_Rkf45(xs::AbstractArray)
    if isempty(xs)
        throw(Rkf45Error(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
