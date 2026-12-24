function validate_nonempty_NewtP24(xs::AbstractArray)
    if isempty(xs)
        throw(NewtP24Error(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
