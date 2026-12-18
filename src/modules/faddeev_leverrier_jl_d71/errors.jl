struct FaddeevError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::FaddeevError) = print(io, "FaddeevError(", e.code, "): ", e.msg)
error_code(e::FaddeevError) = e.code
