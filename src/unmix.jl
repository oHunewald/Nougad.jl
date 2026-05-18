# Inside src/unmix.jl

"""
    nougad(Y, S; iterations=100)
    
Non-negative Gradient Unmixing for Augmented Data.
- Y: Matrix of raw intensities (Cells x Detectors)
- S: Spillover/Signature matrix (Markers x Detectors)
"""
function nougad(Y::AbstractMatrix{T}, S::AbstractMatrix{T}; iterations=100) where T<:AbstractFloat
    X = ones(T, size(Y, 1), size(S, 1))
    
    St = S'
    SSt = S * St
    
    for i in 1:iterations
        # Multiplicative update rule
        numerator = Y * St
        denominator = X * SSt
        X .*= (numerator ./ max.(denominator, eps(T)))
    end
    
    return X
end