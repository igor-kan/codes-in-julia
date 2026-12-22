struct GaussJordanInvError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::GaussJordanInvError) = print(io, "GaussJordanInvError(", e.code, "): ", e.msg)
error_code(e::GaussJordanInvError) = e.code
