function trapezoid_rule(f::Function, a::Float64, b::Float64, n::Int)
    h = (b - a) / n
    s = 0.5 * (f(a) + f(b))
    for i in 1:(n - 1)
        s += f(a + i * h)
    end
    return s * h
end

function romberg_integrate(f::Function, a::Float64, b::Float64, cfg::RombergConfigD68)
    levels = cfg.levels
    levels >= 1 || throw(RombergError(:levels, "need at least one level"))
    r = zeros(Float64, levels, levels)
    r[1, 1] = trapezoid_rule(f, a, b, 1)
    for k in 2:levels
        r[k, 1] = trapezoid_rule(f, a, b, 2^(k - 1))
        for j in 2:k
            factor = 4.0^(j - 1)
            r[k, j] = (factor * r[k, j - 1] - r[k - 1, j - 1]) / (factor - 1.0)
        end
        if abs(r[k, k] - r[k - 1, k - 1]) < cfg.tol
            return r[k, k]
        end
    end
    return r[levels, levels]
end
