struct HaltonQmcError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::HaltonQmcError) = print(io, "HaltonQmcError(", e.code, "): ", e.msg)
error_code(e::HaltonQmcError) = e.code
