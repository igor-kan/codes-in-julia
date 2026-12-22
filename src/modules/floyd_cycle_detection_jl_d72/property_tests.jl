using Test
@testset "floyd_cycle_detection_jl_d72_props" begin
    @test sum(parallel_norms_FloydCycle([[1.0, 2.0], [3.0]])) == 14.0
    cases = [
        ([2, 3, 4, 5, 3], 1, 2, 3),
        ([2, 3, 4, 2], 3, 0, 3),
        ([2, 1], 1, 0, 2),
        ([2, 3, 4, 0], 1, 0, 0),
    ]
    for (f, start, mu, lam) in cases
        info = floyd_cycle(f, start)
        @test info.mu == mu
        @test info.lambda == lam
        @test info.has_cycle == (lam > 0)
        if info.has_cycle
            node = start
            for _ in 1:info.mu
                node = successor_node(f, node)
            end
            entry = node
            steps = 0
            while true
                node = successor_node(f, node)
                steps += 1
                node == entry && break
                @test steps <= info.lambda
            end
            verify_close_FloydCycle(Float64(steps), Float64(info.lambda), 0.0)
        end
    end
end
