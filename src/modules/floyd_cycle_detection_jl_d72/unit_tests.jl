using Test
@testset "floyd_cycle_detection_jl_d72_unit" begin
    @test validate_nonempty_FloydCycle([1.0]) == 1
    info = floyd_cycle([2, 3, 4, 2], 1)
    @test info.has_cycle
    @test info.mu == 1
    @test info.lambda == 3
    none = floyd_cycle([2, 3, 0], 1)
    @test !none.has_cycle
    @test none.lambda == 0
    loop = floyd_cycle([1], 1)
    @test loop.has_cycle && loop.mu == 0 && loop.lambda == 1
end
