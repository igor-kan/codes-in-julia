struct AhoCorasickError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::AhoCorasickError) = print(io, "AhoCorasickError(", e.code, "): ", e.msg)
error_code(e::AhoCorasickError) = e.code
