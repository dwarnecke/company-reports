$ErrorActionPreference = 'Stop'

# Inputs
[decimal]$integratedFlywheel = '0.50'
[decimal]$scaleRetailer = '0.30'
[decimal]$channelErosion = '0.15'
[decimal]$forcedReset = '0.05'

# Small known decimal-arithmetic check
[decimal]$known = [decimal]'0.10' + [decimal]'0.20'
if ($known -ne [decimal]'0.30') {
    throw "Decimal arithmetic check failed: expected 0.30, got $known"
}

[decimal]$total = $integratedFlywheel + $scaleRetailer + $channelErosion + $forcedReset
if ($total -ne [decimal]'1.00') {
    throw "Outcome probabilities must sum to 1.00; got $total"
}

[pscustomobject]@{
    ID = 'O1'
    Outcome = 'Integrated Flywheel'
    Probability = $integratedFlywheel
}, [pscustomobject]@{
    ID = 'O2'
    Outcome = 'Scale Retailer'
    Probability = $scaleRetailer
}, [pscustomobject]@{
    ID = 'O3'
    Outcome = 'Channel Erosion'
    Probability = $channelErosion
}, [pscustomobject]@{
    ID = 'O4'
    Outcome = 'Forced Reset'
    Probability = $forcedReset
} | Format-Table -AutoSize

"Probability total: {0:N2}" -f $total
