struct HullError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::HullError) = print(io, "HullError(", e.code, "): ", e.msg)
error_code(e::HullError) = e.code
