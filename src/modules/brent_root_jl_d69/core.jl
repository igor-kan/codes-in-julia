function brent_root(f::Function, a0::Float64, b0::Float64, cfg::BrentConfigD69)
    a = a0
    b = b0
    fa = f(a)
    fb = f(b)
    fa * fb >= 0.0 && throw(BrentRootError(:bracket, "endpoints must bracket a root"))
    if abs(fa) < abs(fb)
        a, b = b, a
        fa, fb = fb, fa
    end
    c = a
    fc = fa
    mflag = true
    d = 0.0
    for _ in 1:cfg.max_iter
        (fb == 0.0 || abs(b - a) < cfg.tol) && return b
        if fa != fc && fb != fc
            s = a * fb * fc / ((fa - fb) * (fa - fc)) +
                b * fa * fc / ((fb - fa) * (fb - fc)) +
                c * fa * fb / ((fc - fa) * (fc - fb))
        else
            s = b - fb * (b - a) / (fb - fa)
        end
        lo = (3.0 * a + b) / 4.0
        outside = !(min(lo, b) < s < max(lo, b))
        slow1 = mflag && abs(s - b) >= abs(b - c) / 2.0
        slow2 = !mflag && abs(s - b) >= abs(c - d) / 2.0
        if outside || slow1 || slow2
            s = 0.5 * (a + b)
            mflag = true
        else
            mflag = false
        end
        fs = f(s)
        d = c
        c = b
        fc = fb
        if fa * fs < 0.0
            b = s
            fb = fs
        else
            a = s
            fa = fs
        end
        if abs(fa) < abs(fb)
            a, b = b, a
            fa, fb = fb, fa
        end
    end
    return b
end
