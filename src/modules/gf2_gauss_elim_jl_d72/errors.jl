struct Gf2GaussError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::Gf2GaussError) = print(io, "Gf2GaussError(", e.code, "): ", e.msg)
error_code(e::Gf2GaussError) = e.code
