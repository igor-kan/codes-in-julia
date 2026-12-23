struct HybRootError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::HybRootError) = print(io, "HybRootError(", e.code, "): ", e.msg)
error_code(e::HybRootError) = e.code
