using Test
@testset "median_of_medians_jl_d63_unit" begin
    @test validate_nonempty_MedianOfMedians([1.0]) == 1
    vals = Int64[9, 1, 8, 2, 7, 3, 6, 4, 5]
    verify_close_MedianOfMedians(Float64(median_of_medians(vals, 1).value), 1.0, 0.0)
    verify_close_MedianOfMedians(Float64(median_of_medians(vals, 5).value), 5.0, 0.0)
    verify_close_MedianOfMedians(Float64(median_of_medians(vals, 9).value), 9.0, 0.0)
end
