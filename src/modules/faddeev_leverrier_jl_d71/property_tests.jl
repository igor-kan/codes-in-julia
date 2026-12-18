using Test
@testset "faddeev_leverrier_jl_d71_props" begin
    @test sum(parallel_norms_Faddeev([[1.0, 2.0], [3.0]])) == 14.0
    A = [2.0 1.0 4.0; 0.0 3.0 5.0; 0.0 0.0 4.0]
    c = charpoly_coeffs(A)
    expected = [1.0, -9.0, 26.0, -24.0]
    for i in 1:4
        verify_close_Faddeev(c[i], expected[i], 1e-9)
    end
    for lambda in (2.0, 3.0, 4.0)
        verify_close_Faddeev(charpoly_eval(c, lambda), 0.0, 1e-9)
    end
end
