struct DormandPrinceError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::DormandPrinceError) = print(io, "DormandPrinceError(", e.code, "): ", e.msg)
error_code(e::DormandPrinceError) = e.code
