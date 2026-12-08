struct CrankNicolsonError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::CrankNicolsonError) = print(io, "CrankNicolsonError(", e.code, "): ", e.msg)
error_code(e::CrankNicolsonError) = e.code
