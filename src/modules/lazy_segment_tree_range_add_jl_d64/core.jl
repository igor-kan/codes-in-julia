function lazy_seg_build(values::Vector{Int64})
    n = length(values)
    tree = zeros(Int64, 4 * max(n, 1))
    lazy = zeros(Int64, 4 * max(n, 1))
    function build(node::Int, lo::Int, hi::Int)
        if lo == hi
            tree[node] = values[lo]
            return
        end
        mid = (lo + hi) >>> 1
        build(node << 1, lo, mid)
        build((node << 1) | 1, mid + 1, hi)
        tree[node] = max(tree[node << 1], tree[(node << 1) | 1])
    end
    n > 0 && build(1, 1, n)
    return LazySegmentTree(tree, lazy, n)
end

function lazy_apply!(seg::LazySegmentTree, node::Int, delta::Int64)
    seg.tree[node] += delta
    seg.lazy[node] += delta
end

function lazy_push!(seg::LazySegmentTree, node::Int)
    pending = seg.lazy[node]
    pending == 0 && return
    lazy_apply!(seg, node << 1, pending)
    lazy_apply!(seg, (node << 1) | 1, pending)
    seg.lazy[node] = 0
end

function lazy_add!(seg::LazySegmentTree, ql::Int, qr::Int, delta::Int64; node::Int = 1, lo::Int = 1, hi::Int = seg.n)
    (ql > hi || qr < lo) && return
    if ql <= lo && hi <= qr
        lazy_apply!(seg, node, delta)
        return
    end
    lazy_push!(seg, node)
    mid = (lo + hi) >>> 1
    lazy_add!(seg, ql, qr, delta; node = node << 1, lo = lo, hi = mid)
    lazy_add!(seg, ql, qr, delta; node = (node << 1) | 1, lo = mid + 1, hi = hi)
    seg.tree[node] = max(seg.tree[node << 1], seg.tree[(node << 1) | 1])
end

function lazy_max(seg::LazySegmentTree, ql::Int, qr::Int; node::Int = 1, lo::Int = 1, hi::Int = seg.n)
    (ql > hi || qr < lo) && return typemin(Int64)
    if ql <= lo && hi <= qr
        return seg.tree[node]
    end
    lazy_push!(seg, node)
    mid = (lo + hi) >>> 1
    left_best = lazy_max(seg, ql, qr; node = node << 1, lo = lo, hi = mid)
    right_best = lazy_max(seg, ql, qr; node = (node << 1) | 1, lo = mid + 1, hi = hi)
    return max(left_best, right_best)
end
