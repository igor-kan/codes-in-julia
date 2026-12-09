using Test
@testset "central_difference_jl_d68_props" begin
    @test sum(parallel_norms_CentralDiff([[1.0, 2.0], [3.0]])) == 14.0
    cfg = CentralDifferenceConfigD68(1e-3)
    for x in [-1.0, 0.5, 2.0]
        verify_close_CentralDiff(richardson_derivative(y -> sin(y), x, cfg), cos(x), 1e-7)
    end
    @test abs(central_derivative(x -> 5.0 * x + 2.0, 1.0, cfg) - 5.0) < 1e-6
end
