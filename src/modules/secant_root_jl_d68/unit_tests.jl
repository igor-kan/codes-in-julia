using Test
@testset "secant_root_jl_d68_unit" begin
    @test validate_nonempty_SecantRoot([1.0]) == 1
    r = secant_root(x -> x^2 - 2.0, 1.0, 2.0, SecantConfigD68(1e-12, 100))
    verify_close_SecantRoot(r, sqrt(2.0), 1e-9)
    c = secant_root(x -> cos(x) - x, 0.0, 1.0, SecantConfigD68(1e-12, 100))
    verify_close_SecantRoot(c, 0.7390851332151607, 1e-8)
end
