function rkf45_step(f::Function, t::Float64, y::Float64, h::Float64)
    k1 = h * f(t, y)
    k2 = h * f(t + h / 4.0, y + k1 / 4.0)
    k3 = h * f(t + 3.0 * h / 8.0, y + 3.0 * k1 / 32.0 + 9.0 * k2 / 32.0)
    k4 = h * f(t + 12.0 * h / 13.0, y + 1932.0 * k1 / 2197.0 - 7200.0 * k2 / 2197.0 + 7296.0 * k3 / 2197.0)
    k5 = h * f(t + h, y + 439.0 * k1 / 216.0 - 8.0 * k2 + 3680.0 * k3 / 513.0 - 845.0 * k4 / 4104.0)
    k6 = h * f(t + h / 2.0, y - 8.0 * k1 / 27.0 + 2.0 * k2 - 3544.0 * k3 / 2565.0 +
                1859.0 * k4 / 4104.0 - 11.0 * k5 / 40.0)
    y4 = y + 25.0 * k1 / 216.0 + 1408.0 * k3 / 2565.0 + 2197.0 * k4 / 4104.0 - k5 / 5.0
    y5 = y + 16.0 * k1 / 135.0 + 6656.0 * k3 / 12825.0 + 28561.0 * k4 / 56430.0 -
         9.0 * k5 / 50.0 + 2.0 * k6 / 55.0
    return y4, y5
end

function solve_rkf45(f::Function, t0::Float64, tf::Float64, y0::Float64, cfg::RkfConfigD69)
    tf > t0 || throw(Rkf45Error(:interval, "need tf > t0"))
    cfg.h0 > 0.0 || throw(Rkf45Error(:step, "initial step must be positive"))
    t = t0
    y = y0
    h = min(cfg.h0, tf - t0)
    for _ in 1:200000
        t >= tf && break
        h = min(h, tf - t)
        y4, y5 = rkf45_step(f, t, y, h)
        err = abs(y5 - y4)
        scale = cfg.atol + cfg.rtol * max(abs(y), abs(y5))
        if err <= scale
            t += h
            y = y5
        end
        ratio = err == 0.0 ? 4.0 : clamp(0.9 * (scale / err)^(1.0 / 5.0), 0.2, 4.0)
        h = max(h * ratio, 1e-12)
    end
    return y
end
