struct CentralDiffError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::CentralDiffError) = print(io, "CentralDiffError(", e.code, "): ", e.msg)
error_code(e::CentralDiffError) = e.code
