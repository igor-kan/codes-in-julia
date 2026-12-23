function hybrid_root(f::Function, a::Float64, b::Float64; tol::Float64 = 1e-11)
    lo = a; hi = b; flo = f(lo); fhi = f(hi)
    for it in 1:80
        mid = 0.5 * (lo + hi)
        if abs(fhi - flo) > 1e-14
            cand = hi - fhi * (hi - lo) / (fhi - flo)
            if lo < cand < hi; mid = cand; end
        end
        fm = f(mid)
        (abs(fm) < tol || abs(hi - lo) < tol) && return RootReport(mid, fm, it)
        if flo * fm <= 0.0
            hi = mid; fhi = fm
        else
            lo = mid; flo = fm
        end
    end
    m = 0.5 * (lo + hi)
    return RootReport(m, f(m), 80)
end
