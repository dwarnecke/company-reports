param([switch]$Full)

$ErrorActionPreference = 'Stop'

# USD millions unless stated. FY25 10-K and September 2026 10-Q.
$historical = @{
    FY25 = @(1944,-3074,-2822,215,192,483,10,-1873)
    Y26 = @(1847,-2073,-1963,190,146,351,74,-2715)
    Y25 = @(1266,-2217,-1996,148,153,370,10,-2803)
}
# Receivables, prepays, inventory, payables, accruals and deferred revenue.
$reportedCashMovements = @{
    FY23 = @(493,974,747,13,-340,-2060)
    FY24 = @(534,145,83,-69,-385,-439)
    FY25 = @(156,153,-34,-92,-2,41)
    Y26 = @(-1184,-28,-159,-32,35,160)
    Y25 = @(-703,-84,-213,-114,-196,108)
}
$treasuryInput = [decimal]0.0493
$erpInput = [decimal]0.0462
$valuationRate = $treasuryInput + $erpInput
$valuationShares = [decimal]404.620975 + [decimal]24
$valueDate = [datetime]'2026-11-30'
$rateChange = [datetime]'2026-11-09'
$delayedDrawEnd = [datetime]'2029-11-24'
$oldTermEnd = [datetime]'2031-11-24'
$zeroCouponEnd = [datetime]'2032-03-01'
$grossCommitments = [decimal]900
$initialTermRate = [decimal]0.0923 - [decimal]0.0075
$dispositionFlat = [decimal]5
$dispositionRate = [decimal]0.0025
$federalRecent = [decimal]111 - [decimal]98
$stateRecent = ([decimal]208 - [decimal]194) / 4
$creditLastYear = 2045
$epsTolerance = [decimal]0.0000000051

# Publicly printed outcome names, probabilities, and Compare's rounded values.
$published = [ordered]@{
    A = @{ Name = 'Multi-Tumor Oncology'; Probability = [decimal]0.25; Value = [decimal]22.76 }
    B = @{ Name = 'Melanoma Franchise'; Probability = [decimal]0.45; Value = [decimal]13.54 }
    C = @{ Name = 'Contracted Vaccines'; Probability = [decimal]0.20; Value = [decimal]14.41 }
    D = @{ Name = 'Vaccine Retrenchment'; Probability = [decimal]0.07; Value = [decimal]3.23 }
    E = @{ Name = 'Creditor Restructuring'; Probability = [decimal]0.03; Value = [decimal]0.00 }
}
$publishedRefute = @{
    A = @('21.22427583','21.17636561','21.79693730','21.79693730','22.74073778','22.76182984')
    B = @('12.46576787','12.41775218','12.95110246','12.95110246','13.51479452','13.53582639')
    C = @('13.32228086','13.27354953','13.85856480','13.85856480','14.38964520','14.41076763')
    D = @('3.11196937','3.05955651','3.19622400','3.10168394','3.22678164','3.23240438')
}
# Refute's published sequence of weighted results and individual sensitivities.
$publishedWeighted = @('13.79795853','13.75095874','14.27267907','14.26606127','14.87064573','14.89000117')
$publishedSensitivities = @{
    A = @('26.16874071','20.12033367','22.68046361','27.51353850')
    B = @('14.26230059','12.97831220','13.47976166','15.05817245')
    C = @('15.09037885','13.88619517','14.37136594','15.40842310')
    D = @('2.96775782','3.51064200','3.23240438','3.35990922')
}

if ([decimal]121 / ([decimal]1.10 * [decimal]1.10) -ne 100) { throw 'Decimal discount check failed.' }
if ([decimal]80 * [decimal]0.6 + [decimal]12.50 * [decimal]0.4 -ne 53) { throw 'Weighted sum check failed.' }

# Load only static assumptions from Model. There are no calls to Model or Refute valuation functions.
$modelSource = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$driversStart = $modelSource.IndexOf('# Inputs are USD millions')
$driversEnd = $modelSource.IndexOf('function Get-DecimalSum')
if ($driversStart -lt 0 -or $driversEnd -le $driversStart) { throw 'Model driver section not found.' }
. ([scriptblock]::Create($modelSource.Substring($driversStart, $driversEnd - $driversStart)))

function Add-DecimalAmounts($amounts) {
    $result = [decimal]0
    foreach ($amount in $amounts) { $result += [decimal]$amount }
    return $result
}

$trailing = @(for ($i = 0; $i -lt $historical.FY25.Count; $i++) {
    [decimal]$historical.FY25[$i] + [decimal]$historical.Y26[$i] - [decimal]$historical.Y25[$i]
})
$historicalWC = @{}
foreach ($period in $reportedCashMovements.Keys) {
    $historicalWC[$period] = -(Add-DecimalAmounts $reportedCashMovements[$period])
}
$ttmWC = $historicalWC.FY25 + $historicalWC.Y26 - $historicalWC.Y25
$liquidSeptember = Add-DecimalAmounts @(1195,3976,2805)
$financingSeptember = Add-DecimalAmounts @(591,2958,27)
$netWCSeptember = (Add-DecimalAmounts $sepWCAssets) - (Add-DecimalAmounts $sepWCLiabilities)
$otherNet = $otherOperatingAssets - $otherOperatingLiabilities
$investedSeptember = $minimumCash + $netWCSeptember + $sepPpeAndIntangibles + $otherNet
if ($investedSeptember -ne $sepBookEquity + $financingSeptember - $liquidSeptember + $minimumCash) {
    throw 'The independently classified opening balance sheet does not balance.'
}
$fundingRatio = $financingSeptember / $investedSeptember

$q4Sales = [decimal]$historical.FY25[0] * (1 + $fy26Growth) - [decimal]$historical.Y26[0]
if ($q4Sales -ne (Add-DecimalAmounts $q4Rev)) { throw 'Q4 forecast components do not add to the guidance midpoint.' }
$decQuarterExpense = [decimal]1 / 3
$q4Ebit = $q4Sales - $q4Cost - $q4Rd - $q4Sga
$decEbit = $q4Sales * $decQ4SalesShare - $q4Cost * $decQ4CosShare - ($q4Rd + $q4Sga) * $decQuarterExpense
$q4OtherCash = -$q4Interest - $q4Tax + $q4Da + $q4Sbc - $q4Capex - $q4FinLeasePrincipal + $q4ActualCashOnInvestments
$q4Release = $yearEndCashTarget - $liquidSeptember - $q4Ebit - $q4OtherCash
$twoMonths = [decimal]2 / 3
$novemberCash = $liquidSeptember + $q4Ebit - $decEbit + $twoMonths * $q4OtherCash + $octNovWCShare * $q4Release
$novemberWC = $netWCSeptember - $octNovWCShare * $q4Release
$novemberFixed = $sepPpeAndIntangibles + $twoMonths * ($q4Capex - $q4Da)
$novemberLease = $sepFinanceLease - $twoMonths * $q4FinLeasePrincipal
$excessAssets = $novemberCash - $minimumCash
$novemberNol = $startFedNolFY2025 + $usTaxShare * ($ytd26PretaxLoss - $q4Ebit + $decEbit + $twoMonths * ($q4Interest - $q4ActualCashOnInvestments))
$expectedClaim = $adverseLegalPayment * $adverseLegalProbability
$steadyTax = $usTaxShare * ($fedRate + $stateRate) + (1 - $usTaxShare) * $foreignRate

# The amended fee windows include each dated anniversary, except the termination date.
$feeWindows = @(
    @{ From = $rateChange; To = $rateChange.AddYears(1).AddDays(1); Rate = [decimal]0.005 }
    @{ From = $rateChange.AddYears(1).AddDays(1); To = $rateChange.AddYears(2).AddDays(1); Rate = [decimal]0.010 }
    @{ From = $rateChange.AddYears(2).AddDays(1); To = $delayedDrawEnd; Rate = [decimal]0.015 }
)

function Get-OverlapDays($from, $to, $windowStart, $windowEnd) {
    if ($from -lt $windowStart) { $from = $windowStart }
    if ($to -gt $windowEnd) { $to = $windowEnd }
    return [math]::Max(0, ($to - $from).Days)
}

function Get-Taxes([decimal]$taxableProfit, [decimal]$sales, $ledger, [bool]$creditAllowed) {
    $domestic = $taxableProfit * $usTaxShare
    $foreign = [math]::Max([math]::Max($foreignTaxFloorAbsolute, $sales * $foreignTaxFloorRatio), $taxableProfit * (1 - $usTaxShare) * $foreignRate)
    if ($domestic -le 0) {
        $ledger.FederalNol -= $domestic
        return $foreign
    }
    $usedFederal = [math]::Min($ledger.FederalNol, $domestic * $fedNolCap)
    $usedState = [math]::Min($ledger.StateNol, $domestic * $stateNolCap)
    $ledger.FederalNol -= $usedFederal
    $ledger.StateNol -= $usedState
    $federal = ($domestic - $usedFederal) * $fedRate
    $state = ($domestic - $usedState) * $stateRate
    if ($creditAllowed) {
        $federalCredit = [math]::Min($ledger.FederalCredit, $federal * $creditUseFraction)
        $stateCredit = [math]::Min($ledger.StateCredit, $state * $creditUseFraction)
        $ledger.FederalCredit -= $federalCredit
        $ledger.StateCredit -= $stateCredit
        $federal -= $federalCredit
        $state -= $stateCredit
    }
    return $federal + $state + $foreign
}

function Get-TailTaxValue($ledger, [decimal]$ebit11, [decimal]$fixedInterest, [decimal]$growth, [decimal]$rate, [bool]$includeCredit) {
    $tail = [decimal]0
    $discount = [decimal]1
    $ebit = $ebit11
    $year = $valueDate.Year + 10
    $credit = [decimal]0
    if ($includeCredit) { $credit = $ledger.FederalCredit }
    $federalPool = $ledger.FederalNol
    $statePool = $ledger.StateNol
    while ($federalPool -gt 0 -or $statePool -gt 0 -or $credit -gt 0) {
        $year++
        if ($year -gt $valueDate.Year + 1000) { throw 'Tax tail did not converge.' }
        $discount *= 1 + $rate
        $domestic = [math]::Max([decimal]0, ($ebit - $fixedInterest) * $usTaxShare)
        $nFederal = [math]::Min($federalPool, $domestic * $fedNolCap)
        $nState = [math]::Min($statePool, $domestic * $stateNolCap)
        $federalPool -= $nFederal
        $statePool -= $nState
        $remainingFederalTax = ($domestic - $nFederal) * $fedRate
        $offset = [decimal]0
        if ($year -le $creditLastYear) {
            $offset = [math]::Min($remainingFederalTax * $creditUseFraction, $credit)
            $credit -= $offset
        } else {
            $credit = [decimal]0
        }
        $normalDomesticTax = $domestic * ($fedRate + $stateRate)
        $taxWithAttributes = $remainingFederalTax - $offset + ($domestic - $nState) * $stateRate
        $tail += ($normalDomesticTax - $taxWithAttributes) / $discount
        $ebit *= 1 + $growth
    }
    return @{ Value = $tail; Years = $year - $valueDate.Year - 10 }
}

function Get-OperatingRows($scenario, [bool]$holdRatios) {
    $lastWC = $novemberWC
    for ($year = 1; $year -le 10; $year++) {
        $i = $year - 1
        $otherReinvestment = [decimal]$scenario.OtherInv[$i]
        if ($year -eq 1) {
            $calendarSales = @(for ($k = 0; $k -lt 4; $k++) {
                [decimal]$scenario.FY27Doses[$k] * [decimal]$regularVaccinePrice[$k]
            }) + @([decimal]$scenario.FY27Other)
            $components = @(for ($k = 0; $k -lt 5; $k++) {
                [decimal]$q4Rev[$k] * $decQ4SalesShare + $calendarSales[$k] * (1 - [decimal]$dec27SalesFractions[$k])
            })
            $vaccineCosts = $q4Cost * $decQ4CosShare + (Add-DecimalAmounts $calendarSales) * [decimal]$scenario.VaccineCos[$i] * [decimal]0.90
            $patients = [decimal]$scenario.FY27Melanoma * (1 - $dec27OncologyFraction)
            $rdCost = $q4Rd * $decQuarterExpense + [decimal]$scenario.FY27RD * 11 / 12
            $adminCost = $q4Sga * $decQuarterExpense + [decimal]$scenario.FY27SGA * 11 / 12
            $da = $q4Da * $decQuarterExpense + [decimal]$scenario.FY27DA * 11 / 12
            $capex = $q4Capex * $decQuarterExpense + [decimal]$scenario.FY27Capex * 11 / 12
        } else {
            $j = $i - 1
            $unitVolumes = @($scenario.US[$j],$scenario.Contracts[$j],$scenario.OtherCovid[$j],$scenario.NewVaccines[$j])
            $components = @(for ($k = 0; $k -lt 4; $k++) {
                [decimal]$unitVolumes[$k] * [decimal]$scenario.VaccinePrice[$k]
            }) + @([decimal]$scenario.Other[$j])
            $vaccineCosts = (Add-DecimalAmounts $components) * [decimal]$scenario.VaccineCos[$i]
            $patients = [decimal]$scenario.Melanoma[$i] + [decimal]$scenario.OtherCancer[$i]
            $rdCost = [decimal]$scenario.RD[$i]
            $adminCost = [decimal]$scenario.SGA[$i]
            $da = [decimal]$scenario.DA[$i]
            $capex = [decimal]0
            if ($year -lt 10) { $capex = [decimal]$scenario.Capex[$i] }
        }
        $respiratory = Add-DecimalAmounts $components
        $oncology = $patients * [decimal]$scenario.Price[$i] * $oncologyEconomicShare
        $sales = $respiratory + $oncology
        $productSales = $sales - $components[4]
        $ebit = $sales - $vaccineCosts - $oncology * [decimal]$scenario.CancerCos[$i] - $rdCost - $adminCost
        $endingWC = $respiratory * [decimal]$scenario.WC[$i] + $oncology * [decimal]$scenario.CancerWC
        if ($year -eq 10) {
            $g = [decimal]$scenario.Growth
            $nextNopat = (1 + $g) * $ebit * (1 - $steadyTax)
            $nextWorkingInvestment = $endingWC * $g
            $capex = $da + ($nextNopat * $g / $valuationRate - $nextWorkingInvestment) / (1 + $g)
        }
        if ($year -eq $preFade) {
            $held = @{ Margin = $ebit / $sales; Capex = $capex / $sales; DA = $da / $sales; WC = $endingWC / $sales }
        }
        if ($holdRatios -and $year -gt $preFade) {
            $ebit = $sales * $held.Margin
            $capex = $sales * $held.Capex
            $da = $sales * $held.DA
            $endingWC = $sales * $held.WC
        }
        $changeWC = $endingWC - $lastWC
        [pscustomobject]@{
            Period = $year; End = $valueDate.AddYears($year); Revenue = $sales; ProductRevenue = $productSales
            EBIT = $ebit; Capex = $capex; DA = $da; WC = $endingWC; DeltaWC = $changeWC
            OtherInvestment = $otherReinvestment; NetInvestment = $capex - $da + $changeWC + $otherReinvestment
        }
        $lastWC = $endingWC
    }
}

function Get-ReviewValue([string]$id, [int]$refuteLevel, [decimal]$rate, [bool]$noBorrow = $false, [bool]$holdRatios = $false, [bool]$useProductRevenue = $false) {
    $scenario = $scenarios[$id]
    $term = $termPrincipal
    $notes = $notePrincipal
    $lease = $novemberLease
    $unfundedCommitment = $grossCommitments
    $carryingFixed = $novemberFixed
    $operatingEquity = $minimumCash + $novemberWC + $carryingFixed + $otherNet - $term - $notes - $lease
    $taxLedger = @{
        FederalNol = $novemberNol; StateNol = $usableStateNol
        FederalCredit = $availableFedCredits; StateCredit = $availableStateCredits
    }
    $prevDate = $valueDate
    $discount = [decimal]1
    $pv = [decimal]0
    $growth = [decimal]$scenario.Growth
    $refi = [decimal]$scenario.RefiRate
    $rows = foreach ($op in (Get-OperatingRows $scenario $holdRatios)) {
        $p = $op.Period
        $elapsed = [decimal]($op.End - $prevDate).Days
        $fee = [decimal]0
        if ($refuteLevel -ge 1) {
            foreach ($window in $feeWindows) {
                $fee += $unfundedCommitment * $window.Rate * (Get-OverlapDays $prevDate $op.End $window.From $window.To) / 360
            }
        }

        $retireNotes = [decimal]0
        $retireLease = [decimal]0
        if ($p -eq 1) { $retireLease = $lease }
        if ($p -eq 6) { $retireNotes = [decimal]$scenario.NotePaydown }
        if ($refuteLevel -ge 2) {
            $termFixedDays = [decimal](Get-OverlapDays $prevDate $op.End $valueDate $oldTermEnd)
            $noteFixedDays = [decimal](Get-OverlapDays $prevDate $op.End $valueDate $zeroCouponEnd)
            $interest = $term * ($initialTermRate * $termFixedDays / 360 + $refi * ($elapsed - $termFixedDays) / $elapsed)
            $interest += ($notes - $retireNotes) * $refi * ($elapsed - $noteFixedDays) / $elapsed
        } elseif ($p -le 5) {
            $interest = $term * $initialTermRate
        } elseif ($p -eq 6) {
            $interest = $refi * ($term + ($notes - $retireNotes) * $refiNoteFirstYearFraction)
        } else {
            $interest = ($term + $notes) * $refi
        }
        if ($retireLease -gt 0) { $interest += 1 }

        $sweep = [decimal]0
        $thresholdRevenue = $op.Revenue
        if ($useProductRevenue) { $thresholdRevenue = $op.ProductRevenue }
        $sweepThreshold = [math]::Max($dispositionFlat, $thresholdRevenue * $dispositionRate)
        if ($refuteLevel -ge 3 -and $id -eq 'D' -and $op.OtherInvestment -lt 0) {
            $sweep = [math]::Min($term, [math]::Max([decimal]0, -$op.OtherInvestment - $sweepThreshold))
        }
        $draw = [decimal]0
        if (!$noBorrow -and $p -le $lastFullDrawPeriod -and $op.NetInvestment -gt 0) {
            $priorDraw = $grossCommitments - $unfundedCommitment
            $headroom = [math]::Min($unfundedCommitment, [decimal]$scenario.DrawLimit - $priorDraw)
            $draw = [math]::Min($headroom, $fundingRatio * $op.NetInvestment)
        }
        $netBorrow = $draw - $retireLease - $retireNotes - $sweep

        if ($refuteLevel -ge 5 -and $p -eq $creditLastPeriod + 1) {
            $taxLedger.FederalCredit = [math]::Min($federalRecent, $taxLedger.FederalCredit)
            $taxLedger.StateCredit = [math]::Min($stateRecent, $taxLedger.StateCredit)
        }
        $ebt = $op.EBIT - $interest - $fee
        $tax = Get-Taxes $ebt $op.Revenue $taxLedger ($p -le $creditLastPeriod -or $refuteLevel -ge 5)
        $netIncome = $ebt - $tax
        $owners = $netIncome - $op.NetInvestment + $netBorrow
        $term += $draw - $sweep
        $notes -= $retireNotes
        $lease -= $retireLease
        $unfundedCommitment -= $draw
        $carryingFixed += $op.Capex - $op.DA + $op.OtherInvestment
        $operatingEquity += $netIncome - $owners
        $capital = $minimumCash + $op.WC + $carryingFixed + $otherNet
        $debt = $notes + $lease + $term
        if ([math]::Abs($capital - $debt - $operatingEquity) -gt [decimal]0.000001) { throw "Balance sheet mismatch in $id P$p." }
        $discount *= 1 + $rate
        $pv += $owners / $discount
        $prevDate = $op.End
        [pscustomobject]@{
            P = $p; End = $op.End; Revenue = $op.Revenue; ProductRevenue = $op.ProductRevenue; EBIT = $op.EBIT
            Interest = $interest; Fee = $fee; Tax = $tax; NI = $netIncome; Capex = $op.Capex; DA = $op.DA; DeltaWC = $op.DeltaWC
            NetBorrow = $netBorrow; Sweep = $sweep; Threshold = $sweepThreshold; Owner = $owners; PV = $owners / $discount
            Capital = $capital; Equity = $operatingEquity; Debt = $debt
        }
    }

    $last = $rows[-1]
    $nextEbit = $last.EBIT * (1 + $growth)
    $nextNopat = $nextEbit * (1 - $steadyTax)
    $investment = $nextNopat * $growth / $rate
    $interest11 = $last.Debt * $refi
    $interestAfterTax = $interest11 * (1 - $steadyTax)
    $nextOwner = $nextNopat - $interestAfterTax - $investment
    $terminal = $nextOwner / ($rate - $growth)
    if ($refuteLevel -ge 2) {
        $terminal = ($nextNopat - $investment) / ($rate - $growth) - $interestAfterTax / $rate
    }
    $tail = @{ Value = [decimal]0; Years = 0 }
    if ($refuteLevel -ge 4) {
        $tail = Get-TailTaxValue $taxLedger $nextEbit $interest11 $growth $rate ($refuteLevel -ge 5)
    }
    $claimPV = $expectedClaim / (1 + $rate)
    $terminalPV = ($terminal + $tail.Value) / $discount
    $raw = ($pv + $terminalPV + $excessAssets - $claimPV) / $valuationShares
    return [pscustomobject]@{
        Rows = $rows; Value = [math]::Max([decimal]0, $raw); Raw = $raw; YearPV = $pv; TerminalPV = $terminalPV
        Nopat11 = $nextNopat; NetInvestment11 = $investment; Owner11 = $nextOwner; TailPV = $tail.Value / $discount
        TailYears = $tail.Years; Discount10 = $discount
    }
}

$weighted = [decimal[]]::new(6)
$final = [ordered]@{}
$compareValue = @{}
$recomputedByLevel = @{}
$weightsTotal = [decimal]0
foreach ($id in $published.Keys) {
    $prob = $published[$id].Probability
    if ($prob -ne $probabilities[$id] -or $prob -le 0 -or $prob -gt 1) { throw "Invalid probability for $id." }
    $step = [decimal]0.05
    if ($prob -lt [decimal]0.10) { $step = [decimal]0.01 }
    if ($prob % $step -ne 0) { throw "Probability increment violation for $id." }
    $weightsTotal += $prob
}
if ([math]::Abs($weightsTotal - 1) -gt [decimal]0.000000001) { throw 'Probabilities do not sum to one.' }

Write-Output ('TTM revenue|EBIT|NI|D&A|PP&E|SBC|intangibles|CFO|WC {0}|{1}' -f ($trailing -join '|'),$ttmWC)
Write-Output ('WC FY23|FY24|FY25 {0}|{1}|{2}' -f $historicalWC.FY23,$historicalWC.FY24,$historicalWC.FY25)
Write-Output ('Opening rates|shares|L|Q4 sales|WC release|excess assets|WC|fixed|NOL {0}|{1}|{2:F12}|{3:F4}|{4:F4}|{5:F4}|{6:F4}|{7:F4}|{8:F4}' -f $valuationRate,$valuationShares,$fundingRatio,$q4Sales,$q4Release,$excessAssets,$novemberWC,$novemberFixed,$novemberNol)
foreach ($id in @('A','B','C','D')) {
    $recomputedByLevel[$id] = [decimal[]]::new(6)
    for ($level = 0; $level -le 5; $level++) {
        $calc = Get-ReviewValue $id $level $valuationRate
        if ([math]::Abs($calc.Value - [decimal]$publishedRefute[$id][$level]) -gt $epsTolerance) {
            throw "Refute stage $level for $id did not reproduce: $($calc.Value)."
        }
        $recomputedByLevel[$id][$level] = $calc.Value
        $weighted[$level] += $published[$id].Probability * $calc.Value
        if ($level -eq 5) { $compareValue[$id] = $calc.Value }
    }
    $fixed = Get-ReviewValue $id 5 $valuationRate $false $false $true
    $final[$id] = $fixed.Value
    Write-Output ('{0} Refute|Review|P1 rev|P1 owner|PV years|PV terminal|NOPAT11|investment11|OCF11|tail PV|tail years|DF10 {1:F8}|{2:F8}|{3:F4}|{4:F4}|{5:F4}|{6:F4}|{7:F4}|{8:F4}|{9:F4}|{10:F4}|{11}|{12:F8}' -f $id,$compareValue[$id],$fixed.Value,$fixed.Rows[0].Revenue,$fixed.Rows[0].Owner,$fixed.YearPV,$fixed.TerminalPV,$fixed.Nopat11,$fixed.NetInvestment11,$fixed.Owner11,$fixed.TailPV,$fixed.TailYears,$fixed.Discount10)
    $tests = @(
        @{ Rate = $valuationRate - [decimal]0.01; NoBorrow = $false; Hold = $false }
        @{ Rate = $valuationRate + [decimal]0.01; NoBorrow = $false; Hold = $false }
        @{ Rate = $valuationRate; NoBorrow = $true; Hold = $false }
        @{ Rate = $valuationRate; NoBorrow = $false; Hold = $true }
    )
    $sensitivities = @(for ($k = 0; $k -lt $tests.Count; $k++) {
        $t = $tests[$k]
        $before = Get-ReviewValue $id 5 $t.Rate $t.NoBorrow $t.Hold
        if ([math]::Abs($before.Value - [decimal]$publishedSensitivities[$id][$k]) -gt $epsTolerance) {
            throw "Published sensitivity mismatch for $id."
        }
        (Get-ReviewValue $id 5 $t.Rate $t.NoBorrow $t.Hold $true).Value
    })
    Write-Output ('{0} Review sensitivities {1}' -f $id,(($sensitivities | ForEach-Object { $_.ToString('F8',[cultureinfo]::InvariantCulture) }) -join '|'))
    if ($id -eq 'D') {
        $fixed.Rows | Where-Object Sweep -gt 0 | ForEach-Object {
            Write-Output ('D P{0} total|direct products|threshold|prepayment {1:F4}|{2:F4}|{3:F4}|{4:F4}' -f $_.P,$_.Revenue,$_.ProductRevenue,$_.Threshold,$_.Sweep)
        }
    }
    if ($Full) { $fixed.Rows | ConvertTo-Csv -NoTypeInformation | Write-Output }
}

$recoveryAssets = $distress.Cash + $distress.Sites + $distress.ReceivablesAndInventoryNet + $distress.IP
$recoveryClaims = $termPrincipal + $notePrincipal + $distress.PriorityAndProcess + $distress.Litigation
$recoveryDiscount = [decimal]1
for ($p = 1; $p -le $distress.Period; $p++) { $recoveryDiscount *= 1 + $valuationRate }
$recoveryRaw = ($recoveryAssets - $recoveryClaims) / $recoveryDiscount / $valuationShares
$final.E = [math]::Max([decimal]0,$recoveryRaw)
Write-Output ('E assets|claims|raw|value {0}|{1}|{2:F8}|{3:F2}' -f $recoveryAssets,$recoveryClaims,$recoveryRaw,$final.E)
for ($level = 0; $level -le 5; $level++) {
    if ([math]::Abs($weighted[$level] - [decimal]$publishedWeighted[$level]) -gt $epsTolerance) {
        throw "Refute weighted value failed at stage $level."
    }
    $increment = [decimal]0
    if ($level -gt 0) { $increment = $weighted[$level] - $weighted[$level-1] }
    Write-Output ('Refute level {0} weighted {1:F8}; incremental {2:F8}' -f $level,$weighted[$level],$increment)
}

$exactWeighted = [decimal]0
$printedWeighted = [decimal]0
$invariant = [cultureinfo]::InvariantCulture
$parentFolder = Split-Path -Parent $PSScriptRoot
$refuteDocument = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $parentFolder '04-refute.md')
$compareDocument = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $parentFolder '05-compare.md')
$logRows = [regex]::Matches($refuteDocument, '(?m)^\| R([1-5]) \| ([A-D]) \| ([\d.]+) \u2192 ([\d.]+) \| \$([\d.]+) \u2192 \$([\d.]+) \|')
$checkedLogEntries = @{}
foreach ($row in $logRows) {
    $level = [int]$row.Groups[1].Value
    $id = $row.Groups[2].Value
    $prior = $recomputedByLevel[$id][$level-1]
    $after = $recomputedByLevel[$id][$level]
    $expectedProbability = $published[$id].Probability
    $key = "$level-$id"
    if ($checkedLogEntries.ContainsKey($key) -or $prior -eq $after -or
        [decimal]$row.Groups[3].Value -ne $expectedProbability -or
        [decimal]$row.Groups[4].Value -ne $expectedProbability -or
        [math]::Round($prior,2) -ne [decimal]$row.Groups[5].Value -or
        [math]::Round($after,2) -ne [decimal]$row.Groups[6].Value) {
        throw "Refute change log mismatch for R$level on $id."
    }
    $checkedLogEntries[$key] = $true
}
foreach ($id in $recomputedByLevel.Keys) {
    for ($level = 1; $level -le 5; $level++) {
        if ($recomputedByLevel[$id][$level-1] -ne $recomputedByLevel[$id][$level] -and
            !$checkedLogEntries.ContainsKey("$level-$id")) { throw "Missing Refute change log row R$level for $id." }
    }
}
if ($compareDocument -notmatch '(?m)^\| No outside discrepancy adopted \|') { throw 'Compare changes require review.' }
Write-Output ('Verified Refute change log rows {0}; Compare adopted no changes' -f $checkedLogEntries.Count)

$payload = @(foreach ($id in $published.Keys) {
    $prior = $published[$id]
    $rounded = [math]::Round([decimal]$final[$id], 2, [MidpointRounding]::AwayFromZero)
    if ($rounded -ne $prior.Value) { throw "Compare table value differs for $id; update the audited presentation." }
    $publishedRow = '| {0} | {1} | {2} | ${3} |' -f $id,$prior.Name,$prior.Probability.ToString('F2',$invariant),$rounded.ToString('F2',$invariant)
    if (!$refuteDocument.Contains($publishedRow) -or !$compareDocument.Contains($publishedRow)) {
        throw "Printed outcome row missing for $id."
    }
    $exactWeighted += $prior.Probability * $final[$id]
    $printedWeighted += $prior.Probability * $rounded
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f (ConvertTo-Json -InputObject $prior.Name -Compress),$prior.Probability.ToString('F2',$invariant),$rounded.ToString('F2',$invariant)
})
$json = '[' + [Environment]::NewLine + ($payload -join (',' + [Environment]::NewLine)) + [Environment]::NewLine + ']'
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $published.Count) { throw 'Unexpected JSON outcome count.' }
$i = 0
foreach ($id in $published.Keys) {
    $item = $parsed[$i]
    if (($item.PSObject.Properties.Name -join '|') -ne 'name|probability|fair_value' -or
        $item.name -cne $published[$id].Name -or [decimal]$item.probability -ne $published[$id].Probability -or
        [decimal]$item.fair_value -ne $published[$id].Value) { throw "JSON mismatch for $id." }
    $i++
}
if ([math]::Round($exactWeighted,2) -ne [math]::Round($printedWeighted,2)) { throw 'Printed and exact weighted cents disagree.' }
Write-Output ('Review weighted exact|from printed|cent|weight sum|correction {0:F8}|{1:F4}|{2:F2}|{3:F9}|{4:F8}' -f $exactWeighted,$printedWeighted,[math]::Round($printedWeighted,2),$weightsTotal,($exactWeighted - $weighted[5]))
Write-Output $json
