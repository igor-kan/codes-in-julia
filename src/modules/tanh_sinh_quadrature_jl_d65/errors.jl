struct TanhSinhError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::TanhSinhError) = print(io, "TanhSinhError(", e.code, "): ", e.msg)
error_code(e::TanhSinhError) = e.code
