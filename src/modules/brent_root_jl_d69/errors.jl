struct BrentRootError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::BrentRootError) = print(io, "BrentRootError(", e.code, "): ", e.msg)
error_code(e::BrentRootError) = e.code
