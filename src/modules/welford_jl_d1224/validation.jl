function validate_nonempty_Welf24(xs::AbstractArray)
    if isempty(xs)
        throw(Welf24Error(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
