$ErrorActionPreference = 'Stop'

# MarketScreener MRNA Finances, USD millions, observed November 30, 2026 CT.
$consensusFY = [ordered]@{
    '2026' = @{ Revenue = [decimal]2414; NetIncome = [decimal]-2904; EPS = [decimal]-7.292 }
    '2027' = @{ Revenue = [decimal]2688; NetIncome = [decimal]-1679; EPS = [decimal]-4.447 }
    '2028' = @{ Revenue = [decimal]3723; NetIncome = [decimal]-1111; EPS = [decimal]-2.976 }
}
$consensusQ4 = [ordered]@{
    '2026' = @{ Revenue = [decimal]597.7; NetIncome = [decimal]-873.3 }
    '2027' = @{ Revenue = [decimal]974.9; NetIncome = [decimal]-304.1 }
}
# December allocation judgments. Use annual forecasts for the full-year anchors.
$decemberRevenueShare = [decimal]0.20
$decemberIncomeShare = [decimal]1 / [decimal]3
# AMO Research, October 24 report; A.L. Capital Advisory, November 28 snapshot.
$amoBaseRate = [decimal]0.09
$amoRates = @{ A = [decimal]0.08; B = [decimal]0.09; C = [decimal]0.10; D = [decimal]0.10 }
$amoShares = [decimal]399.2
$alRate = [decimal]0.1135
$alExplicitYears = 5
$alGrowth = [decimal]0.025

if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne 100) { throw 'Decimal discount check failed.' }
if ([decimal]60 + [decimal]120 - [decimal]30 -ne 150) { throw 'Calendar splice check failed.' }

# Import the inputs and callable functions from the corrected model.
$compareScriptRoot = $PSScriptRoot
$refuteText = Get-Content -Raw -LiteralPath (Join-Path $compareScriptRoot '04-refute-rebuild.ps1')
$auditStart = $refuteText.IndexOf('$ErrorActionPreference')
$auditEnd = $refuteText.IndexOf('$distressValue = [decimal]0')
if ($auditStart -lt 0 -or $auditEnd -le $auditStart) { throw 'Refute function section not found.' }
$refuteFunctions = $refuteText.Substring($auditStart, $auditEnd - $auditStart).Replace('$PSScriptRoot', '$compareScriptRoot')
. ([scriptblock]::Create($refuteFunctions))

$ids = @('A', 'B', 'C', 'D')
$baseCases = [ordered]@{}
foreach ($id in $ids) {
    $baseCases[$id] = Invoke-AuditCase $id 5 $auditRate
}
$base = Sum-Values @(foreach ($id in $ids) { $checkWeights[$id] * $baseCases[$id].Value })
if ([math]::Abs($base - [decimal]14.89000117) -gt [decimal]0.00000001) { throw 'Refute value failed to reproduce.' }
Write-Output ('Refute weighted USD/share {0:F8}; share count (million) {1:F6}' -f $base, $auditShares)

$dec = [ordered]@{}
foreach ($year in @('2026', '2027', '2028')) {
    $q4 = $consensusQ4[$year]
    if ($year -eq '2028') {
        $q4 = @{
            Revenue = $consensusFY[$year].Revenue * $consensusQ4['2027'].Revenue / $consensusFY['2027'].Revenue
            NetIncome = $consensusFY[$year].NetIncome * $consensusQ4['2027'].NetIncome / $consensusFY['2027'].NetIncome
        }
    }
    $dec[$year] = @{
        Revenue = $q4.Revenue * $decemberRevenueShare
        NetIncome = $q4.NetIncome * $decemberIncomeShare
    }
    $annual = $consensusFY[$year]
    Write-Output ('FY{0} outside revenue|NI|EPS|December revenue|December NI|NI/EPS quotient {1:F4}|{2:F4}|{3:F4}|{4:F4}|{5:F4}|{6:F4}' -f $year, $annual.Revenue, $annual.NetIncome, $annual.EPS, $dec[$year].Revenue, $dec[$year].NetIncome, ($annual.NetIncome / $annual.EPS))
}
Write-Output ('FY26 outside growth on filed FY25 revenue {0:P4}; December using FY26 less YTD rather than outside Q4, revenue|NI {1:F4}|{2:F4}' -f ($consensusFY['2026'].Revenue / [decimal]$actual.FY25[0] - 1), (($consensusFY['2026'].Revenue - [decimal]$actual.Y26[0]) * $decemberRevenueShare), (($consensusFY['2026'].NetIncome - [decimal]$actual.Y26[7]) * $decemberIncomeShare))
Write-Output ('B P3 through P6, net income|EBIT by period')
foreach ($row in $baseCases.B.Rows[2..5]) {
    Write-Output ('P{0}|{1:F4}|{2:F4}' -f $row.P, $row.Earnings, $row.EBIT)
}

for ($i = 0; $i -lt 2; $i++) {
    $priorYear = (2026 + $i).ToString()
    $calendarYear = (2027 + $i).ToString()
    $outsideRevenue = $dec[$priorYear].Revenue + $consensusFY[$calendarYear].Revenue - $dec[$calendarYear].Revenue
    $outsideIncome = $dec[$priorYear].NetIncome + $consensusFY[$calendarYear].NetIncome - $dec[$calendarYear].NetIncome
    $weightedRevenue = Sum-Values @(foreach ($id in $ids) { $checkWeights[$id] * $baseCases[$id].Rows[$i].Revenue })
    $weightedIncome = Sum-Values @(foreach ($id in $ids) { $checkWeights[$id] * $baseCases[$id].Rows[$i].Earnings })
    $b = $baseCases.B.Rows[$i]
    $gap = $outsideIncome - $b.Earnings
    $scale = ($outsideRevenue - $b.Revenue) * ($b.Earnings / $b.Revenue)
    $unallocated = $gap - $scale
    Write-Output ('P{0} series|revenue|NI|EPS' -f ($i + 1))
    Write-Output ('Outside|{0:F4}|{1:F4}|{2:F4}' -f $outsideRevenue, $outsideIncome, ($outsideIncome / $auditShares))
    Write-Output ('Weighted|{0:F4}|{1:F4}|{2:F4}' -f $weightedRevenue, $weightedIncome, ($weightedIncome / $auditShares))
    Write-Output ('B|{0:F4}|{1:F4}|{2:F4}' -f $b.Revenue, $b.Earnings, ($b.Earnings / $auditShares))
    Write-Output ('Gap|scale|combined basis and margin|B rate|B debt interest|B commitment fees {0:F4}|{1:F4}|{2:F4}|{3:P4}|{4:F4}|{5:F4}' -f $gap, $scale, $unallocated, ($b.Earnings / $b.Revenue), $b.Interest, $b.AresFee)
    $altRevenue = $outsideRevenue + ($dec[$priorYear].Revenue - $dec[$calendarYear].Revenue) * (([decimal]1 / 3) / $decemberRevenueShare - 1)
    $altIncome = $consensusFY[$calendarYear].NetIncome + ($consensusFY[$priorYear].NetIncome - $consensusFY[$calendarYear].NetIncome) / [decimal]12
    Write-Output ('Allocation check, even Q4 revenue and even FY NI|{0:F4}|{1:F4}|{2:F4}' -f $altRevenue, $altIncome, ($altIncome / $auditShares))
}

function Get-EnterpriseEquityValue($case, [decimal]$growth, [decimal]$rate) {
    $taxAccount = @{ Federal = $startingFederal; State = [decimal]990; FederalCredit = [decimal]111; StateCredit = [decimal]52 }
    $discount = [decimal]1
    $pv = [decimal]0
    foreach ($row in $case.Rows) {
        $tax = Get-CashTaxes $row.EBIT $row.Revenue $row.P $taxAccount $true
        $netInvestment = $row.Capex + $row.DeltaWC + $row.OtherI - $row.DA
        $discount *= 1 + $rate
        $pv += ($row.EBIT - $tax - $netInvestment) / $discount
    }
    $ebit = $case.Rows[9].EBIT * (1 + $growth)
    $nopat = $ebit * [decimal]0.75
    $investment = $nopat * $growth / $rate
    $tail = Get-NolContinuation $taxAccount.Federal $taxAccount.State $taxAccount.FederalCredit $ebit 0 $growth $rate
    $pv += (($nopat - $investment) / ($rate - $growth) + $tail.Value) / $discount
    return [math]::Max([decimal]0, ($pv + $startingExcess - $startingDebt - [decimal]650 / (1 + $rate)) / $auditShares)
}

function Get-EarningsEquityValue($case, [decimal]$rate, [decimal]$growth, [int]$years, [decimal]$refiRate) {
    $discount = [decimal]1
    $pv = [decimal]0
    for ($i = 0; $i -lt $years; $i++) {
        $discount *= 1 + $rate
        $pv += $case.Rows[$i].Earnings / $discount
    }
    $last = $case.Rows[$years-1]
    $terminalNopat = $last.EBIT * (1 + $growth)
    if ($terminalNopat -gt 0) { $terminalNopat *= [decimal]0.75 }
    $fixedAfterTaxInterest = $last.Debt * $refiRate * [decimal]0.75
    # Keep the present-valued finite tax benefit and the excess assets on their original basis.
    $pv += ($terminalNopat / ($rate - $growth) - $fixedAfterTaxInterest / $rate) / $discount + $case.ShieldPV
    return [math]::Max([decimal]0, ($pv + $startingExcess - [decimal]650 / (1 + $rate)) / $auditShares)
}

$mstarFirm = [decimal]0
$amoBase = [decimal]0
$amoCaseRates = [decimal]0
$alDiscount = [decimal]0
$alEarnings = [decimal]0
$alShortEarnings = [decimal]0
$alGrowthEarnings = [decimal]0
foreach ($id in $ids) {
    $weight = $checkWeights[$id]
    $scenario = $scenarios[$id]
    $atAlRate = Invoke-AuditCase $id 5 $alRate
    $mstarFirm += $weight * (Get-EnterpriseEquityValue $baseCases[$id] $scenario.Growth $auditRate)
    $amoBase += $weight * (Invoke-AuditCase $id 5 $amoBaseRate).Value
    $amoCaseRates += $weight * (Invoke-AuditCase $id 5 $amoRates[$id]).Value
    $alDiscount += $weight * $atAlRate.Value
    $alEarnings += $weight * (Get-EarningsEquityValue $atAlRate $alRate $scenario.Growth 10 $scenario.RefiRate)
    $alShortEarnings += $weight * (Get-EarningsEquityValue $atAlRate $alRate $scenario.Growth $alExplicitYears $scenario.RefiRate)
    $alGrowthEarnings += $weight * (Get-EarningsEquityValue $atAlRate $alRate $alGrowth $alExplicitYears $scenario.RefiRate)
}
$amoCaseRatesAndShares = $amoCaseRates * $auditShares / $amoShares
Write-Output 'Bridge step|level|change from prior step'
Write-Output ('Morningstar FCFF|{0:F8}|{1:F8}' -f $mstarFirm, ($mstarFirm - $base))
Write-Output ('AMO 9 percent|{0:F8}|{1:F8}' -f $amoBase, ($amoBase - $base))
Write-Output ('AMO rate by scenario|{0:F8}|{1:F8}' -f $amoCaseRates, ($amoCaseRates - $amoBase))
Write-Output ('AMO share count|{0:F8}|{1:F8}' -f $amoCaseRatesAndShares, ($amoCaseRatesAndShares - $amoCaseRates))
Write-Output ('AL rate {0:P4}|{1:F8}|{2:F8}' -f $alRate, $alDiscount, ($alDiscount - $base))
Write-Output ('AL earnings flow|{0:F8}|{1:F8}' -f $alEarnings, ($alEarnings - $alDiscount))
Write-Output ('AL five years|{0:F8}|{1:F8}' -f $alShortEarnings, ($alShortEarnings - $alEarnings))
Write-Output ('AL terminal growth|{0:F8}|{1:F8}' -f $alGrowthEarnings, ($alGrowthEarnings - $alShortEarnings))
