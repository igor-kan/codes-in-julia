struct UnionFindError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::UnionFindError) = print(io, "UnionFindError(", e.code, "): ", e.msg)
error_code(e::UnionFindError) = e.code
