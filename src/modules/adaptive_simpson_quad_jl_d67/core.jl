function simpson_rule(f::Function, a::Float64, b::Float64)
    mid = 0.5 * (a + b)
    return (b - a) / 6.0 * (f(a) + 4.0 * f(mid) + f(b))
end

function adaptive_simpson_rec(f::Function, a::Float64, b::Float64, tol::Float64, whole::Float64, depth::Int, max_depth::Int)
    mid = 0.5 * (a + b)
    left = simpson_rule(f, a, mid)
    right = simpson_rule(f, mid, b)
    delta = left + right - whole
    if depth >= max_depth || abs(delta) <= 15.0 * tol
        return left + right + delta / 15.0
    end
    return adaptive_simpson_rec(f, a, mid, tol / 2.0, left, depth + 1, max_depth) +
           adaptive_simpson_rec(f, mid, b, tol / 2.0, right, depth + 1, max_depth)
end

function adaptive_simpson(f::Function, a::Float64, b::Float64, cfg::SimpsonConfigJ67)
    whole = simpson_rule(f, a, b)
    return adaptive_simpson_rec(f, a, b, cfg.tol, whole, 1, cfg.max_depth)
end
