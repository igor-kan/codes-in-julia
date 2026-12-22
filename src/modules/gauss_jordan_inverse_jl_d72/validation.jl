function validate_nonempty_GaussJordanInv(xs::AbstractArray)
    if isempty(xs)
        throw(GaussJordanInvError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
