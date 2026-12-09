function secant_root(f::Function, x0::Float64, x1::Float64, cfg::SecantConfigD68)
    a = x0
    b = x1
    fa = f(a)
    fb = f(b)
    for _ in 1:cfg.max_iter
        abs(fb) < cfg.tol && return b
        denom = fb - fa
        abs(denom) < 1e-15 && throw(SecantRootError(:flat, "secant slope vanished"))
        c = b - fb * (b - a) / denom
        a, b = b, c
        fa, fb = fb, f(c)
    end
    return b
end
