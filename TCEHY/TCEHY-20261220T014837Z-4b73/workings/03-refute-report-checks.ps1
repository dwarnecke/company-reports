$ErrorActionPreference='Stop'
Set-StrictMode -Version 2
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$original=Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$rebuild=Import-Csv (Join-Path $PSScriptRoot '03-refute-independent-values.csv')
$corrected=Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected-values.csv')
$annual=Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected-annual.csv')
$before=Import-Csv (Join-Path $PSScriptRoot '03-refute-independent-annual.csv')

# MarketScreener 0700 projected income statement, Dec 19 snapshot, RMB billions.
$annualSales=@{2027=889.275;2028=971.928}
$annualProfit=@{2027=221.852;2028=242.029}
$q4Sales=@{2026=209.081;2027=232.698}
$q4Profit=@{2026=48.783}
$historicYearSales=751.766
$historicQ4Sales=194.371
$historicYearCommon=224.842
$historicQ4Common=58.260
$q4Sales[2028]=$historicQ4Sales/$historicYearSales*$annualSales[2028]
foreach ($year in 2027,2028) { $q4Profit[$year]=$historicQ4Common/$historicYearCommon*$annualProfit[$year] }
# Same single spot rate and fixed diluted denominator as the forecasts.
$stub=12.0/92.0
$consensus=@()
foreach ($period in 1,2) {
    $year=2026+$period
    $cRevenue=($annualSales[$year]+$stub*($q4Sales[$year-1]-$q4Sales[$year]))/$fx
    $cCommon=($annualProfit[$year]+$stub*($q4Profit[$year-1]-$q4Profit[$year]))/$fx
    $a=$annual | Where-Object { $_.ID -eq 'A' -and [int]$_.Period -eq $period }
    $weightedRevenue=0.0; $weightedCommon=0.0
    foreach ($scenario in $corrected) {
        # H accelerates only at the end of P2. Use A's pre-acceleration operations
        # for this diagnostic. H has no owner distributions in the DCF.
        $line=$a
        if ($scenario.ID -ne 'H') {
            $line=$annual | Where-Object { $_.ID -eq $scenario.ID -and [int]$_.Period -eq $period }
        }
        $weightedRevenue+=[double]$scenario.Probability*[double]$line.Revenue
        $weightedCommon+=[double]$scenario.Probability*[double]$line.NetCommon
    }
    $consensus += [pscustomobject]@{Period=$period;Series='Consensus, reported basis';Revenue=$cRevenue;NetIncome=$cCommon;EPS=$cCommon/$adsBillions}
    $consensus += [pscustomobject]@{Period=$period;Series='Weighted model, normalized';Revenue=$weightedRevenue;NetIncome=$weightedCommon;EPS=$weightedCommon/$adsBillions}
    $consensus += [pscustomobject]@{Period=$period;Series='A, normalized';Revenue=[double]$a.Revenue;NetIncome=[double]$a.NetCommon;EPS=[double]$a.NetCommon/$adsBillions}
}

$format=[Globalization.CultureInfo]::InvariantCulture
$sum=0.0d; $originalPrinted=0.0d; $correctedPrinted=0.0d; $correctedRaw=0.0d
$cashOnly=0.0; $premiumValue=0.0; $maxVariance=0.0; $largestSizeDiff=0.0
$outcomes=@('| ID | Name | Probability | Per-ADS value |','|---|---|---:|---:|')
$sensitivities=@('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |','|---|---:|---:|---:|---:|')
$workings=@('| Outcome | Modeled value | Independent rebuild | Corrected value |','|---|---:|---:|---:|')
$changeLog=@('| Finding | ID | Probability before -> after | Value before -> after |','|---|---|---:|---:|')
$terminal=@('| ID | Last P | Terminal common NI | Terminal net investment | Terminal borrowing | Terminal owner cash | PV annual and sale | PV terminal | Net excess |','|---|---:|---:|---:|---:|---:|---:|---:|---:|')
$schedules=@('# Annual lines affected by the capex correction','', 'USD billions. P1 ends December 19 2027. Segment revenues retain the Model values. All years at December 19.','', '| ID | P | Sales | EBIT / net income | Capex / D&A / WC / content | Net borrowing / owner CF | Net op assets / debt / minority / common |','|---|---:|---:|---:|---:|---:|---:|')
$entries=@()
foreach ($result in $corrected) {
    $id=$result.ID
    $prev=$original | Where-Object ID -eq $id
    $check=$rebuild | Where-Object ID -eq $id
    $delta=[Math]::Abs([double]$prev.Base-[double]$check.PerADS)
    $maxVariance=[Math]::Max($maxVariance,$delta)
    $weight=[decimal]::Parse($result.Probability,$format)
    $sum+=$weight
    $beforeValue=[decimal]::Round([decimal]$prev.Base,2,[MidpointRounding]::AwayFromZero)
    $newValue=[decimal]::Round([decimal]$result.PerADS,2,[MidpointRounding]::AwayFromZero)
    $originalPrinted+=$weight*$beforeValue
    $correctedPrinted+=$weight*$newValue
    $correctedRaw+=$weight*[decimal]$result.PerADS
    $cashOnly+=[double]$weight*[double]$result.NoBorrow
    if ([decimal]$prev.Probability -ne $weight) { throw "Unexpected probability difference for $id" }
    $entries+=('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $result.Name,$weight.ToString('0.##',$format),$newValue.ToString('0.00',$format))
    $outcomes+=('|{0}|{1}|{2:P0}|{3:F2}|' -f $id,$result.Name,$weight,$newValue)
    $sensitivities+=('|{0}|{1:F2}|{2:F2}|{3:F2}|{4:F2}|' -f $id,[double]$result.Minus,[double]$result.Plus,[double]$result.NoBorrow,[double]$result.Peak)
    $workings+=('|{0}|{1:F2}|{2:F2}|{3:F2}|' -f $id,$beforeValue,[double]$check.PerADS,$newValue)
    if ($newValue -ne $beforeValue) {
        $changeLog+=('|F1|{0}|{1:P0} -> {1:P0}|{2:F2} -> {3:F2}|' -f $id,$weight,$beforeValue,$newValue)
        $schedule=$annual | Where-Object ID -eq $id
        foreach ($row in $schedule) {
            $schedules+=('|{0}|{1}|{2:F1}|{3:F1}/{4:F1}|{5:F1}/{6:F1}/{7:F1}/{8:F1}|{9:F1}/{10:F1}|{11:F1}/{12:F1}/{13:F1}/{14:F1}|' -f $id,$row.Period,[double]$row.Revenue,[double]$row.Ebit,[double]$row.NetCommon,[double]$row.Capex,[double]$row.Da,[double]$row.WorkingInvestment,[double]$row.Content,[double]$row.NetBorrowing,[double]$row.OwnerCash,[double]$row.Invested,[double]$row.Debt,[double]$row.Nci,[double]$row.Common)
        }
        $end=$schedule[-1]
        if ($cases[$id].Moat) {
            $terminalNopat=[double]$end.Ebit*(1+$terminalGrowth)*(1-[double]$end.TaxRate)
            $opportunityCost=(1-[double](Import-Csv (Join-Path $PSScriptRoot '02-model-opening.csv')).L)*($terminalGrowth/$baseRate-$terminalGrowth/$moatReturn)*$terminalNopat
            $premiumValue+=[double]$weight*$opportunityCost/($baseRate-$terminalGrowth)/[Math]::Pow(1+$baseRate,[int]$end.Period)/$adsBillions
        }
        $largestSizeDiff=[Math]::Max($largestSizeDiff,[Math]::Abs([double]$result.P5/$cases[$id].Size5-1))
        $largestSizeDiff=[Math]::Max($largestSizeDiff,[Math]::Abs([double]$result.P10/$cases[$id].Size10-1))
        $terminal+=('|{0}|{1}|{2:F2}|{3:F2}|{4:F2}|{5:F2}|{6:F2}|{7:F2}|{8:F2}|' -f $id,$end.Period,[double]$result.TerminalNI,[double]$result.TerminalInvestment,[double]$result.TerminalBorrow,[double]$result.TerminalOwnerCash,[double]$result.PVAnnual,[double]$result.PVTerminal,[double]$result.Excess)
    }
}
$json='['+[Environment]::NewLine+($entries -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
$parsed=ConvertFrom-Json -InputObject $json
$jsonWeighted=0.0d
foreach ($row in $parsed) { $jsonWeighted+=[decimal]$row.probability*[decimal]$row.fair_value }
if ($sum -ne 1 -or $maxVariance -gt 1e-8 -or $parsed.Count -ne $corrected.Count -or $jsonWeighted -ne $correctedPrinted -or $annual.Count -ne 90) {throw 'Refute reconciliation failed'}
if ($largestSizeDiff -gt .25) { throw 'Material scenario size discrepancy' }
$oldA=$before | Where-Object { $_.ID -eq 'A' -and $_.Period -eq '1' }
$newA=$annual | Where-Object { $_.ID -eq 'A' -and $_.Period -eq '1' }
$nextA=$annual | Where-Object { $_.ID -eq 'A' -and $_.Period -eq '2' }
$qb=[double]$oldA.Capex-[double]$oldA.LeaseAdditions
$qa=[double]$newA.Capex-[double]$newA.LeaseAdditions
$netA=[double]$newA.OwnerCash-[double]$newA.NetBorrowing
$nearTerm=('A P1 cash capex before/after {0:F2}/{1:F2} USD, {2:F2}/{3:F2} RMB. Total P1 corrected capex {4:F2}, P1 margin {5:P2}, P2 margin {6:P2}. A P1 cash ex incremental borrowing {7:F2}.' -f $qb,$qa,($qb*$fx),($qa*$fx),[double]$newA.Capex,[double]$newA.Margin,[double]$nextA.Margin,$netA)
$stats=('Weighted printed inputs {0:F5} -> {1:F5}. Weighted cents {0:F2} -> {1:F2}. Difference {2:F5} per ADS. Recomputed raw {3:F5}. No new borrowing weighted {4:F2}. Terminal-only R premium weighted {5:F2}. Max unrounded independent variance {6}. Largest size variance {7:P2}.' -f $originalPrinted,$correctedPrinted,($correctedPrinted-$originalPrinted),$correctedRaw,$cashOnly,$premiumValue,$maxVariance,$largestSizeDiff)
$outsideAnchor=('Morningstar HKD780 is ${0:F2} per ADS and DBS HKD580 is ${1:F2} at the run FX. Full nominal cash-exclusion upper bound ${2:F2} per ADS before tax or delay.' -f (780*$cnyPerHkd/$fx),(580*$cnyPerHkd/$fx),($excludedMainlandCashRmb/$fx/$adsBillions))
$diagnostics=@('| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')
foreach ($row in $consensus) { $diagnostics+=('|{0}|{1}|{2:F2}|{3:F2}|{4:F2}|' -f $row.Period,$row.Series,$row.Revenue,$row.NetIncome,$row.EPS) }
$schedules | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-corrected-schedules.md')
$json | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-outcomes.json')
$report=@('# Refute reconciliation','',$nearTerm,$stats,$outsideAnchor,'')+$workings+@('')+$terminal+@('')+$diagnostics+@('')+$sensitivities+@('')+$changeLog+@('')+$outcomes+@('',$json)
$report | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-reconciliation.md')
$report
