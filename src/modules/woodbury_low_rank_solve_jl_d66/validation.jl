function validate_nonempty_Woodbury(xs::AbstractArray)
    if isempty(xs)
        throw(WoodburyError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
