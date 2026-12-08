struct AdaptiveSimpsonError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::AdaptiveSimpsonError) = print(io, "AdaptiveSimpsonError(", e.code, "): ", e.msg)
error_code(e::AdaptiveSimpsonError) = e.code
