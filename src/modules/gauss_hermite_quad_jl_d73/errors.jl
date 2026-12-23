struct GaussHermiteError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::GaussHermiteError) = print(io, "GaussHermiteError(", e.code, "): ", e.msg)
error_code(e::GaussHermiteError) = e.code
