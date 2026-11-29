function manacher(text::AbstractString)
    chars = collect(text)
    n = length(chars)
    if n == 0
        return PalindromeRadii(Int[], 0, 0)
    end
    m = 2 * n + 1
    t = Vector{Char}(undef, m)
    t[1] = '#'
    for i in 1:n
        t[2 * i] = chars[i]
        t[2 * i + 1] = '#'
    end
    p = zeros(Int, m)
    centre = 1
    right = 1
    for i in 1:m
        mirror = 2 * centre - i
        if i < right
            p[i] = min(right - i, p[mirror])
        end
        while i - p[i] - 1 >= 1 && i + p[i] + 1 <= m && t[i - p[i] - 1] == t[i + p[i] + 1]
            p[i] += 1
        end
        if i + p[i] > right
            centre = i
            right = i + p[i]
        end
    end
    best = 1
    for i in 2:m
        if p[i] > p[best]
            best = i
        end
    end
    return PalindromeRadii(p, best, p[best])
end
