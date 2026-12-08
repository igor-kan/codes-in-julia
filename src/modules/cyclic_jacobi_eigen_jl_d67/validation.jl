function validate_nonempty_JacobiEigen(xs::AbstractArray)
    if isempty(xs)
        throw(JacobiEigenError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
