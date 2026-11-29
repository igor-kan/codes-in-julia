struct AStarError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::AStarError) = print(io, "AStarError(", e.code, "): ", e.msg)
error_code(e::AStarError) = e.code
