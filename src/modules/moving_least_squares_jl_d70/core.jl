function moving_least_squares(xs::Vector{Float64}, ys::Vector{Float64},
                              x::Float64, cfg::MlsConfigD70)
    length(xs) == length(ys) || throw(MlsFitError(:shape, "coordinate and value lengths differ"))
    isempty(xs) && throw(MlsFitError(:empty, "need at least one sample"))
    cfg.bandwidth > 0.0 || throw(MlsFitError(:bandwidth, "bandwidth must be positive"))
    h2 = 2.0 * cfg.bandwidth^2
    sw = 0.0
    sx = 0.0
    sy = 0.0
    for (xi, yi) in zip(xs, ys)
        wgt = exp(-((x - xi)^2) / h2)
        sw += wgt
        sx += wgt * xi
        sy += wgt * yi
    end
    sw > 0.0 || return sum(ys) / length(ys)
    mx = sx / sw
    my = sy / sw
    sxx = 0.0
    sxy = 0.0
    for (xi, yi) in zip(xs, ys)
        wgt = exp(-((x - xi)^2) / h2)
        dx = xi - mx
        sxx += wgt * dx * dx
        sxy += wgt * dx * (yi - my)
    end
    slope = sxx > 1e-18 ? sxy / sxx : 0.0
    return my + slope * (x - mx)
end
