function validate_nonempty_NewtonRaphson(xs::AbstractArray)
    if isempty(xs)
        throw(NewtonRaphsonError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
