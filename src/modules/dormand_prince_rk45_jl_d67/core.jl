function dp45_step(f::Function, t::Float64, y::Float64, h::Float64)
    k1 = f(t, y)
    k2 = f(t + h / 5, y + h * (k1 / 5))
    k3 = f(t + 3h / 10, y + h * (3k1 / 40 + 9k2 / 40))
    k4 = f(t + 4h / 5, y + h * (44k1 / 45 - 56k2 / 15 + 32k3 / 9))
    k5 = f(t + 8h / 9, y + h * (19372k1 / 6561 - 25360k2 / 2187 + 64448k3 / 6561 - 212k4 / 729))
    k6 = f(t + h, y + h * (9017k1 / 3168 - 355k2 / 33 + 46732k3 / 5247 + 49k4 / 176 - 5103k5 / 18656))
    y5 = y + h * (35k1 / 384 + 500k3 / 1113 + 125k4 / 192 - 2187k5 / 6784 + 11k6 / 84)
    k7 = f(t + h, y5)
    y4 = y + h * (5179k1 / 57600 + 7571k3 / 16695 + 393k4 / 640 - 92097k5 / 339200 + 187k6 / 2100 + k7 / 40)
    return Dp45ResultJ67(y5, abs(y5 - y4))
end

function dp45_integrate(f::Function, t0::Float64, t1::Float64, y0::Float64, tol::Float64)
    t = t0
    y = y0
    h = (t1 - t0) / 16.0
    for _ in 1:100000
        abs(t - t1) < 1e-14 && break
        if t + h > t1
            h = t1 - t
        end
        res = dp45_step(f, t, y, h)
        if res.err <= tol || abs(h) < 1e-13
            t += h
            y = res.y
        else
            h *= 0.5
        end
    end
    return y
end
