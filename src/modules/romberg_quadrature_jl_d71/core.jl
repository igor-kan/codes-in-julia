function romberg_integrate(f::Function, a::Float64, b::Float64, cfg::RombergConfigD71)
    cfg.levels >= 1 || throw(RombergError(:levels, "levels must be positive"))
    R = zeros(Float64, cfg.levels, cfg.levels)
    h = b - a
    R[1, 1] = 0.5 * h * (f(a) + f(b))
    for k in 2:cfg.levels
        h *= 0.5
        s = 0.0
        for i in 1:(2^(k - 2))
            s += f(a + (2 * i - 1) * h)
        end
        R[k, 1] = 0.5 * R[k - 1, 1] + h * s
        for j in 2:k
            R[k, j] = R[k, j - 1] + (R[k, j - 1] - R[k - 1, j - 1]) / (4^(j - 1) - 1)
        end
    end
    return R[cfg.levels, cfg.levels]
end
