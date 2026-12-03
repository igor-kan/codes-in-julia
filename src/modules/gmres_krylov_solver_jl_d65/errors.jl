struct GmresError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::GmresError) = print(io, "GmresError(", e.code, "): ", e.msg)
error_code(e::GmresError) = e.code
