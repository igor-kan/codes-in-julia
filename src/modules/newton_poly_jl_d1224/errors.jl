struct NewtP24Error <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::NewtP24Error) = print(io, "NewtP24Error(", e.code, "): ", e.msg)
error_code(e::NewtP24Error) = e.code
