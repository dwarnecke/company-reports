# Report presentation calculations from the final recorded inputs.
# Valuation date: 2026-11-14. USD millions except per-share figures.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$TotalRevenue = 478834
$Segments = @(
    [pscustomobject]@{Name='Americas'; Revenue=[decimal]198083; PriorRevenue=[decimal]178353; OperatingIncome=[decimal]86008},
    [pscustomobject]@{Name='Europe'; Revenue=[decimal]127604; PriorRevenue=[decimal]111032; OperatingIncome=[decimal]58098},
    [pscustomobject]@{Name='Greater China'; Revenue=[decimal]82378; PriorRevenue=[decimal]64377; OperatingIncome=[decimal]35326},
    [pscustomobject]@{Name='Japan'; Revenue=[decimal]30908; PriorRevenue=[decimal]28703; OperatingIncome=[decimal]14650},
    [pscustomobject]@{Name='Rest of Asia Pacific'; Revenue=[decimal]39861; PriorRevenue=[decimal]33696; OperatingIncome=[decimal]18386}
)

$Outcomes = @(
    [pscustomobject]@{Name='Agentic expansion'; Probability=[decimal]0.20; Value=[decimal]229.62},
    [pscustomobject]@{Name='Ecosystem renewal'; Probability=[decimal]0.42; Value=[decimal]165.83},
    [pscustomobject]@{Name='Supplier capture'; Probability=[decimal]0.13; Value=[decimal]122.10},
    [pscustomobject]@{Name='Platform dilution'; Probability=[decimal]0.17; Value=[decimal]84.45},
    [pscustomobject]@{Name='Franchise fracture'; Probability=[decimal]0.08; Value=[decimal]47.67}
)

if (([decimal]2 + [decimal]3) -ne 5) { throw 'Decimal arithmetic self-test failed.' }
[decimal]$ProbabilitySum = ($Outcomes | Measure-Object Probability -Sum).Sum
if ($ProbabilitySum -ne 1) { throw 'Probability sum failed.' }

[decimal]$WeightedFairValue = 0
foreach ($Outcome in $Outcomes) { $WeightedFairValue += $Outcome.Probability * $Outcome.Value }

Write-Output 'SEGMENT|SHARE_OF_REVENUE|REVENUE_GROWTH|OPERATING_MARGIN'
foreach ($Segment in $Segments) {
    [decimal]$Share = $Segment.Revenue / $TotalRevenue
    [decimal]$Growth = $Segment.Revenue / $Segment.PriorRevenue - 1
    [decimal]$Margin = $Segment.OperatingIncome / $Segment.Revenue
    Write-Output ('{0}|{1:P6}|{2:P6}|{3:P6}' -f $Segment.Name,$Share,$Growth,$Margin)
}
Write-Output ('SEGMENT_REVENUE_SUM={0:F0}' -f (($Segments | Measure-Object Revenue -Sum).Sum))
Write-Output ('PROBABILITY_SUM={0:F10}; WEIGHTED_FROM_DISPLAYED={1:F12}; REPORT_WHOLE_DOLLARS={2:F0}' -f $ProbabilitySum,$WeightedFairValue,$WeightedFairValue)
