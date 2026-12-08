struct ProcrustesError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::ProcrustesError) = print(io, "ProcrustesError(", e.code, "): ", e.msg)
error_code(e::ProcrustesError) = e.code
