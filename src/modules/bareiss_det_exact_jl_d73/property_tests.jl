using Test
@testset "bareiss_det_exact_jl_d73_props" begin
    @test sum(parallel_norms_BareissDet([[1.0, 2.0], [3.0]])) == 14.0
    mats = [
        ([2.0 0.0; 0.0 3.0], 6.0),
        ([1.0 2.0 3.0; 4.0 5.0 6.0; 7.0 8.0 10.0], -3.0),
        ([0.0 1.0; 1.0 0.0], -1.0),
    ]
    for (M, expected) in mats
        verify_close_BareissDet(bareiss_det(M).value, expected, 1e-8)
    end
    base = [3.0 1.0 0.0; 1.0 4.0 1.0; 0.0 1.0 5.0]
    swapped = [base[2, :] base[1, :] base[3, :]]
    verify_close_BareissDet(bareiss_det(swapped).value, -bareiss_det(base).value, 1e-9)
end
