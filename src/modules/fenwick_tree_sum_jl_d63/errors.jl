struct FenwickError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::FenwickError) = print(io, "FenwickError(", e.code, "): ", e.msg)
error_code(e::FenwickError) = e.code
