struct DoolittleLuError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::DoolittleLuError) = print(io, "DoolittleLuError(", e.code, "): ", e.msg)
error_code(e::DoolittleLuError) = e.code
