using Test
@testset "central_difference_jl_d68_unit" begin
    @test validate_nonempty_CentralDiff([1.0]) == 1
    cfg = CentralDifferenceConfigD68(1e-4)
    verify_close_CentralDiff(central_derivative(x -> x^2, 3.0, cfg), 6.0, 1e-6)
    verify_close_CentralDiff(richardson_derivative(x -> x^2, 3.0, cfg), 6.0, 1e-9)
end
