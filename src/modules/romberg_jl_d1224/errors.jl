struct Romb24Error <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::Romb24Error) = print(io, "Romb24Error(", e.code, "): ", e.msg)
error_code(e::Romb24Error) = e.code
