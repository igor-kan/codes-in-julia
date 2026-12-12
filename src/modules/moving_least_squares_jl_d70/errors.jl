struct MlsFitError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::MlsFitError) = print(io, "MlsFitError(", e.code, "): ", e.msg)
error_code(e::MlsFitError) = e.code
