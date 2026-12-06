# Alibaba report-stage rounding and presentation checks.
# Monetary inputs are RMB millions except USD-per-ADS values and the USD quote.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Final outcomes from Review.
$Outcomes = @(
    [pscustomobject]@{Name='Integrated AI'; Probability=[decimal]'0.20'; Value=[decimal]'241.53'},
    [pscustomobject]@{Name='Durable Engines'; Probability=[decimal]'0.40'; Value=[decimal]'133.26'},
    [pscustomobject]@{Name='Commerce Displacement'; Probability=[decimal]'0.15'; Value=[decimal]'40.62'},
    [pscustomobject]@{Name='AI Capital Trap'; Probability=[decimal]'0.20'; Value=[decimal]'40.17'},
    [pscustomobject]@{Name='Claim Fracture'; Probability=[decimal]'0.05'; Value=[decimal]'0.00'}
)

# Latest annual reportable-segment inputs.
[decimal]$ConsolidatedFy26Revenue = '1023670'
$Segments = @(
    [pscustomobject]@{Name='China E-commerce'; Fy26Revenue=[decimal]'554217'; Fy25Revenue=[decimal]'508380'; AdjustedEbita=[decimal]'107509'},
    [pscustomobject]@{Name='International Digital Commerce'; Fy26Revenue=[decimal]'144170'; Fy25Revenue=[decimal]'132300'; AdjustedEbita=[decimal]'-2051'},
    [pscustomobject]@{Name='Cloud Intelligence'; Fy26Revenue=[decimal]'158132'; Fy25Revenue=[decimal]'118028'; AdjustedEbita=[decimal]'14265'},
    [pscustomobject]@{Name='All Others'; Fy26Revenue=[decimal]'254367'; Fy25Revenue=[decimal]'338347'; AdjustedEbita=[decimal]'-35737'}
)

# Capital structure and completed-session quote.
[decimal]$Debt = '267209'
[decimal]$CommonEquity = '1174971'
[decimal]$CompletedClose = '84.86'

function Round-Away([decimal]$Value, [int]$Digits) {
    [decimal]::Round($Value, $Digits, [MidpointRounding]::AwayFromZero)
}

# Small known repeated-multiplication check.
[decimal]$known = '1'
1..2 | ForEach-Object { $known = $known * [decimal]'0.9' }
if ($known -ne [decimal]'0.81') { throw 'Repeated-multiplication check failed.' }

[decimal]$probabilitySum = '0'
[decimal]$weightedValue = '0'
foreach ($outcome in $Outcomes) {
    $probabilitySum += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}
if ($probabilitySum -ne [decimal]'1.00') { throw "Probabilities sum to $probabilitySum." }

[decimal]$debtShare = $Debt / ($Debt + $CommonEquity)
[decimal]$quoteGap = $weightedValue - $CompletedClose
[decimal]$valuePremium = $quoteGap / $CompletedClose

Write-Output "KNOWN|0.9^2=$known"
Write-Output ("VALUATION|Probability sum={0}|Weighted printed value={1:N6}|Report fair value={2:N0}|Completed close={3:N0}|Gap={4:N0}|Value above close={5:P0}" -f $probabilitySum,$weightedValue,(Round-Away $weightedValue 0),(Round-Away $CompletedClose 0),(Round-Away $quoteGap 0),$valuePremium)
Write-Output ("CAPITAL|Debt share={0:P1}" -f $debtShare)
Write-Output 'SEGMENT|Name|Revenue share|Growth|Adjusted EBITA margin'
foreach ($segment in $Segments) {
    [decimal]$share = $segment.Fy26Revenue / $ConsolidatedFy26Revenue
    [decimal]$growth = ($segment.Fy26Revenue / $segment.Fy25Revenue) - [decimal]'1'
    [decimal]$margin = $segment.AdjustedEbita / $segment.Fy26Revenue
    Write-Output ("SEGMENT|{0}|{1:P1}|{2:P1}|{3:P1}" -f $segment.Name,$share,$growth,$margin)
}
