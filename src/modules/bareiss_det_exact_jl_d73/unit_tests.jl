using Test
@testset "bareiss_det_exact_jl_d73_unit" begin
    @test validate_nonempty_BareissDet([1.0]) == 1
    res = bareiss_det([4.0 7.0; 2.0 6.0])
    verify_close_BareissDet(res.value, 10.0, 1e-9)
    @test res.pivots == 2
    res3 = bareiss_det([6.0 1.0 1.0; 4.0 -2.0 5.0; 2.0 8.0 7.0])
    verify_close_BareissDet(res3.value, -306.0, 1e-9)
    zero = bareiss_det([1.0 2.0; 2.0 4.0])
    verify_close_BareissDet(zero.value, 0.0, 1e-12)
    @test_throws BareissDetError bareiss_det([1.0 2.0; 3.0 4.0; 5.0 6.0])
end
