function splay_tree_new()
    return SplayTreeJ65(nothing, 0)
end

function splay_node(key::Int64)
    return SplayNodeJ65(key, Union{Nothing, SplayNodeJ65}[nothing, nothing])
end

function splay_rotate_left(x::SplayNodeJ65)
    y = x.kids[2]::SplayNodeJ65
    x.kids[2] = y.kids[1]
    y.kids[1] = x
    return y
end

function splay_rotate_right(y::SplayNodeJ65)
    x = y.kids[1]::SplayNodeJ65
    y.kids[1] = x.kids[2]
    x.kids[2] = y
    return x
end

function splay_insert_node(node::Union{Nothing, SplayNodeJ65}, key::Int64)
    node === nothing && return splay_node(key)
    current = node::SplayNodeJ65
    if key < current.key
        current.kids[1] = splay_insert_node(current.kids[1], key)
        return splay_rotate_right(current)
    elseif key > current.key
        current.kids[2] = splay_insert_node(current.kids[2], key)
        return splay_rotate_left(current)
    else
        return current
    end
end

function splay_contains(tree::SplayTreeJ65, key::Int64)
    node = tree.root
    while node !== nothing
        current = node::SplayNodeJ65
        if key < current.key
            node = current.kids[1]
        elseif key > current.key
            node = current.kids[2]
        else
            return true
        end
    end
    return false
end

function splay_insert!(tree::SplayTreeJ65, key::Int64)
    splay_contains(tree, key) && return false
    tree.root = splay_insert_node(tree.root, key)
    tree.count += 1
    return true
end

function splay_collect!(out::Vector{Int64}, node::Union{Nothing, SplayNodeJ65})
    node === nothing && return out
    current = node::SplayNodeJ65
    splay_collect!(out, current.kids[1])
    push!(out, current.key)
    splay_collect!(out, current.kids[2])
    return out
end

function splay_inorder(tree::SplayTreeJ65)
    return splay_collect!(Int64[], tree.root)
end
