struct ConjGradError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::ConjGradError) = print(io, "ConjGradError(", e.code, "): ", e.msg)
error_code(e::ConjGradError) = e.code
