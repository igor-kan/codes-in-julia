struct Crc32BitError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::Crc32BitError) = print(io, "Crc32BitError(", e.code, "): ", e.msg)
error_code(e::Crc32BitError) = e.code
