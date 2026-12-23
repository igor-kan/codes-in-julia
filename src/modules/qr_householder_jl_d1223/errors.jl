struct HouseQRError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::HouseQRError) = print(io, "HouseQRError(", e.code, "): ", e.msg)
error_code(e::HouseQRError) = e.code
