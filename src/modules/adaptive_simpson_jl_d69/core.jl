function simpson_panel(f::Function, a::Float64, b::Float64, fa::Float64, fm::Float64, fb::Float64)
    return (b - a) / 6.0 * (fa + 4.0 * fm + fb)
end

function adaptive_simpson_rec(f::Function, a::Float64, b::Float64, fa::Float64, fm::Float64,
                              fb::Float64, whole::Float64, tol::Float64, depth::Int)
    m = 0.5 * (a + b)
    lm = 0.5 * (a + m)
    rm = 0.5 * (m + b)
    flm = f(lm)
    frm = f(rm)
    left = simpson_panel(f, a, m, fa, flm, fm)
    right = simpson_panel(f, m, b, fm, frm, fb)
    delta = left + right - whole
    if depth <= 0 || abs(delta) <= 15.0 * tol
        return left + right + delta / 15.0
    end
    return adaptive_simpson_rec(f, a, m, fa, flm, fm, left, tol / 2.0, depth - 1) +
           adaptive_simpson_rec(f, m, b, fm, frm, fb, right, tol / 2.0, depth - 1)
end

function adaptive_simpson(f::Function, a::Float64, b::Float64, cfg::SimpsonConfigD69)
    b > a || throw(SimpsonD69Error(:interval, "need b > a"))
    cfg.max_depth >= 0 || throw(SimpsonD69Error(:depth, "depth must be non-negative"))
    fa = f(a)
    fb = f(b)
    m = 0.5 * (a + b)
    fm = f(m)
    whole = simpson_panel(f, a, b, fa, fm, fb)
    return adaptive_simpson_rec(f, a, b, fa, fm, fb, whole, cfg.tol, cfg.max_depth)
end
