function validate_nonempty_FftRadix2(xs::AbstractArray)
    if isempty(xs)
        throw(FftRadix2Error(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
