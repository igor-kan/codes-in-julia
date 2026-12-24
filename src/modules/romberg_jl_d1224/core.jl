function romberg_quad(f::Function, a::Float64, b::Float64, max_k::Int)
    r = zeros(Float64, max_k, max_k)
    h = b - a
    r[1, 1] = 0.5 * h * (f(a) + f(b))
    nstep = 1
    for i in 2:max_k
        h *= 0.5
        s = sum(f(a + (2 * m - 1) * h) for m in 1:nstep)
        r[i, 1] = 0.5 * r[i - 1, 1] + h * s
        nstep *= 2
        pow4 = 4.0
        for j in 2:i
            r[i, j] = r[i, j - 1] + (r[i, j - 1] - r[i - 1, j - 1]) / (pow4 - 1.0)
            pow4 *= 4.0
        end
    end
    err = max_k >= 2 ? abs(r[max_k, max_k] - r[max_k - 1, max_k - 1]) : 0.0
    return RombergOut(r[max_k, max_k], max_k, err)
end
