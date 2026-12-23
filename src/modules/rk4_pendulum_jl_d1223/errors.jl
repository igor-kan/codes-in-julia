struct RkPendError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::RkPendError) = print(io, "RkPendError(", e.code, "): ", e.msg)
error_code(e::RkPendError) = e.code
