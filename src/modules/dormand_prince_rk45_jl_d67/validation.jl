function validate_nonempty_DormandPrince(xs::AbstractArray)
    if isempty(xs)
        throw(DormandPrinceError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
