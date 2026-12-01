struct LazySegError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::LazySegError) = print(io, "LazySegError(", e.code, "): ", e.msg)
error_code(e::LazySegError) = e.code
