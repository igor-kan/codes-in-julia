function validate_nonempty_BooleRule(xs::AbstractArray)
    if isempty(xs)
        throw(BooleRuleError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
