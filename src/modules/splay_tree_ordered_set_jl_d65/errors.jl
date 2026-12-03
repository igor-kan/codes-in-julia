struct SplaySeqError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::SplaySeqError) = print(io, "SplaySeqError(", e.code, "): ", e.msg)
error_code(e::SplaySeqError) = e.code
