using Test
@testset "bisect_secant_jl_d1223_unit" begin
    @test validate_nonempty_HybRoot([1.0]) == 1
    r = hybrid_root(x -> x^2 - 2.0, 1.0, 2.0)
    verify_close_HybRoot(r.root, sqrt(2.0), 1e-10)
end
