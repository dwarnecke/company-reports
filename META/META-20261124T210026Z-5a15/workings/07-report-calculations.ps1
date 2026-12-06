$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# META report presentation calculations. USD billions except per-share values.
[decimal]$TotalRevenue2025 = 200.966
[decimal]$FoaRevenue2025 = 198.759
[decimal]$FoaRevenue2024 = 162.355
[decimal]$FoaOperatingIncome2025 = 102.469
[decimal]$RlRevenue2025 = 2.207
[decimal]$RlRevenue2024 = 2.146
[decimal]$RlOperatingIncome2025 = -19.193

$Outcomes = @(
    [pscustomobject]@{Name='AI Reinforcement';Probability=[decimal]'0.35';Value=[decimal]'698.03'},
    [pscustomobject]@{Name='Capacity Glut';Probability=[decimal]'0.30';Value=[decimal]'342.32'},
    [pscustomobject]@{Name='Regulated Utility';Probability=[decimal]'0.20';Value=[decimal]'285.12'},
    [pscustomobject]@{Name='Platform Displacement';Probability=[decimal]'0.10';Value=[decimal]'100.80'},
    [pscustomobject]@{Name='Capital Reset';Probability=[decimal]'0.04';Value=[decimal]'346.77'},
    [pscustomobject]@{Name='Funding Failure';Probability=[decimal]'0.01';Value=[decimal]'0.00'}
)

# Known check required by the analysis policy: repeated-division discounting.
[decimal]$KnownDiscountFactor = 1
$KnownDiscountFactor /= [decimal]'1.10'
$KnownDiscountFactor /= [decimal]'1.10'
[decimal]$KnownPresentValue = 100 * $KnownDiscountFactor
[decimal]$KnownExpected = [decimal]'82.64462809917355371900826446'
[decimal]$KnownDifference = $KnownPresentValue-$KnownExpected
if ($KnownDifference -lt 0) { $KnownDifference = -$KnownDifference }
if ($KnownDifference -gt [decimal]'0.00000000000000000000000001') { throw 'Known discount check failed' }

[decimal]$ProbabilityTotal = 0
[decimal]$WeightedValue = 0
foreach ($Outcome in $Outcomes) {
    $ProbabilityTotal += $Outcome.Probability
    $WeightedValue += $Outcome.Probability * $Outcome.Value
}
[decimal]$ProbabilityDifference = $ProbabilityTotal-1
if ($ProbabilityDifference -lt 0) { $ProbabilityDifference = -$ProbabilityDifference }
if ($ProbabilityDifference -gt [decimal]'0.000000001') { throw 'Probability total failed' }

[decimal]$FoaShare = $FoaRevenue2025 / $TotalRevenue2025
[decimal]$FoaGrowth = ($FoaRevenue2025 / $FoaRevenue2024) - 1
[decimal]$FoaMargin = $FoaOperatingIncome2025 / $FoaRevenue2025
[decimal]$RlShare = $RlRevenue2025 / $TotalRevenue2025
[decimal]$RlGrowth = ($RlRevenue2025 / $RlRevenue2024) - 1
[decimal]$RlMargin = $RlOperatingIncome2025 / $RlRevenue2025

[decimal]$TtmOtherReinvestment = 4.000 + 2.614 + 2.247
[decimal]$Fy25OtherReinvestment = 4.231 + 18.330 + 2.432
[decimal]$Fy24OtherReinvestment = 0.270 + 0.011
[decimal]$Fy23OtherReinvestment = 0.629 + 0.001

Write-Output ('known_PV=' + $KnownPresentValue.ToString('0.000000000000'))
Write-Output ('probability_total=' + $ProbabilityTotal.ToString('0.00') + '; weighted=' + $WeightedValue.ToString('0.0000') + '; rounded=' + [decimal]::Round($WeightedValue,0,[MidpointRounding]::AwayFromZero).ToString('0'))
Write-Output ('FoA share/growth/margin=' + $FoaShare.ToString('0.0000%') + '/' + $FoaGrowth.ToString('0.0000%') + '/' + $FoaMargin.ToString('0.0000%'))
Write-Output ('RL share/growth/margin=' + $RlShare.ToString('0.0000%') + '/' + $RlGrowth.ToString('0.0000%') + '/' + $RlMargin.ToString('0.0000%'))
Write-Output ('other_reinvestment TTM/FY25/FY24/FY23=' + $TtmOtherReinvestment.ToString('0.000') + '/' + $Fy25OtherReinvestment.ToString('0.000') + '/' + $Fy24OtherReinvestment.ToString('0.000') + '/' + $Fy23OtherReinvestment.ToString('0.000'))
