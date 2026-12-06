param([switch]$BaselineOnly)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
. (Join-Path $PSScriptRoot '03-refute-inputs.ps1')

# The model inputs are read as assumptions only. No model schedules, valuation functions,
# precomputed discount factors or balance sheets are loaded.
$baseRate = $auditTreasury + $auditErp
$bookBorrowings = $bookNoteDebt + $bookUnscheduledDebt + $bookAvrideClaims
$initialCash = $bookCash + $stubUnderlyingCfo + $stubAdvances + $stubBorrowing - $stubCapex
$initialPlant = $bookPpeAndIntangibles + $stubCapex - $stubDandA
$initialBorrowings = $bookBorrowings + $stubBorrowing
$initialTrade = [decimal]4.70 + $stubAfterTaxIncome + $stubDandA - $stubUnderlyingCfo
$initialDeferred = $latestDeferred + $stubAdvances
$latestIC = $bookEquity + $bookBorrowings - $bookPricedInvestments - ($bookCash - $minimumCash)
$initialIC = $latestIC + $stubAfterTaxIncome + $stubBorrowing + ($bookCash - $initialCash)
$initialOther = $initialIC - $initialPlant - $initialTrade + $initialDeferred
$borrowRatio = $bookBorrowings / $latestIC
$extraAssets = $initialCash - $minimumCash + $investmentRealizable + $optionProceeds
$tolerance = [decimal]0.000000001

function In-Range([decimal]$Number, [decimal]$Bottom, [decimal]$Top) {
    if ($Number -lt $Bottom) { return $Bottom }
    if ($Number -gt $Top) { return $Top }
    $Number
}

function Cumulative-Depreciation([int]$Age, [decimal]$Life) {
    if ($Age -lt 0) { return [decimal]0 }
    (In-Range ($Age + $placementFirstWeight) 0 $Life) / $Life
}

function Calculate-Outcome($Key, [decimal]$DiscountRate, [bool]$GateReturn, [bool]$ZeroNewBorrow, [bool]$HoldFade) {
    $detail = $cases[$Key]
    $replacement = [System.Collections.Generic.List[decimal]]::new()
    $schedule = [System.Collections.Generic.List[object]]::new()
    $isExit = $detail.ContainsKey('Retire')
    $debts = $initialBorrowings
    $trade = $initialTrade
    $advances = $initialDeferred
    $operatingEquity = $initialIC - $debts
    $fixed = $initialPlant
    $other = $initialOther
    $carryLoss = $openingNol
    $retirementOffset = [decimal]0
    $salesOffset = [decimal]0
    $pv = [decimal]0
    $accrual = [decimal]1
    [decimal]$borrowShare = if ($ZeroNewBorrow) { 0 } else { $borrowRatio }

    for ($t = 0; $t -lt 10; $t++) {
        $committed = $detail.Dedicated[$t]
        $available = $detail.Open[$t]
        $usedOpen = $available * $occupancy[$t]
        $salesDedicated = $committed * $detail.Contract[$t]
        $salesMerchant = $usedOpen * $detail.Merchant[$t]
        $salesTokens = $detail.Tokens[$t] * $inferencePrice[$t]
        $salesCloud = $salesDedicated + $salesMerchant + $salesTokens
        $salesAvride = $detail.AvrideMiles[$t] * $avrideDollarPerMile / [decimal]1000
        $salesTriple = $tripleTenStarts[$t] * $tuition / [decimal]1000
        $sales = $salesCloud + $salesAvride + $salesTriple
        $operatingCashCost = ($committed + $usedOpen) * $effectivePowerCost + ($committed + $available) * $detail.SiteCash
        $operatingCashCost += $salesCloud * ($detail.NetCost + $detail.CorePayroll + [decimal]0.045)
        $operatingCashCost += $salesTokens * $tokenCostShare + $detail.FixedCloud + [decimal]0.29
        $avrideCost = (In-Range ([decimal]0.155 - [decimal]0.009 * $t) 0.077 0.155) + [decimal]0.72 * $salesAvride
        $operatingCashCost += $avrideCost + [decimal]0.017 + [decimal]0.77 * $salesTriple
        $sharePay = [decimal]0.12 + [decimal]0.036 * $salesCloud
        $grossCapex = $detail.BuildGW[$t] * $poweredBuildCost[$t] + $detail.RefreshGW[$t] * $refreshCost[$t]
        $grossCapex += [decimal]0.045 + [decimal]0.19 * $salesAvride
        $replacement.Add($grossCapex)
        $operatingAdditions = $detail.OtherInvestment * (1 + $t * [decimal]0.025)
        $depreciation = $detail.LegacyDA[$t]
        for ($j = 0; $j -le $t; $j++) {
            $age = $t - $j
            $gpuUse = (Cumulative-Depreciation $age $baseGpuLife) - (Cumulative-Depreciation ($age - 1) $baseGpuLife)
            $siteUse = (Cumulative-Depreciation $age $siteLife) - (Cumulative-Depreciation ($age - 1) $siteLife)
            $depreciation += $replacement[$j] * ($gpuCapexShare * $gpuUse + (1 - $gpuCapexShare) * $siteUse)
        }
        [decimal]$assetSale = 0
        [decimal]$impairment = 0
        if ($isExit) {
            $assetSale = $detail.AssetSales[$t]
            $impairment = $detail.Retire[$t]
            $exitFraction = In-Range (($t - 2) / [decimal]5) 0 1
            $operatingCashCost -= $exitFraction * (($committed + $available) * $detail.SiteSavings + $detail.OverheadSavings)
            $operatingCashCost += $impairment * [decimal]0.045
            $minimumDepreciation = ($committed + $usedOpen) * $detail.DAPerSurvivingGw
            $depreciation = [math]::Max($minimumDepreciation, $depreciation - $retirementOffset - $salesOffset)
            $retirementOffset = $retirementOffset * [decimal]0.82 + $impairment / 4
            $salesOffset = $salesOffset * [decimal]0.94 + $assetSale / 8
        }
        $closingTrade = $sales * $tradeNwcRate[$t]
        $closingAdvances = $detail.AdvanceBalance[$t]
        $operatingProfit = $sales - $operatingCashCost - $sharePay - $depreciation
        if ($HoldFade -and $t -ge $preFadeYear) {
            $fadeBase = $schedule[$preFadeYear - 1]
            $relativeScale = $sales / $fadeBase.Revenue
            $operatingProfit = $fadeBase.EBIT * $relativeScale
            $grossCapex = $fadeBase.Capex * $relativeScale
            $depreciation = $fadeBase.DA * $relativeScale
            $closingTrade = $fadeBase.Trade * $relativeScale
            $closingAdvances = $fadeBase.Deferred * $relativeScale
        }
        $interest = $debts * ($initialDebtCost + (In-Range (($t + 1) / [decimal]4) 0 1) * ($detail.Interest - $initialDebtCost))
        $taxableProfit = $operatingProfit - $interest + [decimal]0.20 * $sharePay
        [decimal]$tax = 0
        if ($taxableProfit -gt 0) {
            $deduct = [math]::Min($carryLoss, $taxableProfit * $taxableIncomeOffsetLimit)
            $carryLoss -= $deduct
            $tax = $taxRate * ($taxableProfit - $deduct)
        } else {
            $carryLoss -= $taxableProfit * $lossCreditShare
        }
        $minority = (1 - $avrideParentEconomicShare) * [math]::Max([decimal]0, $salesAvride - $avrideCost)
        $profitToCommon = $operatingProfit - $interest - $tax - $minority
        $workingInvestment = ($closingTrade - $trade) - ($closingAdvances - $advances)
        $investmentBeforeDisposals = $grossCapex - $depreciation + $workingInvestment + $operatingAdditions
        [decimal]$netBorrowed = if ($ZeroNewBorrow) { 0 } else {
            [math]::Max(-$debts, $borrowShare * $investmentBeforeDisposals - $assetSale)
        }
        $fcfe = $profitToCommon + $depreciation - $grossCapex - $workingInvestment - $operatingAdditions + $assetSale + $netBorrowed
        $fixed += $grossCapex - $depreciation - $assetSale - $impairment
        $other += $operatingAdditions
        $trade = $closingTrade
        $advances = $closingAdvances
        $debts += $netBorrowed
        $operatingEquity += $profitToCommon - $impairment - $fcfe
        $assets = $fixed + $other + $trade - $advances
        if ([math]::Abs($assets - $debts - $operatingEquity) -gt $tolerance) { throw "Unbalanced: $Key, period $($t + 1)" }
        $accrual *= 1 + $DiscountRate
        $pv += $fcfe / $accrual
        $schedule.Add([pscustomobject]@{
            Period = $t + 1; Date = $startDate.AddYears($t + 1); Revenue = $sales
            EBIT = $operatingProfit; NI = $profitToCommon; SBC = $sharePay; DA = $depreciation
            Capex = $grossCapex; Trade = $trade; Deferred = $advances; Fixed = $fixed
            IC = $assets; Debt = $debts; Equity = $operatingEquity; WC = $workingInvestment
            NetBorrowed = $netBorrowed; FCFE = $fcfe; Minority = $minority
            Ded = $salesDedicated; Merchant = $salesMerchant; Inference = $salesTokens
        })
    }

    $last = $schedule[9]
    [decimal]$reinvestmentReturn = if ($Key -eq 'A' -and -not $GateReturn) { $peerMoatReturn } else { $DiscountRate }
    $inflator = 1 + $terminalGrowth
    $normalizedEBIT = $last.EBIT * $inflator
    $terminalInterest = $debts * $detail.Interest
    $nonDeductibleSBC = $last.SBC * $inflator * [decimal]0.20
    $unleveredTax = [math]::Max([decimal]0, $normalizedEBIT + $nonDeductibleSBC) * $taxRate
    $leveredTax = [math]::Max([decimal]0, $normalizedEBIT - $terminalInterest + $nonDeductibleSBC) * $taxRate
    $nopat = $normalizedEBIT - $unleveredTax
    $ni = $normalizedEBIT - $terminalInterest - $leveredTax - $last.Minority * $inflator
    $incrementalInvestment = $nopat * $terminalGrowth / $reinvestmentReturn
    $terminalDraw = $borrowShare * $incrementalInvestment
    $terminalFCFE = $ni - $incrementalInvestment + $terminalDraw
    $tv = $terminalFCFE / ($DiscountRate - $terminalGrowth)
    $presentTerminal = $tv / $accrual
    $perShare = ($pv + $presentTerminal + $extraAssets) / $summaryShares
    [pscustomobject]@{
        ID = $Key; Schedule = $schedule.ToArray(); NOPAT = $nopat; R = $reinvestmentReturn; TerminalNI = $ni
        TerminalReinvestment = $incrementalInvestment; TerminalDraw = $terminalDraw; TerminalFCFE = $terminalFCFE
        Terminal = $tv; PVTerminal = $presentTerminal; PVAnnual = $pv
        BeforeFloor = $perShare; Value = [math]::Max([decimal]0, $perShare)
    }
}

function Calculate-Liquidation([decimal]$DiscountRate) {
    $x = $liquidationAssumptions
    $recoverable = $x.Cash + $x.Receivables * $receivableFace + $x.FixedAssets * $initialPlant + $x.Investments + $x.Other
    $liabilities = $x.Secured + $x.NoteFace + $x.OtherDebt + $x.Customer + $x.TradeTax + $x.RejectionAdmin
    [decimal]$discount = 1
    for ($period = 1; $period -le $x.Period; $period++) { $discount *= 1 + $DiscountRate }
    $raw = ($recoverable - $liabilities) / $discount / $summaryShares
    [pscustomobject]@{ BeforeFloor = $raw; Value = [math]::Max([decimal]0, $raw); Recovery = $recoverable; Claims = $liabilities }
}

# Known result, rate, forecast year lengths and SEC-dated arithmetic checks.
$test = [decimal]100 / [decimal]1.10 / [decimal]1.10
if ([decimal]::Round($test, 2) -ne [decimal]82.64) { throw 'Independent discount check failed' }
if ([math]::Abs(($treasuryRate + $riskPremium) - $baseRate) -gt $tolerance) { throw 'Rates did not reconcile' }
$q4Start = [datetime]'2026-10-01'
$fiscal27Start = [datetime]'2027-01-01'
$period1End = $startDate.AddYears(1)
$stubDays = ($fiscal27Start - $startDate).Days - 1
$q4Days = ($fiscal27Start - $q4Start).Days
$firstYrDays = ($period1End - $fiscal27Start).Days + 1
$guideBridge = ($fy26Midpoint - $currentNineMonthSales) * $stubDays / [decimal]$q4Days + $fy27Midpoint * $firstYrDays / [decimal]365
$reportTtm = $fy25Sales - $priorNineMonthSales + $currentNineMonthSales
$reportTtmNI = $fy25Net - $priorNineMonthNet + $currentNineMonthNet
$awsCurrentNOPAT = $benchmarkOperatingIncome * (1 - $taxRate)
$awsIncrementalNOPAT = ($benchmarkOperatingIncome - $benchmarkPriorIncome) * (1 - $taxRate)
'BASE: r {0:P2}, g {1:P2}, shares {2:N9}, current enterprise debt ratio {3:P5}, market date IC {4:N4}, market date financing debt {5:N4}, addback {6:N4}' -f $baseRate,$terminalGrowth,$summaryShares,$borrowRatio,$initialIC,$initialBorrowings,$extraAssets
'OPEN: cash {0:N4}; fixed {1:N4}; trade {2:N4}; advances {3:N4}; other {4:N4}; operating book equity {5:N4}' -f $initialCash,$initialPlant,$initialTrade,$initialDeferred,$initialOther,($initialIC - $initialBorrowings)
'HISTORY: TTM sales {0:N4}; TTM net {1:N4}; Sep quarter sales annualized {2:N4}; cross-calendar guidance using {3} and {4} days is {5:N4}; exact gross exercise receipts {6:N6}' -f $reportTtm,$reportTtmNI,($septemberQuarterSales * 4),$stubDays,$firstYrDays,$guideBridge,($options * $weightedExercise)
'BENCH: AWS average asset return {0:P3}; concurrent asset change {1:P3}; one-year-lag asset change {2:P3}' -f ($awsCurrentNOPAT / (($benchmarkAssets + $benchmarkPriorAssets) / 2)),($awsIncrementalNOPAT / ($benchmarkAssets - $benchmarkPriorAssets)),($awsIncrementalNOPAT / ($benchmarkPriorAssets - $benchmarkSecondPriorAssets))

$sumProbability = $defaultProbability
$outcomeRows = [System.Collections.Generic.List[object]]::new()
[decimal[]]$weightedSales = @(0,0)
[decimal[]]$weightedIncome = @(0,0)
foreach ($key in $cases.Keys) {
    $description = $cases[$key]
    $baseline = Calculate-Outcome $key $baseRate $false $false $false
    $updated = Calculate-Outcome $key $baseRate (-not $BaselineOnly) $false $false
    $sumProbability += $description.P
    $oldRounded = [decimal]::Round($baseline.Value, 2)
    if ($oldRounded -ne $sourceModelValues[$key]) { throw "Baseline failed to reproduce $key" }
    $p5Error = $baseline.Schedule[4].Revenue / $researchSizes[$key][0] - 1
    $p10Error = $baseline.Schedule[9].Revenue / $researchSizes[$key][1] - 1
    if ([math]::Max([math]::Abs($p5Error), [math]::Abs($p10Error)) -gt [decimal]0.25) { throw "Revenue size exception $key" }
    'BASELINE {0} | {1:N5} raw {2:N5} | P1 {3:N5}/{4:N5} | P2 {5:N5}/{6:N5} | P5 {7:N5} {8:P2} | P10 {9:N5} {10:P2}' -f $key,$baseline.Value,$baseline.BeforeFloor,$baseline.Schedule[0].Revenue,$baseline.Schedule[0].NI,$baseline.Schedule[1].Revenue,$baseline.Schedule[1].NI,$baseline.Schedule[4].Revenue,$p5Error,$baseline.Schedule[9].Revenue,$p10Error
    'TERMINAL {0} | R {1:P2} | NOPAT {2:N6} | invest {3:N6} | borrow {4:N6} | NI {5:N6} | owner CF {6:N6} | TV {7:N6} | PVTV {8:N6} | PV explicitly {9:N6} | raw {10:N6}' -f $key,$updated.R,$updated.NOPAT,$updated.TerminalReinvestment,$updated.TerminalDraw,$updated.TerminalNI,$updated.TerminalFCFE,$updated.Terminal,$updated.PVTerminal,$updated.PVAnnual,$updated.BeforeFloor
    'OLD TERMINAL {0} | invest {1:N6} | principal {2:N6} | FCFE {3:N6} | PV TV {4:N6}' -f $key,$baseline.TerminalReinvestment,$baseline.TerminalDraw,$baseline.TerminalFCFE,$baseline.PVTerminal
    $less = Calculate-Outcome $key ($baseRate - [decimal]0.01) (-not $BaselineOnly) $false $false
    $more = Calculate-Outcome $key ($baseRate + [decimal]0.01) (-not $BaselineOnly) $false $false
    $noDraw = Calculate-Outcome $key $baseRate (-not $BaselineOnly) $true $false
    $fade = Calculate-Outcome $key $baseRate (-not $BaselineOnly) $false $true
    'SENS {0} | {1:N8} | {2:N8} | {3:N8} | {4:N8} | closing P10 capex / DA {5:N3}/{6:N3} | P6 margin {7:P3} | P10 margin {8:P3}' -f $key,$less.BeforeFloor,$more.BeforeFloor,$noDraw.BeforeFloor,$fade.BeforeFloor,$updated.Schedule[9].Capex,$updated.Schedule[9].DA,($updated.Schedule[5].EBIT / $updated.Schedule[5].Revenue),($updated.Schedule[9].EBIT / $updated.Schedule[9].Revenue)
    if ($key -eq 'A') {
        'A incremental P6-P10 EBIT margin {0:P3}; P10 inference share {1:P3}; P10 revenue/unit change against first paid cohort {2:P3}' -f (($updated.Schedule[9].EBIT - $updated.Schedule[5].EBIT) / ($updated.Schedule[9].Revenue - $updated.Schedule[5].Revenue)),($updated.Schedule[9].Inference / $updated.Schedule[9].Revenue),($description.Contract[9] / $description.Contract[0] - 1)
    }
    for ($j = 0; $j -le 1; $j++) {
        $weightedSales[$j] += $description.P * $updated.Schedule[$j].Revenue
        $weightedIncome[$j] += $description.P * $updated.Schedule[$j].NI
    }
    $outcomeRows.Add([pscustomobject]@{ Id = $key; Name = $description.Name; P = $description.P; Value = [decimal]::Round($updated.Value, 2) })
}
$insolvency = Calculate-Liquidation $baseRate
'DEFAULT | recoveries {0:N6} | claims {1:N6} | raw {2:N6} | floor {3:N6}' -f $insolvency.Recovery,$insolvency.Claims,$insolvency.BeforeFloor,$insolvency.Value
$outcomeRows.Add([pscustomobject]@{ Id = 'D'; Name = 'Financial Restructuring'; P = $defaultProbability; Value = $insolvency.Value })
if ([math]::Abs($sumProbability - [decimal]1) -gt $tolerance) { throw 'Probability sum failed' }
$checkSum = [decimal]0
foreach ($row in $outcomeRows) {
    if ([string]::IsNullOrWhiteSpace($row.Id) -or [string]::IsNullOrWhiteSpace($row.Name) -or $row.Value -lt 0 -or $row.P -le 0 -or ($row.P % [decimal]0.05 -ne 0)) { throw 'Invalid row' }
    $checkSum += $row.Value * $row.P
}
'WEIGHTED {0:N6}, prints at {1:N2}; probabilities {2:N9}' -f $checkSum,([decimal]::Round($checkSum,2,[MidpointRounding]::AwayFromZero)),$sumProbability
foreach ($j in 0..1) {
    'WEIGHTED OPERATIONS P{0} | SALES {1:N8} | NI {2:N8} | EPS {3:N6}' -f ($j+1),$weightedSales[$j],$weightedIncome[$j],($weightedIncome[$j] / $summaryShares)
}
$jsonRows = foreach ($row in $outcomeRows) {
    $pText = $row.P.ToString('F2', [cultureinfo]::InvariantCulture)
    $valueText = $row.Value.ToString('F2', [cultureinfo]::InvariantCulture)
    $nameText = ConvertTo-Json -InputObject $row.Name -Compress
    '  {"name": ' + $nameText + ', "probability": ' + $pText + ', "fair_value": ' + $valueText + '}'
}
$json = '[' + [Environment]::NewLine + ($jsonRows -join (',' + [Environment]::NewLine)) + [Environment]::NewLine + ']'
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $outcomeRows.Count) { throw 'JSON row count does not match' }
[decimal]$parsedWeighted = 0
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $item = $parsed[$i]
    $row = $outcomeRows[$i]
    if (($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $item.name -ne $row.Name -or [decimal]$item.probability -ne $row.P -or [decimal]$item.fair_value -ne $row.Value) { throw 'JSON fields do not match' }
    $parsedWeighted += [decimal]$item.probability * [decimal]$item.fair_value
}
if ($parsedWeighted -ne $checkSum) { throw 'JSON weighted value does not match' }
$json
