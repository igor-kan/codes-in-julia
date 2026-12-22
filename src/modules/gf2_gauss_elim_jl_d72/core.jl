function gf2_rank(A::Matrix{Bool})
    m, n = size(A)
    m >= 1 && n >= 1 || throw(Gf2GaussError(:size, "matrix must be non-empty"))
    M = copy(A)
    row = 1
    pivots = Int[]
    for col in 1:n
        piv = 0
        for r in row:m
            if M[r, col]
                piv = r
                break
            end
        end
        piv == 0 && continue
        if piv != row
            for j in 1:n
                M[row, j], M[piv, j] = M[piv, j], M[row, j]
            end
        end
        for r in 1:m
            if r != row && M[r, col]
                for j in 1:n
                    M[r, j] = M[r, j] != M[row, j]
                end
            end
        end
        push!(pivots, col)
        row += 1
        row > m && break
    end
    return Gf2RankD72(length(pivots), pivots)
end

function gf2_solve(A::Matrix{Bool}, b::Vector{Bool})
    m, n = size(A)
    length(b) == m || throw(Gf2GaussError(:shape, "rhs length mismatch"))
    M = hcat(copy(A), reshape(copy(b), m, 1))
    row = 1
    pivots = Int[]
    for col in 1:n
        piv = 0
        for r in row:m
            if M[r, col]
                piv = r
                break
            end
        end
        piv == 0 && continue
        if piv != row
            for j in 1:(n + 1)
                M[row, j], M[piv, j] = M[piv, j], M[row, j]
            end
        end
        for r in 1:m
            if r != row && M[r, col]
                for j in 1:(n + 1)
                    M[r, j] = M[r, j] != M[row, j]
                end
            end
        end
        push!(pivots, col)
        row += 1
        row > m && break
    end
    for r in 1:m
        all_zero = true
        for j in 1:n
            if M[r, j]
                all_zero = false
                break
            end
        end
        if all_zero && M[r, n + 1]
            throw(Gf2GaussError(:inconsistent, "linear system has no solution"))
        end
    end
    x = fill(false, n)
    for (r, col) in enumerate(pivots)
        x[col] = M[r, n + 1]
    end
    return x
end
