function fenwick_build(values::Vector{Int64})
    n = length(values)
    tree = zeros(Int64, n + 1)
    for i in 1:n
        tree[i] += values[i]
        parent = i + (i & -i)
        if parent <= n
            tree[parent] += tree[i]
        end
    end
    return FenwickTree(tree, n)
end

function fenwick_add(ft::FenwickTree, index::Int, delta::Int64)
    1 <= index <= ft.size || throw(ArgumentError("index out of range"))
    i = index
    while i <= ft.size
        ft.tree[i] += delta
        i += i & -i
    end
    return ft
end

function fenwick_prefix(ft::FenwickTree, index::Int)
    (0 <= index <= ft.size) || throw(ArgumentError("index out of range"))
    i = index
    total = Int64(0)
    while i > 0
        total += ft.tree[i]
        i -= i & -i
    end
    return total
end

function fenwick_range_sum(ft::FenwickTree, lo::Int, hi::Int)
    1 <= lo <= hi <= ft.size || throw(ArgumentError("invalid range"))
    return fenwick_prefix(ft, hi) - fenwick_prefix(ft, lo - 1)
end
