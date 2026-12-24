using Test
@testset "power_eig_jl_d1224_props" begin
    @test sum(parallel_norms_Pwr24([[1.0, 2.0], [3.0]])) == 14.0
    ep = power_eigen([4.0 1.0 0.0; 1.0 4.0 1.0; 0.0 1.0 4.0])
    verify_close_Pwr24(ep.lambda, 4.0 + sqrt(2.0), 1e-9)
end
