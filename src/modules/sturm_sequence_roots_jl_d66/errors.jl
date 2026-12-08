struct SturmError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::SturmError) = print(io, "SturmError(", e.code, "): ", e.msg)
error_code(e::SturmError) = e.code
