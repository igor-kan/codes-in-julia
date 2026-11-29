struct ManacherError <: Exception
    code::Symbol
    msg::String
end

Base.showerror(io::IO, e::ManacherError) = print(io, "ManacherError(", e.code, "): ", e.msg)
error_code(e::ManacherError) = e.code
