using Test
@testset "secant_root_jl_d68_props" begin
    @test sum(parallel_norms_SecantRoot([[1.0, 2.0], [3.0]])) == 14.0
    cube = secant_root(x -> x^3 - 8.0, 1.0, 3.0, SecantConfigD68(1e-12, 100))
    verify_close_SecantRoot(cube, 2.0, 1e-8)
    e = secant_root(x -> exp(x) - 2.0, 0.0, 1.0, SecantConfigD68(1e-12, 100))
    verify_close_SecantRoot(exp(e), 2.0, 1e-7)
    @test abs(secant_root(x -> x - 4.0, 3.0, 5.0, SecantConfigD68(1e-12, 50)) - 4.0) < 1e-10
end
