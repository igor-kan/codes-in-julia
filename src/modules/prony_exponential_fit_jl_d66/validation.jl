function validate_nonempty_Prony(xs::AbstractArray)
    if isempty(xs)
        throw(PronyError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
