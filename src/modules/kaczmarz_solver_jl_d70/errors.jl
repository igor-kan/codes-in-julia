struct KaczmarzError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::KaczmarzError) = print(io, "KaczmarzError(", e.code, "): ", e.msg)
error_code(e::KaczmarzError) = e.code
