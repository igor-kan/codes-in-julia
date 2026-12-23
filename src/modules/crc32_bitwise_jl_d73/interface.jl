abstract type AbstractAlgorithm_Crc32Bit end

struct Engine_Crc32Bit <: AbstractAlgorithm_Crc32Bit
    checked::Bool
end

Engine_Crc32Bit() = Engine_Crc32Bit(true)
algorithm_slug(::Engine_Crc32Bit) = :crc32_bitwise_jl_d73
