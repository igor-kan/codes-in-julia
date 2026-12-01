struct NQueensError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::NQueensError) = print(io, "NQueensError(", e.code, "): ", e.msg)
error_code(e::NQueensError) = e.code
