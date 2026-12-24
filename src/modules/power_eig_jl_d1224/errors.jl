struct Pwr24Error <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::Pwr24Error) = print(io, "Pwr24Error(", e.code, "): ", e.msg)
error_code(e::Pwr24Error) = e.code
