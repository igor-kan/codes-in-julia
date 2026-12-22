struct LaguerreBasisError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::LaguerreBasisError) = print(io, "LaguerreBasisError(", e.code, "): ", e.msg)
error_code(e::LaguerreBasisError) = e.code
