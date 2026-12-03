struct HierholzerError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::HierholzerError) = print(io, "HierholzerError(", e.code, "): ", e.msg)
error_code(e::HierholzerError) = e.code
