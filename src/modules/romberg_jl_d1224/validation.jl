function validate_nonempty_Romb24(xs::AbstractArray)
    if isempty(xs)
        throw(Romb24Error(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
