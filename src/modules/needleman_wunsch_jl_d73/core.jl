function needleman_wunsch(a::String, b::String, match_score::Int = 2, mismatch_score::Int = -1, gap_score::Int = -2)
    xs = collect(a)
    ys = collect(b)
    m = length(xs)
    n = length(ys)
    dp = zeros(Int, m + 1, n + 1)
    for i in 1:m
        dp[i + 1, 1] = i * gap_score
    end
    for j in 1:n
        dp[1, j + 1] = j * gap_score
    end
    for i in 1:m
        for j in 1:n
            s = xs[i] == ys[j] ? match_score : mismatch_score
            dp[i + 1, j + 1] = max(dp[i, j] + s, dp[i, j + 1] + gap_score, dp[i + 1, j] + gap_score)
        end
    end
    i = m
    j = n
    out_a = Char[]
    out_b = Char[]
    while i > 0 || j > 0
        if i > 0 && j > 0
            s = xs[i] == ys[j] ? match_score : mismatch_score
            if dp[i + 1, j + 1] == dp[i, j] + s
                push!(out_a, xs[i])
                push!(out_b, ys[j])
                i -= 1
                j -= 1
                continue
            end
        end
        if i > 0 && dp[i + 1, j + 1] == dp[i, j + 1] + gap_score
            push!(out_a, xs[i])
            push!(out_b, '-')
            i -= 1
        else
            push!(out_a, '-')
            push!(out_b, ys[j])
            j -= 1
        end
    end
    return AlignResultD73(dp[m + 1, n + 1], String(reverse(out_a)), String(reverse(out_b)))
end
