using Test
@testset "gauss_hermite_quad_jl_d73_unit" begin
    @test validate_nonempty_GaussHermite([1.0]) == 1
    verify_close_GaussHermite(gauss_hermite3(x -> 1.0), sqrt(pi), 1e-12)
    verify_close_GaussHermite(gauss_hermite3(x -> x^2), 0.5 * sqrt(pi), 1e-12)
    verify_close_GaussHermite(gauss_hermite3(x -> x^4), 0.75 * sqrt(pi), 1e-12)
    verify_close_GaussHermite(gauss_hermite3(x -> x^3), 0.0, 1e-12)
    rule = hermite3_rule()
    @test length(rule.nodes) == 3
    verify_close_GaussHermite(rule.nodes[1] + rule.nodes[3], 0.0, 1e-14)
end
