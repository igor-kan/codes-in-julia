function bs_modified_midpoint(f::Function, t0::Float64, span::Float64, n::Int, y0::Float64)
    h = span / n
    z0 = y0
    z1 = y0 + h * f(t0, y0)
    for m in 1:(n - 1)
        z2 = z0 + 2.0 * h * f(t0 + m * h, z1)
        z0 = z1
        z1 = z2
    end
    return 0.5 * (z0 + z1 + h * f(t0 + span, z1))
end

function bs_step(f::Function, t::Float64, y::Float64, span::Float64, levels::Int)
    counts = [2 * (k + 1) for k in 1:levels]
    tab = zeros(Float64, levels, levels)
    for k in 1:levels
        tab[k, 1] = bs_modified_midpoint(f, t, span, counts[k], y)
    end
    for j in 2:levels
        for k in j:levels
            ratio = (Float64(counts[k]) / Float64(counts[k - j + 1]))^2 - 1.0
            tab[k, j] = tab[k, j - 1] + (tab[k, j - 1] - tab[k - 1, j - 1]) / ratio
        end
    end
    estimate = tab[levels, levels]
    error = abs(estimate - tab[levels - 1, levels - 1])
    return estimate, error
end

function bulirsch_stoer(f::Function, t0::Float64, t1::Float64, y0::Float64, cfg::BsConfigJ66)
    t = t0
    y = y0
    span = t1 - t0
    for _ in 1:2000
        abs(span) < 1e-14 && break
        estimate, err = bs_step(f, t, y, span, cfg.levels)
        if err <= cfg.tol || abs(span) < 1e-12
            t += span
            y = estimate
            span = t1 - t
        else
            span *= 0.5
        end
    end
    return y
end
