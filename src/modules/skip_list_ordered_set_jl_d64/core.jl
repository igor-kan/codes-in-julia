function skip_list_new(levels::Int = 8)
    levels >= 1 || throw(ArgumentError("levels must be positive"))
    head = SkipNode(typemin(Int64), [nothing for _ in 1:levels])
    return SkipListSet(head, levels, 0, UInt64(0x9e3779b97f4a7c15))
end

function skip_random_level!(set::SkipListSet)
    set.rng = set.rng * UInt64(6364136223846793005) + UInt64(1442695040888963407)
    level = 1
    bits = set.rng
    while (bits & UInt64(1)) == UInt64(1) && level < set.levels
        level += 1
        bits >>= 1
    end
    return level
end

function skip_contains(set::SkipListSet, value::Int64)
    node = set.head
    for level in set.levels:-1:1
        while true
            nxt = node.next[level]
            nxt === nothing && break
            nxt.value < value || break
            node = nxt
        end
    end
    nxt = node.next[1]
    return nxt !== nothing && nxt.value == value
end

function skip_insert!(set::SkipListSet, value::Int64)
    update = Vector{SkipNode}(undef, set.levels)
    node = set.head
    for level in set.levels:-1:1
        while true
            nxt = node.next[level]
            nxt === nothing && break
            nxt.value < value || break
            node = nxt
        end
        update[level] = node
    end
    existing = update[1].next[1]
    if existing !== nothing && existing.value == value
        return false
    end
    top = skip_random_level!(set)
    fresh = SkipNode(value, [nothing for _ in 1:set.levels])
    for level in 1:top
        fresh.next[level] = update[level].next[level]
        update[level].next[level] = fresh
    end
    set.count += 1
    return true
end

function skip_delete!(set::SkipListSet, value::Int64)
    update = Vector{SkipNode}(undef, set.levels)
    node = set.head
    for level in set.levels:-1:1
        while true
            nxt = node.next[level]
            nxt === nothing && break
            nxt.value < value || break
            node = nxt
        end
        update[level] = node
    end
    target = update[1].next[1]
    if target === nothing || target.value != value
        return false
    end
    for level in 1:set.levels
        update[level].next[level] === target || break
        update[level].next[level] = target.next[level]
    end
    set.count -= 1
    return true
end

function skip_to_vector(set::SkipListSet)
    out = Int64[]
    node = set.head.next[1]
    while node !== nothing
        push!(out, node.value)
        node = node.next[1]
    end
    return out
end
