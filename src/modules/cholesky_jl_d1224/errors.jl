struct Chol24Error <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::Chol24Error) = print(io, "Chol24Error(", e.code, "): ", e.msg)
error_code(e::Chol24Error) = e.code
