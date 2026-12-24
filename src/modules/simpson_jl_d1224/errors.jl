struct Simp24Error <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::Simp24Error) = print(io, "Simp24Error(", e.code, "): ", e.msg)
error_code(e::Simp24Error) = e.code
