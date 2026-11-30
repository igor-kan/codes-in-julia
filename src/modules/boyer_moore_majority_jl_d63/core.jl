function majority_vote(values::Vector{Int64})
    candidate = nothing
    balance = 0
    for v in values
        if balance == 0
            candidate = v
            balance = 1
        elseif candidate == v
            balance += 1
        else
            balance -= 1
        end
    end
    if candidate === nothing
        return MajorityResult(nothing, 0, false)
    end
    occurrences = 0
    for v in values
        if v == candidate
            occurrences += 1
        end
    end
    verified = occurrences * 2 > length(values)
    return MajorityResult(candidate, occurrences, verified)
end
