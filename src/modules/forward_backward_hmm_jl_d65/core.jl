function forward_backward(model::HmmModelJ65, obs::Vector{Int})
    states = length(model.start)
    steps = length(obs)
    alpha = zeros(Float64, states, steps)
    beta = zeros(Float64, states, steps)
    for s in 1:states
        alpha[s, 1] = model.start[s] * model.emit[s, obs[1]]
    end
    for t in 2:steps
        for s in 1:states
            acc = 0.0
            for prev in 1:states
                acc += alpha[prev, t - 1] * model.trans[prev, s]
            end
            alpha[s, t] = acc * model.emit[s, obs[t]]
        end
    end
    for s in 1:states
        beta[s, steps] = 1.0
    end
    for t in (steps - 1):-1:1
        for s in 1:states
            acc = 0.0
            for nxt in 1:states
                acc += model.trans[s, nxt] * model.emit[nxt, obs[t + 1]] * beta[nxt, t + 1]
            end
            beta[s, t] = acc
        end
    end
    posterior = zeros(Float64, states, steps)
    for t in 1:steps
        mass = 0.0
        for s in 1:states
            mass += alpha[s, t] * beta[s, t]
        end
        for s in 1:states
            posterior[s, t] = mass > 0.0 ? alpha[s, t] * beta[s, t] / mass : 0.0
        end
    end
    return HmmPosteriorJ65(alpha, beta, posterior)
end
