$ErrorActionPreference = 'Stop'

# USD millions except EPS and value per share. Outside forecast inputs are
# for comparison only. The company forecast comes from the Refute engine.
$marketScreener = [ordered]@{
    Revenue = @{ FY26 = 2414d; FY27 = 2688d; FY28 = 3723d; Q426 = 597.7d; Q427 = 974.9d }
    EBIT = @{ FY26 = -3048d; FY27 = -1904d; FY28 = -1242d; Q426 = -851.7d; Q427 = -317d }
    EBT = @{ FY26 = -2870d; FY27 = -1686d; FY28 = -921.3d; Q426 = -769.8d; Q427 = -299.1d }
    Income = @{ FY26 = -2904d; FY27 = -1679d; FY28 = -1111d; Q426 = -873.3d; Q427 = -304.1d }
}
$decemberShare = [decimal]1 / 3
$preDistressProxy = 'D'
$swsCostOfEquity = [decimal]0.0776
$basicShares = [decimal]404620975 / 1000000
$excessAssetAdjustmentSws = [decimal]0
$coursePriceThousands = [decimal]150

. (Join-Path $PSScriptRoot '05-refute-recompute.ps1') | Out-Null

if (([decimal]121 / (Discount .10 2)) -ne 100) { throw 'Discount check failed.' }
if (([decimal]120 + ([decimal]45 - 30) * $decemberShare) -ne 125) { throw 'Date rebase check failed.' }
$base = AuditAll $approved
$p1 = [ordered]@{}
$p2 = [ordered]@{}
$q428 = [ordered]@{}
foreach ($line in $marketScreener.Keys) {
    $source = $marketScreener[$line]
    $q428[$line] = $source.FY28 * $source.Q427 / $source.FY27
    $p1[$line] = $source.FY27 + $decemberShare * ($source.Q426 - $source.Q427)
    $p2[$line] = $source.FY28 + $decemberShare * ($source.Q427 - $q428[$line])
}

'Consensus bridge inputs (revenue, EBIT, EBT, income) and results'
foreach ($line in $marketScreener.Keys) {
    $source = $marketScreener[$line]
    Row @($line, $source.FY26, $source.FY27, $source.FY28, $source.Q426, $source.Q427)
}
Row (@('Estimated Q4 2028') + @($q428.Values | ForEach-Object { P $_ 3 }))
for ($period = 1; $period -le 2; $period++) {
    $index = $period - 1
    $consensus = @($p1, $p2)[$index]
    $mostLikely = $base.Cases.B.Rows[$index]
    $ongoingSales = [decimal]0
    $ongoingIncome = [decimal]0
    foreach ($id in $inputs.Keys) {
        $item = $base.Cases[$id].Rows[$index]
        $ongoingSales += [decimal]$inputs[$id].Weight * $item.Sales
        $ongoingIncome += [decimal]$inputs[$id].Weight * $item.NI
    }
    $proxy = $base.Cases[$preDistressProxy].Rows[$index]
    $weightedSales = $ongoingSales + $recovery.Weight * $proxy.Sales
    $weightedIncome = $ongoingIncome + $recovery.Weight * $proxy.NI
    $gap = $consensus.Income - $mostLikely.NI
    $outsideNonOperating = $consensus.EBT - $consensus.EBIT
    $reportedNonOperating = -$mostLikely.Interest
    $basis = $outsideNonOperating - $reportedNonOperating
    $scale = ($consensus.Revenue - $mostLikely.Sales) * $mostLikely.NI / $mostLikely.Sales
    $margin = $gap - $basis - $scale
    if ([math]::Abs($gap - ($basis + $scale + $margin)) -gt [decimal]0.00000001) { throw 'Income gap check failed.' }
    Row @($period, 'Consensus', (P $consensus.Revenue 3), (P $consensus.Income 3), (P ($consensus.Income / $shares) 4), (P $consensus.EBIT 3), (P $consensus.EBT 3))
    Row @($period, 'Weighted', (P $weightedSales 3), (P $weightedIncome 3), (P ($weightedIncome / $shares) 4))
    Row @($period, 'A-D probability-weighted contributions', (P $ongoingSales 3), (P $ongoingIncome 3))
    Row @($period, 'B', (P $mostLikely.Sales 3), (P $mostLikely.NI 3), (P ($mostLikely.NI / $shares) 4))
    Row @($period, 'Gap, outside nonoperating, model nonoperating, basis, scale, margin', (P $gap 3), (P $outsideNonOperating 3), (P $reportedNonOperating 3), (P $basis 3), (P $scale 3), (P $margin 3))
    Row @($period, 'Consensus minus B revenue, percentage of B', (P (100 * ($consensus.Revenue / $mostLikely.Sales - 1)) 3))
}

'External intismeran sales in P10 (USD millions) at internal price and courses'
foreach ($id in @('A', 'B')) {
    $courses = [decimal]$inputs[$id].Mel[9] + [decimal]$inputs[$id].Lung[9]
    Row @($id, (P $courses 1), (P ($courses * $coursePriceThousands) 1))
}

function EnterpriseConvention([string]$Id) {
    $case = $base.Cases[$Id]
    $driver = $inputs[$Id]
    $losses = $openingNol
    $credits = $openingCredits
    $present = [decimal]0
    foreach ($annual in $case.Rows) {
        if ($annual.P -gt 7) { $credits = 0 }
        $federal = Federal $annual.EBIT $losses $credits
        $losses = $federal.Loss
        $credits = $federal.Credit
        $otherTax = [math]::Max([decimal]$driver.TaxFloor[$annual.P - 1], $otherTaxRate * $annual.EBIT)
        if ($annual.P -eq 1) { $otherTax = $december.Tax + $janNov.Tax }
        $cashFlow = $annual.EBIT - $federal.Levy - $otherTax - $annual.Investment - $annual.Claim
        $present += $cashFlow / (Discount $rate $annual.P)
    }
    $terminalOperatingIncome = $case.TerminalEbit * (1 - $federalRate) -
        [math]::Max([decimal]$driver.TaxFloor[9] * (1 + $growth), $otherTaxRate * $case.TerminalEbit)
    $terminalOperatingCash = $terminalOperatingIncome - $case.TerminalInvestment
    $terminalDiscount = Discount $rate 10
    $present += $terminalOperatingCash / ($rate - $growth) / $terminalDiscount
    $tailEbit = $case.TerminalEbit
    for ($year = 11; $losses -gt 0 -and $tailEbit -gt 0 -and $year -le 210; $year++) {
        $federal = Federal $tailEbit $losses 0
        $losses = $federal.Loss
        $present += ($tailEbit * $federalRate - $federal.Levy) / (Discount $rate $year)
        $tailEbit *= 1 + $growth
    }
    $openingFinancingDebt = $openingTerm + $openingNotes + $financeLeaseQ3 - $octNov.Lease
    ($present + $excess - $openingFinancingDebt) / $shares
}

'Valuation conventions, diagnostic only'
$enterprise = [decimal]0
$swsRateOnly = [decimal]0
$swsEndCash = [decimal]0
$swsBasic = [decimal]0
$swsWithoutAssetBridge = [decimal]0
foreach ($id in $inputs.Keys) {
    $weight = [decimal]$inputs[$id].Weight
    $enterprise += $weight * [math]::Max([decimal]0, (EnterpriseConvention $id))

    # The Refute engine moves R with the rate. Restore the original reinvestment
    # in this step to isolate only the cost-of-equity convention.
    $discCase = AuditCase $id $swsCostOfEquity $approved
    $termFactor = (Discount $swsCostOfEquity 10) * ($swsCostOfEquity - $growth)
    $rateTerminalCash = $discCase.TermIncome - $base.Cases[$id].TerminalInvestment
    $nonTerminal = $discCase.ForecastPV + $discCase.ShieldPV + $excess
    $swsRateOnly += $weight * [math]::Max([decimal]0, ($nonTerminal + $rateTerminalCash / $termFactor) / $shares)

    # Apply the external last-cash-flow rule to recurring P10 cash. Temporary
    # tax carryforwards keep the finite PV already in nonTerminal above.
    $last = $discCase.Rows[9]
    if ($last.Borrowing -ne 0 -or $last.Claim -ne 0) { throw "P10 financing or claim is nonrecurring in $id." }
    $lastPretax = $last.EBIT - $last.Interest
    $interestTax = InterestForTax $last.EBIT $last.DA $last.Interest 0
    $normalizedFederal = $federalRate * [math]::Max([decimal]0, $lastPretax + $interestTax.Adjustment)
    $normalizedOther = [math]::Max([decimal]$inputs[$id].TaxFloor[9], $otherTaxRate * $lastPretax)
    $recurringCash = $lastPretax - $normalizedFederal - $normalizedOther - $last.Investment
    $terminalFromLast = $recurringCash * (1 + $growth)
    $totalEquity = $nonTerminal + $terminalFromLast / $termFactor
    $swsEndCash += $weight * [math]::Max([decimal]0, $totalEquity / $shares)
    $swsBasic += $weight * [math]::Max([decimal]0, $totalEquity / $basicShares)
    $swsWithoutAssetBridge += $weight * [math]::Max([decimal]0, ($totalEquity - $excess + $excessAssetAdjustmentSws) / $basicShares)
    Row @($id, 'P10 owner cash, normalized P10 owner cash, run P11 recurring cash', (P $last.Cash 2), (P $recurringCash 2), (P $base.Cases[$id].TerminalCash 2))
}
$recoveryValue = $recovery.Weight * $base.Cases.E.Value
$enterprise += $recoveryValue
$swsRateOnly += $recoveryValue
$swsEndCash += $recoveryValue
$swsBasic += $recoveryValue
$swsWithoutAssetBridge += $recoveryValue
Row @('Refute base', (P $base.Weighted 8))
Row @('Morningstar enterprise cash flow and debt', (P $enterprise 6), (P ($enterprise - $base.Weighted) 6))
Row @('Simply Wall St rate alone', (P $swsRateOnly 6), (P ($swsRateOnly - $base.Weighted) 6))
Row @('Simply Wall St terminal from last period', (P $swsEndCash 6), (P ($swsEndCash - $swsRateOnly) 6))
Row @('Simply Wall St basic share count', (P $swsBasic 6), (P ($swsBasic - $swsEndCash) 6))
Row @('Simply Wall St no standalone excess-assets step', (P $swsWithoutAssetBridge 6), (P ($swsWithoutAssetBridge - $swsBasic) 6))

'Confirmed Compare finding changes a prospect description only'
foreach ($id in @('A', 'B')) {
    $minus = AuditCase $id ($rate - [decimal]0.01) $approved
    $plus = AuditCase $id ($rate + [decimal]0.01) $approved
    $noBorrowing = AuditCase $id $rate $approved -NoDraw
    $preFade = AuditCase $id $rate $approved -PreFade
    Row @($id, (P $minus.Value 2), (P $plus.Value 2), (P $noBorrowing.Value 2), (P $preFade.Value 2))
}
