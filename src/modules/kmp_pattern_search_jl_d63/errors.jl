struct KmpError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::KmpError) = print(io, "KmpError(", e.code, "): ", e.msg)
error_code(e::KmpError) = e.code
