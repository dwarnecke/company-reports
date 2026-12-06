Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# NVIDIA Stage 07 report presentation calculations. Inputs come only from the
# reviewed analysis. Monetary amounts are USD millions unless stated otherwise.

[decimal]$Known = [decimal]7 / [decimal]2
if ($Known -ne [decimal]3.5) { throw 'Decimal arithmetic sanity test failed.' }

$Outcomes = @(
    [pscustomobject]@{Name='Platform Expansion'; Probability=[decimal]0.28; Value=[decimal]351.92},
    [pscustomobject]@{Name='Merchant Leadership'; Probability=[decimal]0.35; Value=[decimal]155.04},
    [pscustomobject]@{Name='Custom Migration'; Probability=[decimal]0.22; Value=[decimal]55.82},
    [pscustomobject]@{Name='Capital Unwind'; Probability=[decimal]0.10; Value=[decimal]10.58},
    [pscustomobject]@{Name='Succession Breakdown'; Probability=[decimal]0.05; Value=[decimal]37.54}
)

[decimal]$ProbabilitySum = 0
[decimal]$WeightedDisplayed = 0
foreach ($Outcome in $Outcomes) {
    $ProbabilitySum += $Outcome.Probability
    $WeightedDisplayed += $Outcome.Probability * $Outcome.Value
}
[decimal]$WeightedExact = [decimal]168.01863755464931107507117106
[decimal]$Quote = [decimal]166.19
[decimal]$QuoteGap = $Quote - $WeightedExact
[decimal]$Low = ($Outcomes | Measure-Object -Property Value -Minimum).Minimum
[decimal]$High = ($Outcomes | Measure-Object -Property Value -Maximum).Maximum

Write-Output ("VALUATION|probability={0}|weightedDisplayed={1}|weightedExact={2}|quote={3}|quoteMinusValue={4}|range={5}:{6}" -f
    $ProbabilitySum,$WeightedDisplayed,$WeightedExact,$Quote,$QuoteGap,$Low,$High)

[decimal]$TotalRevenue = 215938
$Segments = @(
    [pscustomobject]@{Name='Compute & Networking'; Revenue=[decimal]193479; PriorRevenue=[decimal]116193; OperatingIncome=[decimal]130141},
    [pscustomobject]@{Name='Graphics'; Revenue=[decimal]22459; PriorRevenue=[decimal]14304; OperatingIncome=[decimal]9156}
)
foreach ($Segment in $Segments) {
    [decimal]$Share = $Segment.Revenue / $TotalRevenue
    [decimal]$Growth = $Segment.Revenue / $Segment.PriorRevenue - 1
    [decimal]$Margin = $Segment.OperatingIncome / $Segment.Revenue
    Write-Output ("SEGMENT|{0}|share={1}|growth={2}|margin={3}" -f $Segment.Name,$Share,$Growth,$Margin)
}

# Confirm consolidated segment reconciliation.
[decimal]$Unallocated = -8910
[decimal]$ConsolidatedOperatingIncome = 130387
[decimal]$SegmentReconciliation = 130141 + 9156 + $Unallocated
if ($SegmentReconciliation -ne $ConsolidatedOperatingIncome) { throw 'Segment operating-income reconciliation failed.' }
Write-Output ("SEGMENT_RECONCILIATION|sum={0}|reported={1}" -f $SegmentReconciliation,$ConsolidatedOperatingIncome)

# Presentation-only whole-dollar rounding for the sensitivity figures recorded
# in the Model stage. These predate R1 and are disclosed as such in the report.
$Sensitivities = @(
    [pscustomobject]@{Name='Platform Expansion'; Minus=[decimal]436.35; Plus=[decimal]298.27; NoBorrow=[decimal]341.45},
    [pscustomobject]@{Name='Merchant Leadership'; Minus=[decimal]185.73; Plus=[decimal]134.95; NoBorrow=[decimal]150.48},
    [pscustomobject]@{Name='Custom Migration'; Minus=[decimal]64.04; Plus=[decimal]50.74; NoBorrow=[decimal]52.35},
    [pscustomobject]@{Name='Capital Unwind'; Minus=[decimal]12.62; Plus=[decimal]9.69; NoBorrow=[decimal]9.19},
    [pscustomobject]@{Name='Succession Breakdown'; Minus=[decimal]44.00; Plus=[decimal]33.53; NoBorrow=[decimal]34.76}
)
foreach ($Sensitivity in $Sensitivities) {
    Write-Output ("SENSITIVITY|{0}|minusRounded={1}|plusRounded={2}|noBorrowRounded={3}" -f
        $Sensitivity.Name,
        [math]::Round($Sensitivity.Minus,0,[MidpointRounding]::AwayFromZero),
        [math]::Round($Sensitivity.Plus,0,[MidpointRounding]::AwayFromZero),
        [math]::Round($Sensitivity.NoBorrow,0,[MidpointRounding]::AwayFromZero))
}

Write-Output ("EXECUTED|{0:yyyy-MM-dd HH:mm:ss zzz}" -f (Get-Date))
