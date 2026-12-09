struct DivDiffError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::DivDiffError) = print(io, "DivDiffError(", e.code, "): ", e.msg)
error_code(e::DivDiffError) = e.code
