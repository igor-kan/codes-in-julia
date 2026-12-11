using Test
@testset "adaptive_simpson_jl_d69_unit" begin
    @test validate_nonempty_SimpsonD69([1.0]) == 1
    q = adaptive_simpson(x -> x^2, 0.0, 3.0, SimpsonConfigD69(1e-10, 20))
    verify_close_SimpsonD69(q, 9.0, 1e-9)
    s = adaptive_simpson(x -> sin(x), 0.0, pi, SimpsonConfigD69(1e-10, 25))
    verify_close_SimpsonD69(s, 2.0, 1e-8)
end
