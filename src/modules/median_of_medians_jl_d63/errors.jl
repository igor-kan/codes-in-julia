struct MedianOfMediansError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::MedianOfMediansError) = print(io, "MedianOfMediansError(", e.code, "): ", e.msg)
error_code(e::MedianOfMediansError) = e.code
