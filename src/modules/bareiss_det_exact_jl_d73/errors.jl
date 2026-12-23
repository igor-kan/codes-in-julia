struct BareissDetError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::BareissDetError) = print(io, "BareissDetError(", e.code, "): ", e.msg)
error_code(e::BareissDetError) = e.code
