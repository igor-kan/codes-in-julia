function hermite3_rule()
    root = sqrt(3.0 / 2.0)
    nodes = [-root, 0.0, root]
    w0 = sqrt(pi) / 6.0
    w1 = 2.0 * sqrt(pi) / 3.0
    return HermiteRuleD73(nodes, [w0, w1, w0])
end

function gauss_hermite3(f::Function)
    rule = hermite3_rule()
    total = 0.0
    for i in eachindex(rule.nodes)
        total += rule.weights[i] * f(rule.nodes[i])
    end
    return total
end
