$ErrorActionPreference = 'Stop'

# Forecast inputs are diagnostic only. Neither valuation script reads this file.
# MarketScreener projected quarterly income statement through Q4 2027, USD millions.
$netSales = @{ Q4_26=61.7d; Q1_27=70.6d; Q2_27=72.3d; Q3_27=74.7d; Q4_27=75.7d; FY28=313.7d }
$gaapIncome = @{ Q4_26=18.12d; Q1_27=10.43d; Q2_27=20.01d; Q3_27=21.2d; Q4_27=21.93d }
# Undervaluable public annual forecast table, with a separate earnings basis.
$adjusted = @{
    FY26=@{sales=298.03d; income=131.52d}; FY27=@{sales=266.20d; income=133.98d}; FY28=@{sales=313.70d; income=143.10d}
}
$anchor = [datetime]'2026-12-16'
$shareCount = 125.992003d
$caseNames = [ordered]@{ A='Selective Rotation'; B='Channel Share Gain'; C='Defensive Runoff'; D='Creditor Restructuring' }

. (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -Corrections All | Out-Null
$auditResults = $base
$auditWeighted = $weighted
. (Join-Path $PSScriptRoot '03-refute-model.ps1') -Corrections All | Out-Null

function Compare-Value([decimal]$difference,[string]$label) {
    if ([math]::Abs($difference) -gt .000000001d) { throw "Independent recheck failed for $label ($difference)" }
}
Compare-Value ($valuation.Weighted - $auditWeighted) 'weighted value'
foreach ($caseId in $caseNames.Keys) {
    $actualCase = $valuation.Outcomes[$caseId]
    $auditCase = $auditResults[$caseId]
    Compare-Value ($actualCase.Fair-$auditCase.value) "$caseId value"
    Compare-Value ($actualCase.Unfloored-$auditCase.unfloored) "$caseId unfloored value"
    if ($caseId -eq 'D') { continue }
    Compare-Value ($actualCase.TerminalInvestment-$auditCase.investment) "$caseId terminal investment"
    Compare-Value ($actualCase.TerminalInvestment-$actualCase.TerminalNOPAT*$actualCase.G/$actualCase.R) "$caseId mandated reinvestment"
    for ($i = 0; $i -lt 10; $i++) {
        $actualRow = $actualCase.Rows[$i]
        $auditRow = $auditCase.rows[$i]
        Compare-Value ($actualRow.Revenue-$auditRow.revenue) "$caseId P$($i+1) revenue"
        Compare-Value ($actualRow.NI-$auditRow.income) "$caseId P$($i+1) net income"
        Compare-Value ($actualRow.OCF-$auditRow.owner) "$caseId P$($i+1) owner cash flow"
        Compare-Value ($actualRow.PV-$auditRow.pv) "$caseId P$($i+1) discounted cash flow"
        Compare-Value ($actualRow.TotalAssets-$auditRow.close.assets) "$caseId P$($i+1) assets"
        Compare-Value ($actualRow.TotalEquity-$auditRow.close.equity) "$caseId P$($i+1) equity"
    }
}

$q4Length = [decimal]([datetime]'2026-12-31' - [datetime]'2026-09-30').Days
$q4Weight = [decimal]([datetime]'2026-12-31' - $anchor).Days / $q4Length
$yearTail = [decimal]([datetime]'2026-12-31' - $anchor).Days / 365d
$yearP2 = [decimal]($anchor.AddYears(2) - [datetime]'2027-12-31').Days / 366d
$consRev1 = $netSales.Q4_26*$q4Weight + $netSales.Q1_27+$netSales.Q2_27+$netSales.Q3_27 + $netSales.Q4_27*(1d-$q4Weight)
$consNI1 = $gaapIncome.Q4_26*$q4Weight + $gaapIncome.Q1_27+$gaapIncome.Q2_27+$gaapIncome.Q3_27 + $gaapIncome.Q4_27*(1d-$q4Weight)
$consRev2 = $netSales.Q4_27*$q4Weight + $netSales.FY28*$yearP2
$altRevenue1 = $adjusted.FY26.sales*$yearTail + $adjusted.FY27.sales*(1d-$yearTail)
$altIncome1 = $adjusted.FY26.income*$yearTail + $adjusted.FY27.income*(1d-$yearTail)
$altRevenue2 = $adjusted.FY27.sales*$yearTail + $adjusted.FY28.sales*$yearP2
$altIncome2 = $adjusted.FY27.income*$yearTail + $adjusted.FY28.income*$yearP2

$outcomeRows = foreach ($number in 1,2) {
    $conditionalRevenue = 0d
    $conditionalIncome = 0d
    $conditionalVendorSales = 0d
    $coveredWeight = 1d - $Probabilities.D
    $a = $valuation.Outcomes.A.Rows[$number-1]
    $aNetting = $a.CorporateInterest+$a.TiedInterest-$a.PropertyInterest
    $aComparable = $a.Revenue-$aNetting+$a.PropertyGain
    foreach ($caseId in 'A','B','C') {
        $periodRow = $valuation.Outcomes[$caseId].Rows[$number-1]
        $conditionalRevenue += $Probabilities[$caseId]*$periodRow.Revenue
        $conditionalIncome += $Probabilities[$caseId]*$periodRow.NI
        $conditionalVendorSales += $Probabilities[$caseId]*($periodRow.Revenue-$periodRow.CorporateInterest-$periodRow.TiedInterest+$periodRow.PropertyInterest+$periodRow.PropertyGain)
    }
    $conditionalRevenue /= $coveredWeight
    $conditionalIncome /= $coveredWeight
    $conditionalVendorSales /= $coveredWeight
    $dataIncome = if ($number -eq 1) { $consNI1 } else { $altIncome2 }
    $dataSales = if ($number -eq 1) { $consRev1 } else { $altRevenue2 }
    $gap = $dataIncome - $a.NI
    $scale = ($dataSales - $aComparable)*$a.NI/$aComparable
    $residual = $gap-$scale
    Compare-Value ($gap-$scale-$residual) "consensus arithmetic P$number"
    Write-Output ('P{0} A gross {1:0.000}; net revenue basis {2:0.000}; NI {3:0.000}; EPS {4:0.0000}; interest netting {5:0.000}; gains in revenue {6:0.000}' -f $number,$a.Revenue,$aComparable,$a.NI,($a.NI/$shareCount),$aNetting,$a.PropertyGain)
    Write-Output ('P{0} weighted conditional gross {1:0.000}; net revenue basis {2:0.000}; NI {3:0.000}; EPS {4:0.0000}' -f $number,$conditionalRevenue,$conditionalVendorSales,$conditionalIncome,($conditionalIncome/$shareCount))
    Write-Output ('P{0} net income diagnostic gap {1:0.000}; scale {2:0.000}; margin and unidentified basis {3:0.000}' -f $number,$gap,$scale,$residual)
}
$outcomeRows
Write-Output ('MarketScreener P1 sales {0:0.000}; common NI {1:0.000}; EPS on fixed shares {2:0.0000}; P2 sales {3:0.000}; P2 GAAP NI and EPS unavailable' -f $consRev1,$consNI1,($consNI1/$shareCount),$consRev2)
Write-Output ('Undervaluable P1 sales {0:0.000}; adjusted NI {1:0.000}; fixed-share adjusted EPS {2:0.0000}' -f $altRevenue1,$altIncome1,($altIncome1/$shareCount))
Write-Output ('Undervaluable P2 sales {0:0.000}; adjusted NI {1:0.000}; fixed-share adjusted EPS {2:0.0000}' -f $altRevenue2,$altIncome2,($altIncome2/$shareCount))

$lines = @('[')
$centValue = 0d
$weightCheck = 0d
$position = 0
foreach ($caseId in $caseNames.Keys) {
    $position++
    $printedValue = [math]::Round([decimal]$valuation.Outcomes[$caseId].Fair,2)
    $p = [decimal]$Probabilities[$caseId]
    Compare-Value ($p/.05d - [math]::Round($p/.05d)) "$caseId probability step"
    $centValue += $p * $printedValue
    $weightCheck += $p
    $comma = if ($position -lt $caseNames.Count) { ',' } else { '' }
    $lines += ('  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}{3}' -f $caseNames[$caseId],$p,$printedValue,$comma)
}
$lines += ']'
Compare-Value ($weightCheck-1d) 'final probability sum'
Compare-Value ([math]::Round($centValue,2)-[math]::Round($valuation.Weighted,2)) 'printed-to-full weighted value at cent'
$json = $lines -join "`n"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $caseNames.Count) { throw 'Wrong number of JSON entries' }
$position = 0
foreach ($caseId in $caseNames.Keys) {
    $entry = $parsed[$position]
    $position++
    if (($entry.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Final JSON has wrong field set or order' }
    if ($entry.name -ne $caseNames[$caseId]) { throw 'Final JSON name does not match' }
    Compare-Value ([decimal]$entry.probability-[decimal]$Probabilities[$caseId]) "$caseId JSON probability"
    Compare-Value ([decimal]$entry.fair_value-[math]::Round([decimal]$valuation.Outcomes[$caseId].Fair,2)) "$caseId JSON value"
}
Write-Output ('Weighted value from printed cent values {0:0.0000} rounds to {1:0.00}' -f $centValue,[math]::Round($centValue,2))
Write-Output $json
