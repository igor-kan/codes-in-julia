struct WoodburyError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::WoodburyError) = print(io, "WoodburyError(", e.code, "): ", e.msg)
error_code(e::WoodburyError) = e.code
