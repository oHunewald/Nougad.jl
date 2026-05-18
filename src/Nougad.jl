module Nougad

using LinearAlgebra
using DataFrames

# Include the sub-files
include("unmix.jl")
include("utils.jl")

# Export the functions so they are available to the user
export nougad, parse_spillover

end # module