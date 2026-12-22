struct BooleRuleError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::BooleRuleError) = print(io, "BooleRuleError(", e.code, "): ", e.msg)
error_code(e::BooleRuleError) = e.code
