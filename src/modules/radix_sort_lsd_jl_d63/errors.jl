struct RadixError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::RadixError) = print(io, "RadixError(", e.code, "): ", e.msg)
error_code(e::RadixError) = e.code
