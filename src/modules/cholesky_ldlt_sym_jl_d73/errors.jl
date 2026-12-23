struct LdltSymError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::LdltSymError) = print(io, "LdltSymError(", e.code, "): ", e.msg)
error_code(e::LdltSymError) = e.code
