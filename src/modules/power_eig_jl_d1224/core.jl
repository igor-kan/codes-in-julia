function power_eigen(a::Matrix{Float64}; max_iter::Int = 60)
    n = size(a, 1)
    v = fill(1.0 / sqrt(n), n)
    lam = 0.0
    for _ in 1:max_iter
        w = a * v
        lam = sum(v .* w)
        v = w ./ sqrt(sum(abs2, w))
    end
    return EigenPair(lam, v, max_iter)
end
