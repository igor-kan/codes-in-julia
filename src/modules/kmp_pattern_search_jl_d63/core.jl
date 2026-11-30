function kmp_prefix(table::AbstractString)
    chars = collect(table)
    n = length(chars)
    pi = zeros(Int, n)
    k = 0
    for i in 2:n
        while k > 0 && chars[i] != chars[k + 1]
            k = pi[k]
        end
        if chars[i] == chars[k + 1]
            k += 1
        end
        pi[i] = k
    end
    return pi
end

function kmp_search(text::AbstractString, pattern::AbstractString)
    pat = collect(pattern)
    txt = collect(text)
    positions = Int[]
    if isempty(pat)
        return KmpMatch(Int[], positions)
    end
    pi = kmp_prefix(pattern)
    k = 0
    for i in 1:length(txt)
        while k > 0 && txt[i] != pat[k + 1]
            k = pi[k]
        end
        if txt[i] == pat[k + 1]
            k += 1
        end
        if k == length(pat)
            push!(positions, i - k + 1)
            k = pi[k]
        end
    end
    return KmpMatch(pi, positions)
end
