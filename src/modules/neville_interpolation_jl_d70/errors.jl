struct NevilleError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::NevilleError) = print(io, "NevilleError(", e.code, "): ", e.msg)
error_code(e::NevilleError) = e.code
