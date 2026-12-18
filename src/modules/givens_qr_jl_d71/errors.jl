struct GivensQrError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::GivensQrError) = print(io, "GivensQrError(", e.code, "): ", e.msg)
error_code(e::GivensQrError) = e.code
