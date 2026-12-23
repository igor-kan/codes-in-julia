function fft_r2(buf::Vector{ComplexF64}; invert::Bool = false)
    a = copy(buf); n = length(a); j = 1
    for i in 2:n
        bit = n >> 1
        while (j - 1) & bit != 0; j -= bit; bit >>= 1; end
        j += bit
        if i < j; a[i], a[j] = a[j], a[i]; end
    end
    len = 2
    while len <= n
        ang = 2.0 * pi / len * (invert ? -1.0 : 1.0)
        wlen = ComplexF64(cos(ang), sin(ang))
        half = len >> 1
        for i in 1:len:n
            w = 1.0 + 0.0im
            for k in 0:(half - 1)
                u = a[i + k]
                v = a[i + k + half] * w
                a[i + k] = u + v
                a[i + k + half] = u - v
                w *= wlen
            end
        end
        len <<= 1
    end
    invert && (a ./= n)
    return a
end
