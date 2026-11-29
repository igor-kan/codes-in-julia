struct CatmullError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::CatmullError) = print(io, "CatmullError(", e.code, "): ", e.msg)
error_code(e::CatmullError) = e.code
