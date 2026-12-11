struct SplineD69Error <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::SplineD69Error) = print(io, "SplineD69Error(", e.code, "): ", e.msg)
error_code(e::SplineD69Error) = e.code
