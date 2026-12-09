function validate_nonempty_DoolittleLU(xs::AbstractArray)
    if isempty(xs)
        throw(DoolittleLUError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
