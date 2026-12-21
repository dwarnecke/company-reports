$ErrorActionPreference = 'Stop'
# Dec 14 Tenet consensus, USD billions; September quarterly actual from IREN 10-Q.
$tenetRevenue = [decimal[]]@(2.4,7.2,13.8)
$tenetIncome = [decimal[]]@(-0.2832,0.2524,0.6385)
$septemberRevenue = [decimal]0.228
$decemberRevenueEstimate = [decimal]0.2888
$valuationDate = [datetime]'2026-12-16'
$fiscalYearEnd = [datetime]'2027-06-30'
$septemberEnd = [datetime]'2026-09-30'
$decemberEnd = [datetime]'2026-12-31'
$shares = [decimal]0.464564238
# Morningstar's June FY2031 revenue, and its per-share/total equity bridge, November 6.
$starFY31Revenue = [decimal]36.087
$starEquity = [decimal]10.735
$starShares = [decimal]0.481
$caseRows = @{}
$outcomeSummary = Import-Csv (Join-Path $PSScriptRoot '03-refute-outcomes.csv')
foreach ($id in 'A','B','C','D') { $caseRows[$id] = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-$id.csv")) }

for ($i=0; $i -lt 2; $i++) {
    $yearsStart = $valuationDate.AddYears($i)
    $days = ($yearsStart.AddYears(1)-$yearsStart).Days
    $fyShare = [decimal]($fiscalYearEnd.AddYears($i)-$yearsStart).Days / [decimal]$days
    $consensusRevenue = $tenetRevenue[$i]*$fyShare + $tenetRevenue[$i+1]*(1-$fyShare)
    $annualOnly = $consensusRevenue
    if ($i -eq 0) {
        $decQConsumed = [decimal]($valuationDate-$septemberEnd).Days / [decimal]($decemberEnd-$septemberEnd).Days
        $consensusRevenue = $tenetRevenue[0] - $septemberRevenue - $decemberRevenueEstimate*$decQConsumed + $tenetRevenue[1]*(1-$fyShare)
    }
    $consensusIncome = $tenetIncome[$i]*$fyShare + $tenetIncome[$i+1]*(1-$fyShare)
    $weightedRevenue = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($item in $outcomeSummary | Where-Object ID -ne 'E') {
        $weightedRevenue += [decimal]$caseRows[$item.ID][$i].Revenue * [decimal]$item.P
        $weightedIncome += [decimal]$caseRows[$item.ID][$i].NI * [decimal]$item.P
    }
    $likelyRevenue = [decimal]$caseRows.A[$i].Revenue
    $likelyIncome = [decimal]$caseRows.A[$i].NI
    $gap = $consensusIncome - $likelyIncome
    $scale = ($consensusRevenue-$likelyRevenue)*($likelyIncome/$likelyRevenue)
    'P{0} | FY weight {1:F9} | Consensus {2:F6} {3:F6} {4:F6} | A {5:F6} {6:F6} {7:F6} | Weighted {8:F6} {9:F6} {10:F6} | Gap {11:F6} Scale {12:F6} Basis plus margin {13:F6} | annual-only revenue {14:F6}' -f ($i+1),$fyShare,$consensusRevenue,$consensusIncome,($consensusIncome/$shares),$likelyRevenue,$likelyIncome,($likelyIncome/$shares),$weightedRevenue,$weightedIncome,($weightedIncome/$shares),$gap,$scale,($gap-$scale),$annualOnly
}

$b4 = [decimal]$caseRows.B[3].Revenue
$b5 = [decimal]$caseRows.B[4].Revenue
$alignedB = $b4 + ($b5-$b4)*[decimal]196/[decimal]365
'Morningstar | Jun31 revenue {0:F3} | IREN B June31 interpolation {1:F3} | printed equity bridge per projected share {2:F3} | projected shares {3:F0}m' -f $starFY31Revenue,$alignedB,($starEquity/$starShares),(1000*$starShares)

$lines = @('| ID | Period | Interest | Cash tax | NI | Net borrowing | Closing debt | Operating equity | Owner CF | PV of owner CF |', '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($id in 'A','B','C','D') {
    $lines += foreach ($row in $caseRows[$id]) {
        '| {0} | {1} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} | {8:F3} | {9:F3} |' -f $id,$row.Year,([decimal]$row.Interest),([decimal]$row.Tax),([decimal]$row.NI),([decimal]$row.Borrowing),([decimal]$row.Debt),([decimal]$row.Equity),([decimal]$row.FCFE),([decimal]$row.PV)
    }
}
Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-changed-schedules.md') -Value $lines -Encoding ascii
