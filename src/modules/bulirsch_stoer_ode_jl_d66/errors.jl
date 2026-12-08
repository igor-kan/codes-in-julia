struct BulirschStoerError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::BulirschStoerError) = print(io, "BulirschStoerError(", e.code, "): ", e.msg)
error_code(e::BulirschStoerError) = e.code
