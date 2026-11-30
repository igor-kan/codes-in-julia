function validate_nonempty_MedianOfMedians(xs::AbstractArray)
    if isempty(xs)
        throw(MedianOfMediansError(:empty, "input array must be non-empty"))
    end
    return length(xs)
end
