function validate_nonempty_Hierholzer(xs::AbstractArray)
    if isempty(xs)
        throw(HierholzerError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
