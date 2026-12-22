function validate_nonempty_Gf2Gauss(xs::AbstractArray)
    if isempty(xs)
        throw(Gf2GaussError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
