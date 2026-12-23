struct NwAlignError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::NwAlignError) = print(io, "NwAlignError(", e.code, "): ", e.msg)
error_code(e::NwAlignError) = e.code
