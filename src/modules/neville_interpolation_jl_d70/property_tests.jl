using Test
@testset "neville_interpolation_jl_d70_props" begin
    @test sum(parallel_norms_Neville([[1.0, 2.0], [3.0]])) == 14.0
    nodes = [-1.0, 0.5, 2.0, 3.5]
    aff = [4.0 - 1.5 * t for t in nodes]
    for q in (-0.75, 1.0, 3.0)
        verify_close_Neville(neville_interp(nodes, aff, q), 4.0 - 1.5 * q, 1e-12)
    end
    quad = [t^2 + t + 1.0 for t in nodes]
    verify_close_Neville(neville_interp(nodes, quad, 2.25), 2.25^2 + 2.25 + 1.0, 1e-11)
end
