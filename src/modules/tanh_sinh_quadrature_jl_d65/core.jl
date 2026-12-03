function tanh_sinh_integrate(f::Function, a::Float64, b::Float64, cfg::TanhSinhConfigJ65)
    mid = 0.5 * (a + b)
    half = 0.5 * (b - a)
    total = 0.0
    for k in -cfg.kmax:cfg.kmax
        t = k * cfg.h
        u = (pi / 2) * sinh(t)
        x = tanh(u)
        w = (pi / 2) * cosh(t) / (cosh(u)^2)
        total += w * f(mid + half * x)
    end
    return half * cfg.h * total
end
