function bisection_root(f::Function, a::Float64, b::Float64, cfg::BisectionConfigJ67)
    fa = f(a)
    fb = f(b)
    fa * fb > 0.0 && throw(BisectionRootError(:no_bracket, "function must change sign on the interval"))
    lo = a
    hi = b
    flo = fa
    for _ in 1:cfg.max_iter
        mid = 0.5 * (lo + hi)
        fmid = f(mid)
        if abs(fmid) < cfg.tol || abs(hi - lo) < cfg.tol
            return mid
        end
        if flo * fmid < 0.0
            hi = mid
        else
            lo = mid
            flo = fmid
        end
    end
    return 0.5 * (lo + hi)
end
