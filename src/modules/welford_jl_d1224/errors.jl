struct Welf24Error <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::Welf24Error) = print(io, "Welf24Error(", e.code, "): ", e.msg)
error_code(e::Welf24Error) = e.code
