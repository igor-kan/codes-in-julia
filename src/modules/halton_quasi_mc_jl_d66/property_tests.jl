using Test
@testset "halton_quasi_mc_jl_d66_props" begin
    @test sum(parallel_norms_HaltonQmc([[1.0, 2.0], [3.0]])) == 14.0
    for i in 1:16
        for v in halton_point(i, prime_bases(3))
            @test 0.0 <= v < 1.0
        end
    end
    @test halton_coordinate(0, 7) == 0.0
    @test length(prime_bases(4)) == 4
    @test abs(halton_integrate(x -> x[1] * x[2] * x[3], HaltonConfigJ66(3, 3000)) - 0.125) < 0.02
end
