using Test
@testset "forward_backward_hmm_jl_d65_unit" begin
    @test validate_nonempty_ForwardBackward([1.0]) == 1
    model = HmmModelJ65([1.0, 0.0], [0.5 0.5; 0.5 0.5], [1.0 0.0; 0.0 1.0])
    post = forward_backward(model, [1, 2])
    verify_close_ForwardBackward(post.posterior[1, 1], 1.0, 1e-12)
    verify_close_ForwardBackward(post.posterior[2, 2], 1.0, 1e-12)
    verify_close_ForwardBackward(post.posterior[1, 2], 0.0, 1e-12)
end
