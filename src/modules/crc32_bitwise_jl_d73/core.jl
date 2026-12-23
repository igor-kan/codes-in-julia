const CRC32_POLY_D73 = 0xEDB88320

function crc32_bitwise(data::Vector{UInt8})
    crc = 0xFFFFFFFF
    for byte in data
        crc ⊻= UInt32(byte)
        for _ in 1:8
            if (crc & 0x1) == 0x1
                crc = (crc >> 1) ⊻ CRC32_POLY_D73
            else
                crc >>= 1
            end
        end
    end
    return CrcResultD73(crc ⊻ 0xFFFFFFFF, length(data))
end

function crc32_string(s::String)
    return crc32_bitwise(Vector{UInt8}(codeunits(s)))
end
