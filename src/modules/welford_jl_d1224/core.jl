function welford_moments(xs::Vector{Float64})
    n = 0; mu = 0.0; m2 = 0.0
    for v in xs
        n += 1
        d1 = v - mu
        mu += d1 / n
        m2 += d1 * (v - mu)
    end
    return OnlineMoments(n, mu, n > 1 ? m2 / (n - 1) : 0.0)
end
