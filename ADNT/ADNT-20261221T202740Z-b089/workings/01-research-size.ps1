$ErrorActionPreference = 'Stop'

# Input quantities in USD billions, except production in millions and content in USD per vehicle.
$currentRevenue = 15.168
$historicRevenues = @(
    [pscustomobject]@{ FiscalYear=2017; Revenue=16.213 },
    [pscustomobject]@{ FiscalYear=2019; Revenue=16.526 },
    [pscustomobject]@{ FiscalYear=2023; Revenue=15.395 },
    [pscustomobject]@{ FiscalYear=2025; Revenue=14.535 }
)
$latestFiscalYear = 2026
$vehicleProductionToday = 91.6
$vehicleProductionPeriod10 = 105.0
$seatingContentToday = 800.0
$seatingContentPeriod10 = 950.0
$learSeatingRevenue = 17.283
$learReportedJITShare = 0.26
$outcomes = @(
    [pscustomobject]@{ ID='A'; Period5=16.5; Period10=19.5; Probability=[decimal]0.45 },
    [pscustomobject]@{ ID='B'; Period5=18.0; Period10=24.0; Probability=[decimal]0.20 },
    [pscustomobject]@{ ID='C'; Period5=13.5; Period10=14.5; Probability=[decimal]0.15 },
    [pscustomobject]@{ ID='D'; Period5=14.0; Period10=16.5; Probability=[decimal]0.10 },
    [pscustomobject]@{ ID='E'; Period5=$null; Period10=$null; Probability=[decimal]0.05 },
    [pscustomobject]@{ ID='F'; Period5=16.5; Period10=19.5; Probability=[decimal]0.05 }
)

$currentMarket = $vehicleProductionToday*$seatingContentToday/1000
$marketPeriod10 = $vehicleProductionPeriod10*$seatingContentPeriod10/1000
$currentShare = $currentRevenue/$currentMarket
$totalProbability = ($outcomes | Measure-Object Probability -Sum).Sum
if ([decimal]$totalProbability -ne [decimal]1) { throw 'Scenario probabilities do not sum to one.' }

'Market: today ${0:F2}bn, period 10 ${1:F2}bn, market CAGR {2:P2}, volume CAGR {3:P2}, content CAGR {4:P2}, current consolidated dollar share proxy {5:P2}' -f $currentMarket,$marketPeriod10,([math]::Pow($marketPeriod10/$currentMarket,0.1)-1),([math]::Pow($vehicleProductionPeriod10/$vehicleProductionToday,0.1)-1),([math]::Pow($seatingContentPeriod10/$seatingContentToday,0.1)-1),$currentShare
'Rough Lear cross-check (dollar numerator and JIT share denominator of different scope): ${0:F2}bn' -f ($learSeatingRevenue / $learReportedJITShare)
foreach ($row in $historicRevenues) {
    'FY{0}-FY{1} Adient sales CAGR {2:P2}' -f $row.FiscalYear,$latestFiscalYear,([math]::Pow($currentRevenue/$row.Revenue,1.0/($latestFiscalYear-$row.FiscalYear))-1)
}
foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.Period5) {
        '{0} probability {1:F2}; creditor outcome, going-concern revenue sizes omitted' -f $outcome.ID,$outcome.Probability
        continue
    }
    '{0} probability {1:F2}; P5 ${2:F1}bn ({3:P2} CAGR), P10 ${4:F1}bn ({5:P2} CAGR), P5-P10 CAGR {6:P2}, P10 share {7:P2}' -f $outcome.ID,$outcome.Probability,$outcome.Period5,([math]::Pow($outcome.Period5/$currentRevenue,0.2)-1),$outcome.Period10,([math]::Pow($outcome.Period10/$currentRevenue,0.1)-1),([math]::Pow($outcome.Period10/$outcome.Period5,0.2)-1),($outcome.Period10/$marketPeriod10)
}
'Total probability {0:F2}' -f $totalProbability
