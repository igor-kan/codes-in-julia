struct BisectionRootError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::BisectionRootError) = print(io, "BisectionRootError(", e.code, "): ", e.msg)
error_code(e::BisectionRootError) = e.code
