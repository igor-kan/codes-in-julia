struct SimpsonD69Error <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::SimpsonD69Error) = print(io, "SimpsonD69Error(", e.code, "): ", e.msg)
error_code(e::SimpsonD69Error) = e.code
