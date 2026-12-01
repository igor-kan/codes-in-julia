struct KruskalError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::KruskalError) = print(io, "KruskalError(", e.code, "): ", e.msg)
error_code(e::KruskalError) = e.code
