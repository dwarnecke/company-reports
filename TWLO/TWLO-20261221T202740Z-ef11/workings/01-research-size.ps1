$ErrorActionPreference = 'Stop'

# Twilio reported revenue in USD billions. TTM bridge uses the FY2025 Form 10-K
# and Q3 2026 Form 10-Q. All scenario endpoints and broad market sizes are judgments.
$fiscalRevenue = [ordered]@{ FY22 = 3.826321; FY23 = 4.153945; FY24 = 4.458036; FY25 = 5.067220 }
$yearToDateRevenue = @(4.465532, 3.701290)
$q3ReportedRevenue = @(1.559536, 1.300402)
$q3OrganicRevenue = 1.504648
$nineMonthIncrementalCarrierFees = 0.1678
$marketToday = 40.0
$outcomes = @(
    [pscustomobject]@{ ID = 'A'; Probability = [decimal]0.45; Revenue5 = 9.5; Revenue10 = 13.2; Market10 = 100.0 },
    [pscustomobject]@{ ID = 'B'; Probability = [decimal]0.25; Revenue5 = 12.1; Revenue10 = 21.0; Market10 = 120.0 },
    [pscustomobject]@{ ID = 'C'; Probability = [decimal]0.15; Revenue5 = 6.4; Revenue10 = 8.0; Market10 = 100.0 },
    [pscustomobject]@{ ID = 'D'; Probability = [decimal]0.10; Revenue5 = 7.4; Revenue10 = 10.3; Market10 = 90.0 },
    [pscustomobject]@{ ID = 'E'; Probability = [decimal]0.04; Revenue5 = 6.0; Revenue10 = 8.3; Market10 = 100.0 },
    [pscustomobject]@{ ID = 'F'; Probability = [decimal]0.01; Revenue5 = $null; Revenue10 = $null; Market10 = 100.0 }
)

function Get-Cagr([double]$start, [double]$end, [int]$years) {
    return [math]::Pow($end / $start, 1.0 / $years) - 1
}

$trailingRevenue = $fiscalRevenue.FY25 + $yearToDateRevenue[0] - $yearToDateRevenue[1]
$todayShare = $trailingRevenue / $marketToday
$probabilityTotal = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    if ($outcome.Probability -lt 0.01 -or ($outcome.Probability -ge 0.10 -and $outcome.Probability % [decimal]0.05 -ne 0)) {
        throw "Invalid probability for outcome $($outcome.ID)"
    }
}
if ($probabilityTotal -ne [decimal]1) { throw 'Probabilities must sum to 1.' }

'Probability total: {0:F2}' -f $probabilityTotal
'FY23, FY24 and FY25 annual revenue growth: {0:P1}, {1:P1}, {2:P1}' -f ($fiscalRevenue.FY23 / $fiscalRevenue.FY22 - 1), ($fiscalRevenue.FY24 / $fiscalRevenue.FY23 - 1), ($fiscalRevenue.FY25 / $fiscalRevenue.FY24 - 1)
'FY22-FY25 revenue CAGR: {0:P1}' -f (Get-Cagr $fiscalRevenue.FY22 $fiscalRevenue.FY25 3)
'Nine-month reported growth and growth less disclosed incremental fees only: {0:P1}, {1:P1}' -f ($yearToDateRevenue[0] / $yearToDateRevenue[1] - 1), (($yearToDateRevenue[0] - $nineMonthIncrementalCarrierFees) / $yearToDateRevenue[1] - 1)
'Q3 reported and company-defined organic growth: {0:P1}, {1:P1}' -f ($q3ReportedRevenue[0] / $q3ReportedRevenue[1] - 1), ($q3OrganicRevenue / $q3ReportedRevenue[1] - 1)
''
'| ID | Probability | P5 revenue | P10 revenue | Market today | Market P10 | Share today | Share P10 | Revenue CAGR P0-P5 | Revenue CAGR P5-P10 | Market CAGR P0-P10 |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($outcome in $outcomes) {
    $marketGrowth = Get-Cagr $marketToday $outcome.Market10 10
    if ($null -eq $outcome.Revenue5) {
        '| {0} | {1:F2} | n/a | n/a | ${2:N0}bn | ${3:N0}bn | {4:P1} | n/a | n/a | n/a | {5:P1} |' -f $outcome.ID, $outcome.Probability, $marketToday, $outcome.Market10, $todayShare, $marketGrowth
        continue
    }
    $earlyGrowth = Get-Cagr $trailingRevenue $outcome.Revenue5 5
    $lateGrowth = Get-Cagr $outcome.Revenue5 $outcome.Revenue10 5
    '| {0} | {1:F2} | ${2:N1}bn | ${3:N1}bn | ${4:N0}bn | ${5:N0}bn | {6:P1} | {7:P1} | {8:P1} | {9:P1} | {10:P1} |' -f $outcome.ID, $outcome.Probability, $outcome.Revenue5, $outcome.Revenue10, $marketToday, $outcome.Market10, $todayShare, ($outcome.Revenue10 / $outcome.Market10), $earlyGrowth, $lateGrowth, $marketGrowth
}
