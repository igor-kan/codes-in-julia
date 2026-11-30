using Test
@testset "radix_sort_lsd_jl_d63_props" begin
    @test sum(parallel_norms_Radix([[1.0, 2.0], [3.0]])) == 14.0
    @test isempty(lsd_radix_sort(Int64[]).sorted)
    dups = Int64[5, 3, 5, 3, 3]
    @test lsd_radix_sort(dups).sorted == sort(dups)
    @test lsd_radix_sort(Int64[0]).sorted == Int64[0]
    @test lsd_radix_sort(Int64[-1, -1000, 7]).sorted == Int64[-1000, -1, 7]
end
