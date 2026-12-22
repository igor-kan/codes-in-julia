struct KahnTopoError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::KahnTopoError) = print(io, "KahnTopoError(", e.code, "): ", e.msg)
error_code(e::KahnTopoError) = e.code
