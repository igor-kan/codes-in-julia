using Test
@testset "power_eig_jl_d1224_unit" begin
    @test validate_nonempty_Pwr24([1.0]) == 1
    ep = power_eigen([2.0 1.0; 1.0 2.0])
    verify_close_Pwr24(ep.lambda, 3.0, 1e-10)
end
