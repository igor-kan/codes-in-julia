struct RadixHeapError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::RadixHeapError) = print(io, "RadixHeapError(", e.code, "): ", e.msg)
error_code(e::RadixHeapError) = e.code
