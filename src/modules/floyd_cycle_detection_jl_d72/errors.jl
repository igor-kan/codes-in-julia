struct FloydCycleError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::FloydCycleError) = print(io, "FloydCycleError(", e.code, "): ", e.msg)
error_code(e::FloydCycleError) = e.code
