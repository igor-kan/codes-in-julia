function ac_new()
    return AhoAutomaton([AhoNode(Dict{Char, Int}(), 0, Int[])], String[])
end

function ac_add!(ac::AhoAutomaton, pattern::String)
    push!(ac.patterns, pattern)
    idx = length(ac.patterns)
    node = 1
    for ch in pattern
        nxt = get(ac.nodes[node].children, ch, 0)
        if nxt == 0
            push!(ac.nodes, AhoNode(Dict{Char, Int}(), 0, Int[]))
            nxt = length(ac.nodes)
            ac.nodes[node].children[ch] = nxt
        end
        node = nxt
    end
    push!(ac.nodes[node].outputs, idx)
    return ac
end

function ac_build!(ac::AhoAutomaton)
    queue = Int[]
    for (_, child) in ac.nodes[1].children
        ac.nodes[child].fail = 1
        push!(queue, child)
    end
    head = 1
    while head <= length(queue)
        cur = queue[head]
        head += 1
        for (ch, child) in ac.nodes[cur].children
            f = ac.nodes[cur].fail
            while f != 1 && !haskey(ac.nodes[f].children, ch)
                f = ac.nodes[f].fail
            end
            if haskey(ac.nodes[f].children, ch) && ac.nodes[f].children[ch] != child
                ac.nodes[child].fail = ac.nodes[f].children[ch]
            else
                ac.nodes[child].fail = 1
            end
            append!(ac.nodes[child].outputs, ac.nodes[ac.nodes[child].fail].outputs)
            push!(queue, child)
        end
    end
    return ac
end

struct AhoMatch
    position::Int
    pattern::String
end

function ac_search(ac::AhoAutomaton, text::String)
    ac_build!(ac)
    matches = AhoMatch[]
    node = 1
    for (i, ch) in enumerate(text)
        while node != 1 && !haskey(ac.nodes[node].children, ch)
            node = ac.nodes[node].fail
        end
        node = get(ac.nodes[node].children, ch, 1)
        for idx in ac.nodes[node].outputs
            push!(matches, AhoMatch(i, ac.patterns[idx]))
        end
    end
    return matches
end
