using Test
@testset "forward_backward_hmm_jl_d65_props" begin
    @test sum(parallel_norms_ForwardBackward([[1.0, 2.0], [3.0]])) == 14.0
    m2 = HmmModelJ65([0.4, 0.3, 0.3], [0.5 0.3 0.2; 0.2 0.5 0.3; 0.3 0.2 0.5], fill(0.5, 3, 2))
    p2 = forward_backward(m2, [1, 2, 1, 2])
    for t in 1:4
        verify_close_ForwardBackward(sum(p2.posterior[:, t]), 1.0, 1e-10)
    end
    @test size(p2.alpha) == (3, 4)
    @test size(p2.beta) == (3, 4)
end
