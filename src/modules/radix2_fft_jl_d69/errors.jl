struct FftD69Error <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::FftD69Error) = print(io, "FftD69Error(", e.code, "): ", e.msg)
error_code(e::FftD69Error) = e.code
