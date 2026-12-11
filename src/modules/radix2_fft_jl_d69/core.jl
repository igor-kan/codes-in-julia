function next_power_of_two(n::Int)
    p = 1
    while p < n
        p <<= 1
    end
    return p
end

function fft_radix2(signal::Vector{Float64})
    n = length(signal)
    n == 0 && return FftResultD69(Float64[], Float64[])
    m = next_power_of_two(n)
    re = vcat(signal, zeros(Float64, m - n))
    im = zeros(Float64, m)
    j = 1
    for i in 1:(m - 1)
        if i < j
            re[i], re[j] = re[j], re[i]
            im[i], im[j] = im[j], im[i]
        end
        k = m >> 1
        while k >= 1 && j + k > m
            j -= k
            k >>= 1
        end
        j += k
    end
    len = 2
    while len <= m
        ang = -2.0 * pi / len
        wlen_re = cos(ang)
        wlen_im = sin(ang)
        half = len >> 1
        for start in 1:len:m
            wre = 1.0
            wim = 0.0
            for k in 0:(half - 1)
                u = start + k
                v = u + half
                tre = re[v] * wre - im[v] * wim
                tim = re[v] * wim + im[v] * wre
                re[v] = re[u] - tre
                im[v] = im[u] - tim
                re[u] += tre
                im[u] += tim
                nwre = wre * wlen_re - wim * wlen_im
                wim = wre * wlen_im + wim * wlen_re
                wre = nwre
            end
        end
        len <<= 1
    end
    return FftResultD69(re, im)
end
