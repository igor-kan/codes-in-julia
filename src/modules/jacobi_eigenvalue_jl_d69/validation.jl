function validate_nonempty_JacobiEig(xs::AbstractArray)
    if isempty(xs)
        throw(JacobiEigError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
