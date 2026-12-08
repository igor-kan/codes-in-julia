struct NewtonRaphsonError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::NewtonRaphsonError) = print(io, "NewtonRaphsonError(", e.code, "): ", e.msg)
error_code(e::NewtonRaphsonError) = e.code
