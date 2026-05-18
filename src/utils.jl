# Inside src/utils.jl

"""
    parse_spillover(header::Dict{String, String})
    
Parses the $SPILLOVER or SPILL string from an FCS header into a Julia matrix.
"""
function parse_spillover(header::Dict{String, String})
    key = haskey(header, "\$SPILLOVER") ? "\$SPILLOVER" : 
          haskey(header, "SPILL") ? "SPILL" : nothing
          
    if isnothing(key)
        error("No spillover matrix found in FCS header.")
    end
    
    parts = split(header[key], ",")
    n = parse(Int, parts[1])
    names = parts[2:n+1]
    values = parse.(Float64, parts[n+2:end])
    
    S = reshape(values, (n, n))' |> Matrix
    return S, names
end