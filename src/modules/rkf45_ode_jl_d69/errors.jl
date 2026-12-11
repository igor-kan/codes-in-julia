struct Rkf45Error <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::Rkf45Error) = print(io, "Rkf45Error(", e.code, "): ", e.msg)
error_code(e::Rkf45Error) = e.code
