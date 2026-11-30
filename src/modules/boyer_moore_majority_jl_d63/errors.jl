struct MajorityError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::MajorityError) = print(io, "MajorityError(", e.code, "): ", e.msg)
error_code(e::MajorityError) = e.code
