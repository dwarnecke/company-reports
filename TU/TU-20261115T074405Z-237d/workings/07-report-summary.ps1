$ErrorActionPreference = 'Stop'

# TELUS final-report presentation checks. Monetary inputs are C$ millions.
if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal check failed.' }

$segments = @(
    [pscustomobject]@{Name='TTech'; Revenue2025=[decimal]15614; Revenue2024=[decimal]15809; OperatingIncome=[decimal]3243},
    [pscustomobject]@{Name='TELUS Health'; Revenue2025=[decimal]2060; Revenue2024=[decimal]1790; OperatingIncome=[decimal]-138},
    [pscustomobject]@{Name='TELUS Digital'; Revenue2025=[decimal]3882; Revenue2024=[decimal]3724; OperatingIncome=[decimal]-663}
)
[decimal]$segmentRevenue = [decimal]20506
foreach ($segment in $segments) {
    [decimal]$share = $segment.Revenue2025 / $segmentRevenue
    [decimal]$growth = $segment.Revenue2025 / $segment.Revenue2024 - [decimal]1
    [decimal]$margin = $segment.OperatingIncome / $segment.Revenue2025
    '{0}|Share {1:P2}|Growth {2:P2}|Margin {3:P2}' -f $segment.Name,$share,$growth,$margin
}

$outcomes = @(
    [pscustomobject]@{Name='Asset-led refocus'; Probability=[decimal]0.36; Value=[decimal]'22.240746043'},
    [pscustomobject]@{Name='Cost-led repair'; Probability=[decimal]0.32; Value=[decimal]'22.810149837'},
    [pscustomobject]@{Name='AI infrastructure scale'; Probability=[decimal]0.11; Value=[decimal]'24.467696883'},
    [pscustomobject]@{Name='Competitive erosion'; Probability=[decimal]0.18; Value=[decimal]'12.908448391'},
    [pscustomobject]@{Name='Funding restructuring'; Probability=[decimal]0.03; Value=[decimal]0}
)
[decimal]$probabilityTotal = 0
[decimal]$weightedValue = 0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}
'Probability total|{0}' -f $probabilityTotal
'Weighted fair value|{0:N9}' -f $weightedValue

[decimal]$reportedDebt = 31360
[decimal]$securitization = 920
[decimal]$reportedIC = 42959
[decimal]$correctedDebt = $reportedDebt-$securitization
[decimal]$correctedIC = $reportedIC-$securitization
'Corrected debt|{0:N0}' -f $correctedDebt
'Corrected invested capital|{0:N0}' -f $correctedIC
'Financing share|{0:P6}' -f ($correctedDebt/$correctedIC)
