struct JacobiEigError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::JacobiEigError) = print(io, "JacobiEigError(", e.code, "): ", e.msg)
error_code(e::JacobiEigError) = e.code
