struct ForwardBackwardError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::ForwardBackwardError) = print(io, "ForwardBackwardError(", e.code, "): ", e.msg)
error_code(e::ForwardBackwardError) = e.code
