struct SkipListError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::SkipListError) = print(io, "SkipListError(", e.code, "): ", e.msg)
error_code(e::SkipListError) = e.code
