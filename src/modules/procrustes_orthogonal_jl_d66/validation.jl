function validate_nonempty_Procrustes(xs::AbstractArray)
    if isempty(xs)
        throw(ProcrustesError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
