function boole_integrate(f::Function, a::Float64, b::Float64, cfg::BooleConfigD72)
    cfg.panels >= 1 || throw(BooleRuleError(:panels, "panels must be positive"))
    n = 4 * cfg.panels
    h = (b - a) / n
    total = 0.0
    for p in 0:(cfg.panels - 1)
        x0 = a + (4 * p) * h
        x1 = x0 + h
        x2 = x0 + 2.0 * h
        x3 = x0 + 3.0 * h
        x4 = x0 + 4.0 * h
        total += (2.0 * h / 45.0) * (7.0 * f(x0) + 32.0 * f(x1) + 12.0 * f(x2) + 32.0 * f(x3) + 7.0 * f(x4))
    end
    return total
end
