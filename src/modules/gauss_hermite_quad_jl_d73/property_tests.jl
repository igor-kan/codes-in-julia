using Test
@testset "gauss_hermite_quad_jl_d73_props" begin
    @test sum(parallel_norms_GaussHermite([[1.0, 2.0], [3.0]])) == 14.0
    exact_exp = Dict{Int, Float64}()
    fact = 1.0
    for k in 0:5
        k > 0 && (fact *= k)
        exact_exp[k] = k % 2 == 0 ? fact * sqrt(pi) / (2.0^k) * 1.0 : 0.0
    end
    for deg in 0:5
        val = gauss_hermite3(x -> x^deg)
        if deg % 2 == 0
            m = deg
            expected = 1.0
            while m > 0
                expected *= m
                m -= 2
            end
            expected *= sqrt(pi) / (2.0^(deg / 2))
            verify_close_GaussHermite(val, expected, 1e-11)
        else
            verify_close_GaussHermite(val, 0.0, 1e-11)
        end
    end
    verify_close_GaussHermite(gauss_hermite3(x -> 2.0), 2.0 * sqrt(pi), 1e-12)
end
