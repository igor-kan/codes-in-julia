function validate_nonempty_CrankNicolson(xs::AbstractArray)
    if isempty(xs)
        throw(CrankNicolsonError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
