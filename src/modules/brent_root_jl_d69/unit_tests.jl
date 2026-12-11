using Test
@testset "brent_root_jl_d69_unit" begin
    @test validate_nonempty_BrentRoot([1.0]) == 1
    r = brent_root(x -> x^2 - 2.0, 1.0, 2.0, BrentConfigD69(1e-12, 200))
    verify_close_BrentRoot(r, sqrt(2.0), 1e-9)
    c = brent_root(x -> cos(x) - x, 0.0, 1.0, BrentConfigD69(1e-12, 200))
    verify_close_BrentRoot(c, 0.7390851332151607, 1e-9)
end
