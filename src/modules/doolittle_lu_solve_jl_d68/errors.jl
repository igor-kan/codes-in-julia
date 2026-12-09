struct DoolittleLUError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::DoolittleLUError) = print(io, "DoolittleLUError(", e.code, "): ", e.msg)
error_code(e::DoolittleLUError) = e.code
