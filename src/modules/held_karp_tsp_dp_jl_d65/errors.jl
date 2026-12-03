struct HeldKarpError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::HeldKarpError) = print(io, "HeldKarpError(", e.code, "): ", e.msg)
error_code(e::HeldKarpError) = e.code
