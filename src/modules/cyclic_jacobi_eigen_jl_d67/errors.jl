struct JacobiEigenError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::JacobiEigenError) = print(io, "JacobiEigenError(", e.code, "): ", e.msg)
error_code(e::JacobiEigenError) = e.code
