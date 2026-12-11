using Test
@testset "adaptive_simpson_jl_d69_props" begin
    @test sum(parallel_norms_SimpsonD69([[1.0, 2.0], [3.0]])) == 14.0
    c = adaptive_simpson(x -> 3.0, -1.0, 2.0, SimpsonConfigD69(1e-12, 10))
    verify_close_SimpsonD69(c, 9.0, 1e-11)
    lin = adaptive_simpson(x -> 2.0 * x + 1.0, 0.0, 4.0, SimpsonConfigD69(1e-12, 10))
    verify_close_SimpsonD69(lin, 20.0, 1e-10)
    quint = adaptive_simpson(x -> x^5 - x, 0.0, 1.0, SimpsonConfigD69(1e-12, 15))
    verify_close_SimpsonD69(quint, 1.0 / 6.0 - 0.5, 1e-10)
    @test adaptive_simpson(x -> x, 0.0, 1.0, SimpsonConfigD69(1e-8, 8)) ≈ 0.5
end
