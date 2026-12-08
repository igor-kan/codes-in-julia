struct PronyError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::PronyError) = print(io, "PronyError(", e.code, "): ", e.msg)
error_code(e::PronyError) = e.code
