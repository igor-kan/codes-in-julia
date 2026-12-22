function validate_nonempty_FloydCycle(xs::AbstractArray)
    if isempty(xs)
        throw(FloydCycleError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
