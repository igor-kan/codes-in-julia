struct SecantRootError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::SecantRootError) = print(io, "SecantRootError(", e.code, "): ", e.msg)
error_code(e::SecantRootError) = e.code
