function radix_heap_new()
    return RadixHeapD73([Tuple{Int, Int}[] for _ in 1:65], 0, 0)
end

function radix_bucket(key::Int, last::Int)
    key >= last || throw(RadixHeapError(:monotone, "key must not decrease"))
    diff = key ⊻ last
    diff == 0 && return 0
    return floor(Int, log2(diff)) + 1
end

function radix_heap_push(h::RadixHeapD73, key::Int, val::Int)
    b = radix_bucket(key, h.last)
    push!(h.buckets[b + 1], (key, val))
    h.count += 1
    return nothing
end

function radix_heap_pop(h::RadixHeapD73)
    h.count > 0 || throw(RadixHeapError(:empty, "heap is empty"))
    if isempty(h.buckets[1])
        idx = 2
        while idx <= 65 && isempty(h.buckets[idx])
            idx += 1
        end
        items = h.buckets[idx]
        new_last = minimum(first(it) for it in items)
        h.last = new_last
        h.buckets[idx] = Tuple{Int, Int}[]
        for (k, v) in items
            push!(h.buckets[radix_bucket(k, new_last) + 1], (k, v))
        end
    end
    item = pop!(h.buckets[1])
    h.count -= 1
    return item
end
