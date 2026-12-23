struct FftRadix2Error <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::FftRadix2Error) = print(io, "FftRadix2Error(", e.code, "): ", e.msg)
error_code(e::FftRadix2Error) = e.code
