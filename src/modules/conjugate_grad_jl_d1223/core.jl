function cg_solve(a::Matrix{Float64}, b::Vector{Float64}; tol::Float64 = 1e-10)
    x = zeros(Float64, length(b))
    r = copy(b)
    p = copy(r)
    rs = sum(r .* r)
    it = 0
    for k in 1:max(2 * length(b), 10)
        sqrt(rs) < tol && break
        it = k
        ap = a * p
        alpha = rs / sum(p .* ap)
        x .+= alpha .* p
        r .-= alpha .* ap
        rs_new = sum(r .* r)
        p .= r .+ (rs_new / rs) .* p
        rs = rs_new
    end
    return CgSolution(x, sqrt(rs), it)
end
