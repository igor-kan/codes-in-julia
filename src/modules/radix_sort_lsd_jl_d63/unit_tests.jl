using Test
@testset "radix_sort_lsd_jl_d63_unit" begin
    @test validate_nonempty_Radix([1.0]) == 1
    data = Int64[170, 45, 75, -90, 802, 24, 2, 66]
    run = lsd_radix_sort(data)
    verify_close_Radix(Float64(run.sorted[1]), -90.0, 0.0)
    @test run.sorted == sort(data)
    @test run.passes >= 1
end
