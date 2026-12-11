function natural_cubic_spline(xs::Vector{Float64}, ys::Vector{Float64})
    n = length(xs)
    length(ys) == n || throw(SplineD69Error(:shape, "knot and value lengths differ"))
    n >= 2 || throw(SplineD69Error(:size, "need at least two knots"))
    h = [xs[i + 1] - xs[i] for i in 1:(n - 1)]
    all(h .> 0.0) || throw(SplineD69Error(:order, "knots must be strictly increasing"))
    m = zeros(Float64, n)
    if n > 2
        k = n - 2
        a = zeros(Float64, k)
        b = zeros(Float64, k)
        c = zeros(Float64, k)
        d = zeros(Float64, k)
        for i in 1:k
            a[i] = h[i]
            b[i] = 2.0 * (h[i] + h[i + 1])
            c[i] = h[i + 1]
            d[i] = 6.0 * ((ys[i + 2] - ys[i + 1]) / h[i + 1] - (ys[i + 1] - ys[i]) / h[i])
        end
        for i in 2:k
            w = a[i] / b[i - 1]
            b[i] -= w * c[i - 1]
            d[i] -= w * d[i - 1]
        end
        m[n - 1] = d[k] / b[k]
        for i in (k - 1):-1:1
            m[i + 1] = (d[i] - c[i] * m[i + 2]) / b[i]
        end
    end
    return CubicSplineD69(copy(xs), copy(ys), m)
end

function eval_cubic_spline(s::CubicSplineD69, x::Float64)
    xs = s.xs
    n = length(xs)
    (x < xs[1] || x > xs[n]) && throw(SplineD69Error(:domain, "evaluation point outside knot range"))
    i = clamp(searchsortedlast(xs, x), 1, n - 1)
    h = xs[i + 1] - xs[i]
    a = (xs[i + 1] - x) / h
    b = (x - xs[i]) / h
    return a * s.ys[i] + b * s.ys[i + 1] + ((a^3 - a) * s.m[i] + (b^3 - b) * s.m[i + 1]) * h^2 / 6.0
end
