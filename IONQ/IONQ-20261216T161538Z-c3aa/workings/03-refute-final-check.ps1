$ErrorActionPreference = 'Stop'
$shareCount = [decimal]532.085150
$annualConsensus = @{
    2026 = @([decimal]510.4, [decimal]-862.5)
    2027 = @([decimal]875.3, [decimal]-1377)
    2028 = @([decimal]1136, [decimal]-1357)
}
# MarketScreener, US forecast income statement, annual and quarterly tables.
$quarterConsensus = @{
    2026 = @([decimal]191.9, [decimal]-348.7)
    2027 = @([decimal]240.8, [decimal]-329.5)
}
$firstThree2028 = @(
    @([decimal]256.6, [decimal]-336.3),
    @([decimal]275.4, [decimal]-338.1),
    @([decimal]297.4, [decimal]-341.3)
)
$decemberStub = [decimal]15 / 92
$json = @'
[
  {"name": "Platform Leader", "probability": 0.15, "fair_value": 7.43},
  {"name": "Leader Retrenches", "probability": 0.05, "fair_value": 7.74},
  {"name": "Specialist Supplier", "probability": 0.25, "fair_value": 0.15},
  {"name": "Specialist Retrenches", "probability": 0.05, "fair_value": 0.35},
  {"name": "Programs Persist", "probability": 0.35, "fair_value": 1.64},
  {"name": "Security Pivot", "probability": 0.10, "fair_value": 1.51},
  {"name": "Financial Restructuring", "probability": 0.05, "fair_value": 0.00}
]
'@
$root = Split-Path -Parent $PSCommandPath
$valuations = @(Import-Csv (Join-Path $root '03-refute-valuation.csv'))
$forecasts = @(Import-Csv (Join-Path $root '03-refute-schedules.csv'))
$weightedValues = Import-Csv (Join-Path $root '03-refute-weighted.csv')

if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne 100) { throw 'Discount check failed' }
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $valuations.Count) { throw 'Outcome count mismatch' }
$sumProbability = [decimal]0
$weighted = [decimal]0
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $v = $valuations[$i]
    $row = $parsed[$i]
    if (($row.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value') {
        throw 'Unexpected JSON properties'
    }
    $p = [decimal]$row.probability
    $fairValue = [decimal]$row.fair_value
    if ($row.name -cne $v.Name -or $p -ne [decimal]$v.Probability -or
        $fairValue -ne [Math]::Round([decimal]$v.Final, 2)) { throw "Outcome mismatch for $($v.ID)" }
    if (($p -ge 0.10 -and $p % [decimal]0.05 -ne 0) -or $p % [decimal]0.01 -ne 0) {
        throw "Probability precision for $($v.ID)"
    }
    $sumProbability += $p
    $weighted += $p * $fairValue
}
if ([Math]::Abs($sumProbability - 1) -gt [decimal]0.000000001 -or
    [Math]::Round($weighted, 2) -ne [decimal]2.28 -or $weighted -ne [decimal]$weightedValues.Printed) {
    throw 'Unreconciled outcome table'
}
$json | Set-Content (Join-Path $root '03-refute-outcomes.json') -Encoding ascii

$quarterConsensus[2028] = @(
    ($annualConsensus[2028][0] - $firstThree2028[0][0] - $firstThree2028[1][0] - $firstThree2028[2][0]),
    ($annualConsensus[2028][1] - $firstThree2028[0][1] - $firstThree2028[1][1] - $firstThree2028[2][1])
)
$consensus = @()
$gaps = @()
foreach ($period in 1..2) {
    $fiscalYear = 2026 + $period
    $theseRows = @($forecasts | Where-Object { [int]$_.Period -eq $period })
    $baseCase = $theseRows | Where-Object ID -eq 'C1'
    $weightedSales = $weightedIncome = $survivalWeight = [decimal]0
    foreach ($row in $theseRows) {
        $v = $valuations | Where-Object ID -eq $row.ID
        $prob = [decimal]$v.Probability
        $weightedSales += $prob * [decimal]$row.Revenue
        $weightedIncome += $prob * [decimal]$row.NI
        $survivalWeight += $prob
    }
    $sales = $annualConsensus[$fiscalYear][0] + $decemberStub * ($quarterConsensus[$fiscalYear - 1][0] - $quarterConsensus[$fiscalYear][0])
    $income = $annualConsensus[$fiscalYear][1] + $decemberStub * ($quarterConsensus[$fiscalYear - 1][1] - $quarterConsensus[$fiscalYear][1])
    $consensus += [pscustomobject]@{ Period = $period; Series = 'Rebased consensus'; Revenue = $sales; NetIncome = $income; EPS = $income / $shareCount }
    $consensus += [pscustomobject]@{ Period = $period; Series = 'Survivor weighted'; Revenue = $weightedSales / $survivalWeight; NetIncome = $weightedIncome / $survivalWeight; EPS = ($weightedIncome / $survivalWeight) / $shareCount }
    $consensus += [pscustomobject]@{ Period = $period; Series = 'C1'; Revenue = [decimal]$baseCase.Revenue; NetIncome = [decimal]$baseCase.NI; EPS = [decimal]$baseCase.NI / $shareCount }
    $incomeGap = $income - [decimal]$baseCase.NI
    $salesGap = $sales - [decimal]$baseCase.Revenue
    $scale = $salesGap * ([decimal]$baseCase.NI / [decimal]$baseCase.Revenue)
    $gaps += [pscustomobject]@{
        Period = $period; RevenueGap = $salesGap; NetIncomeGap = $incomeGap; Scale = $scale
        BasisPlusMargin = $incomeGap - $scale; Basis = 'Unidentified'; Margin = 'Unidentified'
        WeightedRevenueSubtotal = $weightedSales; WeightedIncomeSubtotal = $weightedIncome
    }
}
$consensus | Export-Csv (Join-Path $root '03-refute-consensus.csv') -NoTypeInformation
$gaps | Export-Csv (Join-Path $root '03-refute-gaps.csv') -NoTypeInformation
$consensus | Format-Table -AutoSize
$gaps | Format-List
[pscustomobject]@{
    FY28Q4Revenue = $quarterConsensus[2028][0]; FY28Q4NetIncome = $quarterConsensus[2028][1]
    SumProbability = $sumProbability; WeightedPrinted = $weighted; FairValue = [Math]::Round($weighted,2)
    F1 = [decimal]$weightedValues.AfterTax - [decimal]$weightedValues.Base
    F2 = [decimal]$weightedValues.AfterCycle - [decimal]$weightedValues.AfterTax
    F3 = [decimal]$weightedValues.Final - [decimal]$weightedValues.AfterCycle
} | Format-List
