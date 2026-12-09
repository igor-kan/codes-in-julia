function cg_dot(a::Vector{Float64}, b::Vector{Float64})
    s = 0.0
    @inbounds for i in eachindex(a)
        s += a[i] * b[i]
    end
    return s
end

function conjugate_gradient(A::Matrix{Float64}, b::Vector{Float64}, cfg::CgConfigD68)
    n = length(b)
    size(A) == (n, n) || throw(ConjGradError(:shape, "matrix and vector dimensions disagree"))
    x = zeros(Float64, n)
    r = copy(b)
    p = copy(r)
    rsold = cg_dot(r, r)
    rsold < 1e-30 && return x
    for _ in 1:cfg.max_iter
        Ap = A * p
        denom = cg_dot(p, Ap)
        abs(denom) < 1e-30 && break
        alpha = rsold / denom
        x .+= alpha .* p
        r .-= alpha .* Ap
        rsnew = cg_dot(r, r)
        rsnew < cfg.tol^2 && break
        p .= r .+ (rsnew / rsold) .* p
        rsold = rsnew
    end
    return x
end
