using Test
@testset "median_of_medians_jl_d63_props" begin
    @test sum(parallel_norms_MedianOfMedians([[1.0, 2.0], [3.0]])) == 14.0
    dup = Int64[4, 4, 4, 4]
    @test median_of_medians(dup, 2).value == 4
    @test median_of_medians(Int64[42], 1).value == 42
    matrix = Int64[mod(k * 37, 101) for k in 1:50]
    sorted = sort(matrix)
    for k in 1:50
        @test median_of_medians(matrix, k).value == sorted[k]
    end
end
