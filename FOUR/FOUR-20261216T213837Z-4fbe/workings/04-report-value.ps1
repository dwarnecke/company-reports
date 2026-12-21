[CmdletBinding()]
param()
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Set before retrieval of the market quote. Points reflect the ordinary risk
# of the residual common claim in an operating business.
$unsecuredCouponPercent = [decimal]6.75
$residualCashPremiumPoints = [decimal]3.2
$marketRatePercent = [math]::Round(
    ($unsecuredCouponPercent + $residualCashPremiumPoints) * 2,
    0,
    [MidpointRounding]::AwayFromZero
) / 2

$known = [decimal]121
foreach ($iteration in 1..2) { $known /= [decimal]1.10 }
if ($known -ne 100) { throw 'Known decimal arithmetic failed.' }

$values = @( 
    @{ Name='Embedded Core'; Probability=[decimal]0.50; Value=[decimal]66.25 }
    @{ Name='Global Cross-Sell'; Probability=[decimal]0.25; Value=[decimal]79.60 }
    @{ Name='Open Routing'; Probability=[decimal]0.15; Value=[decimal]10.17 }
    @{ Name='Refund Bypass'; Probability=[decimal]0.07; Value=[decimal]59.37 }
    @{ Name='Creditor Restructuring'; Probability=[decimal]0.03; Value=[decimal]0.00 }
)
$weighted = [decimal]0
$mass = [decimal]0
foreach ($entry in $values) {
    $weighted += $entry.Probability * $entry.Value
    $mass += $entry.Probability
}
if ($mass -ne 1 -or $weighted -ne [decimal]58.7064) { throw 'Final outcome arithmetic failed.' }
Write-Output "Market rate: $marketRatePercent percent. Weighted fair value: $weighted USD."
