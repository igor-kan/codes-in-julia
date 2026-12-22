function validate_nonempty_LaguerreBasis(xs::AbstractArray)
    if isempty(xs)
        throw(LaguerreBasisError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
