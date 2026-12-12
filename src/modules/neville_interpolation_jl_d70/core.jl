function neville_interp(xs::Vector{Float64}, ys::Vector{Float64}, x::Float64)
    n = length(xs)
    length(ys) == n || throw(NevilleError(:shape, "node and value lengths differ"))
    n >= 2 || throw(NevilleError(:size, "need at least two nodes"))
    work = copy(ys)
    for k in 1:(n - 1)
        for i in 1:(n - k)
            denom = xs[i + k] - xs[i]
            denom == 0.0 && throw(NevilleError(:order, "nodes must be distinct"))
            work[i] = ((x - xs[i]) * work[i + 1] - (x - xs[i + k]) * work[i]) / denom
        end
    end
    return work[1]
end
