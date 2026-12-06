$ErrorActionPreference = 'Stop'

# MarketScreener Financials, projected income statement (Dec 1 snapshot), USDm.
$annualSales = [decimal[]]@(32.87, 66.89, 275.7)
$salesQ4 = [decimal[]]@(10.58, 22.87, 0)
$sales2027 = [decimal[]]@(11.43, 13.62, 17.34, 22.87)
$sales2028Q1toQ3 = [decimal[]]@(33.12, 46.95, 73)
$annualNI = [decimal[]]@(-896.2, -704.5, -613.1)
$netIncomeQ4 = [decimal[]]@(-201.7, -172.1, 0)
$netIncome2028Q1toQ3 = [decimal[]]@(-174.8, -172.1, -161.8)
$printedFiscalEPS = [decimal[]]@(-2.789, -2.586, -2.143)
$publishedClassA = [decimal]45.555575
$fullyDistributed = [decimal]269.343500
$weights = @{ R = [decimal]0.45; C = [decimal]0.20; U = [decimal]0.15; P = [decimal]0.10 }
$filedNineMonthParent = [decimal]-82.370
$filedFY25Consolidated = [decimal]-192.561
$filedNineMonth25 = [decimal]-139.442
$filedNineMonth26 = [decimal]-850.964
$filedRpo = [decimal]149.4
$filedContractLiabilities = [decimal]5.311
$basisAudit = @{
    IPOCompensation = [decimal]431.651; Warrants = [decimal]104.815
    NineMonthInterest = [decimal]23.807; Q3Interest = [decimal]14.324
}

$discount = [decimal]1
foreach ($i in 1..2) { $discount *= [decimal]1.25 }
if ([decimal]100 / $discount -ne 64) { throw 'Decimal control failed.' }

$salesQ4[2] = $annualSales[2]
foreach ($quarter in $sales2028Q1toQ3) { $salesQ4[2] -= $quarter }
$netIncomeQ4[2] = $annualNI[2]
foreach ($quarter in $netIncome2028Q1toQ3) { $netIncomeQ4[2] -= $quarter }
$goingConcernMass = [decimal]0
foreach ($weight in $weights.Values) { $goingConcernMass += $weight }
$totals = @{}
$id = ''
$header = ''
foreach ($line in (& (Join-Path $PSScriptRoot '05-refute-dcf.ps1') -Annual)) {
    if ($line -match '^Corrected annual schedule ([RCUP])$') {
        $id = $Matches[1]
        $header = ''
        continue
    }
    if ($line -notmatch '^"' -or -not $id) { continue }
    if (-not $header) { $header = $line; continue }
    $row = @($header, $line) | ConvertFrom-Csv
    if ([int]$row.P -gt 2) { $id = ''; continue }
    $totals["$id/$($row.P)"] = [pscustomobject]@{ Revenue = [decimal]$row.Revenue; NI = [decimal]$row.NI }
}
if ($totals.Count -ne 8) { throw 'Missing modeled operating periods.' }

foreach ($period in 1..2) {
    $conditionalSales = [decimal]0
    $conditionalNI = [decimal]0
    foreach ($case in $weights.Keys) {
        $conditionalSales += $weights[$case] * $totals["$case/$period"].Revenue
        $conditionalNI += $weights[$case] * $totals["$case/$period"].NI
    }
    $conditionalSales /= $goingConcernMass
    $conditionalNI /= $goingConcernMass
    $mode = $totals["R/$period"]
    $outsideSales = $annualSales[$period] + ($salesQ4[$period - 1] - $salesQ4[$period]) / 3
    $outsideNI = $annualNI[$period] + ($netIncomeQ4[$period - 1] - $netIncomeQ4[$period]) / 3
    $rawGap = $outsideNI - $mode.NI
    $scale = ($outsideSales - $mode.Revenue) * ($mode.NI / $mode.Revenue)
    Write-Output "P$period mode $($mode.Revenue) / $($mode.NI) / $($mode.NI / $fullyDistributed)"
    Write-Output "P$period model conditional $conditionalSales / $conditionalNI / $($conditionalNI / $fullyDistributed)"
    Write-Output "P$period consensus proxy $outsideSales / $outsideNI / $($outsideNI / $fullyDistributed)"
    Write-Output "P$period raw gap $rawGap; scale $scale; basis and margin combined $($rawGap - $scale)"
    Write-Output "FY$([int]2026 + $period) printed EPS $($printedFiscalEPS[$period]); implied denominator $($annualNI[$period] / $printedFiscalEPS[$period]); implied parent loss if cover shares used $($printedFiscalEPS[$period] * $publishedClassA)"
}
$sumQuarters27 = [decimal]0
foreach ($quarter in $sales2027) { $sumQuarters27 += $quarter }
Write-Output "Revenue checks FY27 quarter sum: $sumQuarters27; Q4 2028 inferred revenue/NI: $($salesQ4[2]) / $($netIncomeQ4[2]); flat annual P2 revenue: $((11 * $annualSales[2] + $annualSales[1]) / 12)."
Write-Output "TTM filed consolidated $($filedFY25Consolidated + $filedNineMonth26 - $filedNineMonth25); mixed basis $($filedFY25Consolidated + $filedNineMonthParent - $filedNineMonth25)."
Write-Output "Nine-month 2026 filed net interest income $($basisAudit.NineMonthInterest); Q3 filed net interest income $($basisAudit.Q3Interest); TTM normalization inputs $($basisAudit.IPOCompensation) / $($basisAudit.Warrants)."
Write-Output "Contract liabilities over RPO $($filedContractLiabilities / $filedRpo); RPO first two years $($filedRpo * [decimal]0.826)."
