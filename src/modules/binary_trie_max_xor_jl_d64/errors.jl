struct BitTrieError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::BitTrieError) = print(io, "BitTrieError(", e.code, "): ", e.msg)
error_code(e::BitTrieError) = e.code
