function simpson_quad(f::Function, a::Float64, b::Float64, n_even::Int)
    h = (b - a) / n_even
    s = f(a) + f(b)
    for i in 1:(n_even - 1)
        w = (i % 2 == 1) ? 4.0 : 2.0
        s += w * f(a + i * h)
    end
    return SimpResult((h / 3.0) * s, n_even, h)
end
