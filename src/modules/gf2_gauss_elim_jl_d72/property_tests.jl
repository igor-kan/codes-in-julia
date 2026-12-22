using Test
@testset "gf2_gauss_elim_jl_d72_props" begin
    @test sum(parallel_norms_Gf2Gauss([[1.0, 2.0], [3.0]])) == 14.0
    matrices = [
        (Bool[1 0 0; 0 1 0; 0 0 1], 3),
        (Bool[1 1 0; 0 1 1; 1 0 1], 2),
        (Bool[1 0; 0 0], 1),
    ]
    for (M, expected_rank) in matrices
        info = gf2_rank(M)
        verify_close_Gf2Gauss(Float64(info.rank), Float64(expected_rank), 0.0)
        @test length(info.pivot_cols) == info.rank
    end
    A = Bool[1 0 1; 0 1 1; 1 1 0]
    for b1 in (false, true), b2 in (false, true), b3 in (false, true)
        b = Bool[b1, b2, b3]
        if b3 != (b1 != b2)
            @test_throws Gf2GaussError gf2_solve(A, b)
        else
            x = gf2_solve(A, b)
            for i in 1:3
                acc = false
                for j in 1:3
                    acc = acc != (A[i, j] && x[j])
                end
                @test acc == b[i]
            end
        end
    end
end
