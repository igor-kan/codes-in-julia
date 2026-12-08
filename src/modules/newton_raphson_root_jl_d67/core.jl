function newton_raphson_root(f::Function, df::Function, x0::Float64, cfg::NewtonConfigJ67)
    x = x0
    for _ in 1:cfg.max_iter
        fx = f(x)
        abs(fx) < cfg.tol && return x
        dfx = df(x)
        abs(dfx) < 1e-15 && throw(NewtonRaphsonError(:flat, "derivative vanished"))
        x -= fx / dfx
    end
    return x
end
