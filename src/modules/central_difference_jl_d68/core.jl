function central_derivative(f::Function, x::Float64, cfg::CentralDifferenceConfigD68)
    h = cfg.h
    h > 0.0 || throw(CentralDiffError(:step, "step size must be positive"))
    return (f(x + h) - f(x - h)) / (2.0 * h)
end

function richardson_derivative(f::Function, x::Float64, cfg::CentralDifferenceConfigD68)
    h = cfg.h
    h > 0.0 || throw(CentralDiffError(:step, "step size must be positive"))
    d1 = (f(x + h) - f(x - h)) / (2.0 * h)
    d2 = (f(x + h / 2.0) - f(x - h / 2.0)) / h
    return (4.0 * d2 - d1) / 3.0
end
