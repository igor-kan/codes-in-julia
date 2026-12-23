struct BaryLagError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::BaryLagError) = print(io, "BaryLagError(", e.code, "): ", e.msg)
error_code(e::BaryLagError) = e.code
