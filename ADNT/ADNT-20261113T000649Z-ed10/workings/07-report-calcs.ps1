$ErrorActionPreference = 'Stop'

# ADNT report-presentation calculations. USD millions except per-share values.
function D([string]$x) { [decimal]$x }
function Pct([decimal]$x) { [math]::Round($x * (D '100'), 2) }
if ((D '7') / (D '2') -ne (D '3.5')) { throw 'Decimal arithmetic test failed' }

$outcomes = @(
    [pscustomobject]@{Name='Localized renewal'; Probability=D '.27'; FairValue=D '46.07'}
    [pscustomobject]@{Name='Managed stagnation'; Probability=D '.48'; FairValue=D '20.38'}
    [pscustomobject]@{Name='Customer squeeze'; Probability=D '.22'; FairValue=D '0'}
    [pscustomobject]@{Name='Refinancing failure'; Probability=D '.03'; FairValue=D '0'}
)
$probabilitySum = ($outcomes | Measure-Object Probability -Sum).Sum
$weighted = D '0'
foreach ($outcome in $outcomes) { $weighted += $outcome.Probability * $outcome.FairValue }
if ($probabilitySum -ne (D '1')) { throw 'Probability check failed' }

$consolidatedRevenue = D '14535'
$segments = @(
    [pscustomobject]@{Segment='Americas'; Revenue=D '6856'; PriorRevenue=D '6763'; Profit=D '402'}
    [pscustomobject]@{Segment='EMEA'; Revenue=D '4773'; PriorRevenue=D '5029'; Profit=D '124'}
    [pscustomobject]@{Segment='Asia'; Revenue=D '2983'; PriorRevenue=D '2989'; Profit=D '440'}
)
$segmentPresentation = foreach ($segment in $segments) {
    [pscustomobject]@{
        Segment=$segment.Segment
        RevenueSharePct=Pct ($segment.Revenue / $consolidatedRevenue)
        RevenueGrowthPct=Pct (($segment.Revenue / $segment.PriorRevenue) - (D '1'))
        Profit=$segment.Profit
        ProfitMarginPct=Pct ($segment.Profit / $segment.Revenue)
    }
}

$sensitivities = @(
    [pscustomobject]@{Outcome='Localized renewal'; Minus100bp=D '52.82'; Plus100bp=D '40.86'; NoNewBorrowing=D '41.39'}
    [pscustomobject]@{Outcome='Managed stagnation'; Minus100bp=D '22.91'; Plus100bp=D '18.35'; NoNewBorrowing=D '17.76'}
    [pscustomobject]@{Outcome='Customer squeeze'; Minus100bp=D '0'; Plus100bp=D '0'; NoNewBorrowing=D '0'}
    [pscustomobject]@{Outcome='Refinancing failure'; Minus100bp=D '0'; Plus100bp=D '0'; NoNewBorrowing=D '0'}
)

Write-Output 'FINAL OUTCOMES'
$outcomes | Format-Table -AutoSize | Out-String -Width 140 | Write-Output
[pscustomobject]@{
    ProbabilitySum=$probabilitySum
    WeightedFromDisplayedValues=$weighted
    WeightedRoundedToCent=[math]::Round($weighted,2)
    WeightedRoundedToDollar=[math]::Round($weighted,0)
    ModeledLow=[math]::Round(($outcomes.FairValue | Measure-Object -Minimum).Minimum,0)
    ModeledHigh=[math]::Round(($outcomes.FairValue | Measure-Object -Maximum).Maximum,0)
} | Format-List | Out-String | Write-Output

Write-Output 'SEGMENT PRESENTATION'
$segmentPresentation | Format-Table -AutoSize | Out-String -Width 140 | Write-Output

Write-Output 'RECORDED SENSITIVITIES'
$sensitivities | Format-Table -AutoSize | Out-String -Width 140 | Write-Output

Get-Date -Format 'yyyy-MM-dd HH:mm:ss zzz'
Get-FileHash -Algorithm SHA256 $PSCommandPath | Format-List | Out-String | Write-Output
