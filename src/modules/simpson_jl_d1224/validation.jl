function validate_nonempty_Simp24(xs::AbstractArray)
    if isempty(xs)
        throw(Simp24Error(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
