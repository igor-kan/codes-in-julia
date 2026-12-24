function validate_nonempty_Pwr24(xs::AbstractArray)
    if isempty(xs)
        throw(Pwr24Error(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
