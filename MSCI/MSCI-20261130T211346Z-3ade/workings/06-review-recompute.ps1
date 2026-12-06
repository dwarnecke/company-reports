$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Earlier stages' displayed inputs for the audit, by original valuation and finding.
$published = [ordered]@{
    W1 = @(395.40d, 395.19d, 395.47d, 395.46d, 395.34d)
    W2 = @(471.19d, 471.00d, 471.26d, 471.26d, 471.18d)
    W3 = @(218.19d, 217.86d, 218.17d, 218.16d, 218.07d)
    W4 = @(318.96d, 318.69d, 318.98d, 318.97d, 318.88d)
}
$reportedSensitivities = @{
    W1 = @(470.77d, 340.46d, 374.01d, 386.09d)
    W2 = @(572.87d, 399.40d, 443.21d, 451.92d)
    W3 = @(243.76d, 197.17d, 204.48d, 222.17d)
    W4 = @(376.01d, 276.80d, 299.22d, 303.42d)
}
$reviewWeights = [ordered]@{ W1=0.60d; W2=0.20d; W3=0.10d; W4=0.08d; W5=0.02d }
$reviewNames = [ordered]@{
    W1='Benchmark Continuity'; W2='Total Portfolio Adoption'; W3='Benchmark Mandate Migration'
    W4='Workflow Displacement'; W5='Debt Restructuring'
}
$expectedEffects = @(-0.22d, 0.27d, -0.01d, -0.10d)
$valueDate = [datetime]'2026-11-30'
$discountRate = 0.0493d + 0.0441d
$denominator = 71.7d
$tolerance = 0.000000001d
$auditCult = [Globalization.CultureInfo]::InvariantCulture

# Reuse the transcribed source inputs and driver knots. This audit does not use
# the earlier projection, cash-flow or valuation functions for its arithmetic.
. (Join-Path $PSScriptRoot '04-refute-rebuild.ps1') | Out-Null

function Get-DiscountDivisors([decimal]$discount) {
    $divisors = [decimal[]]::new(11)
    $divisors[0] = 1d
    for ($year = 1; $year -le 10; $year++) {
        $divisors[$year] = $divisors[$year-1]*(1d+$discount)
    }
    return ,$divisors
}

function Get-Cents([decimal]$value) {
    return [math]::Round($value, 2, [MidpointRounding]::AwayFromZero)
}

$decimalCheck = Get-DiscountDivisors 0.10d
if (121d/$decimalCheck[2] -ne 100d) { throw 'Two-period decimal discount test failed.' }

$reviewHistory = @{}
foreach ($inputRow in $history) {
    $reviewHistory[$inputRow.Line] = [decimal]$inputRow.FY25 + [decimal]$inputRow.Nine26 - [decimal]$inputRow.Nine25
}
$reviewWc = $openingCurrentAssets-$openingCurrentLiab
$reviewGrossCapital = $reserve+$reviewWc+$openingLongAssets+$taxLeaseOtherAssets-$otherOpLiab
$reviewFinancingAssets = $currentFinancingFeeAsset+$noncurrentFinancingFeeAsset
$reviewLoanShare = $bookDebt/($reviewGrossCapital-$reviewFinancingAssets)
$reviewFeeRate = $cashFeesFY25/($newNotePrincipalFY25+$revolverCommitment)
$reviewQ4Cfo = $guidance.Cfo-$nineMonths.Cfo
$reviewQ4Da = $guidance.Da-$nineMonths.Da
$reviewQ4Capex = $guidance.Capex-$nineMonths.Capex
$reviewQ4Opex = $guidance.Cost-$nineMonths.Cost
$reviewQ4Interest = $guidance.Expense-$nineMonths.Expense
$reviewQ4Revenue = 0d
foreach ($stream in $q4Sales26) { $reviewQ4Revenue += $stream }
$reviewQ4Ni = ($reviewQ4Revenue-$reviewQ4Opex-$reviewQ4Interest)*(1d-$q4Rate)
$reviewQ4ReleaseBefore = $reviewQ4Cfo-$reviewQ4Ni-$reviewQ4Da-$q4Sbc
$reviewQ4ReleaseAfter = $reviewQ4ReleaseBefore-$feeAmortization/4d
$reviewExcess = $cashSep + 2d/3d*($reviewQ4Cfo-$reviewQ4Capex) - (627.2d-552.3d) - 2.05d*71.5d - $reserve
$reviewWcInvestment = -($reviewHistory.AR+$reviewHistory.Prepaid+$reviewHistory.AP+$reviewHistory.PayComp+
    $reviewHistory.OtherAccrued+$reviewHistory.DeferredSales)
$reviewTtmDa = $reviewHistory.IntangibleAmortization+$reviewHistory.PropertyDepreciation
$reviewTtmCapex = $reviewHistory.PropertyCapex+$reviewHistory.SoftwareCapex
$reviewTtmAcquisitions = $reviewHistory.AcquisitionCash+$reviewHistory.SellerCash
if ($reviewHistory.Revenue -ne 3432.359d -or $reviewHistory.EBIT -ne 1910.167d -or $reviewHistory.Income -ne 1383.705d -or
    $reviewTtmDa -ne 197.885d -or $reviewTtmCapex -ne 160.161d -or $reviewWcInvestment -ne 41.231d -or
    $reviewHistory.CashFlowSBC -ne 126.143d -or $reviewTtmAcquisitions -ne 185.645d) {
    throw 'Trailing amounts did not reproduce.'
}
'TTM revenue {0:F3}; EBIT {1:F3}; income {2:F3}; DA {3:F3}; capex {4:F3}; NWC investment {5:F3}; SBC {6:F3}; acquisitions and seller cash {7:F3}' -f $reviewHistory.Revenue,$reviewHistory.EBIT,$reviewHistory.Income,$reviewTtmDa,$reviewTtmCapex,$reviewWcInvestment,$reviewHistory.CashFlowSBC,$reviewTtmAcquisitions
'Q4 revenue {0:F3}; cash from operations {1:F3}; corrected WC release {2:F3}; corrected opening WC {3:F3}; excess assets {4:F6}; September IC {5:F3}; L {6:P6}; issuance fee rate {7:P6}' -f $reviewQ4Revenue,$reviewQ4Cfo,$reviewQ4ReleaseAfter,($reviewWc-$reviewQ4ReleaseAfter*2d/3d-$currentFinancingFeeAsset),$reviewExcess,($reviewGrossCapital-$reviewFinancingAssets),$reviewLoanShare,$reviewFeeRate

$reviewQ3CashCost = 0d
foreach ($cost in $q3CostMix) { $reviewQ3CashCost += $cost }
$reviewQ4Function = [decimal[]]::new(4)
for ($slot = 0; $slot -lt 4; $slot++) {
    $reviewQ4Function[$slot] = ($reviewQ4Opex-$reviewQ4Da)*$q3CostMix[$slot]/$reviewQ3CashCost-$q4Sbc*$sbcMix[$slot]
}
$salesLines = @('Sub','Vol','OtherSales','Analytics','Climate','Private')
$directRatios = @(0.09d, 0.09d, 0.09d, 0.22d, 0.25d, 0.30d)
$q4UnscaledDirect = 0d
for ($slot = 0; $slot -lt 6; $slot++) { $q4UnscaledDirect += $directRatios[$slot]*$q4Sales26[$slot] }
$reviewDirectFactor = $reviewQ4Function[0]/$q4UnscaledDirect

function New-ReviewOperatingPlan([string]$caseId) {
    $segments = [decimal[]]::new(6)
    $plan = [Collections.Generic.List[object]]::new()
    $steadyGrowth = $terminalGrowth[$caseId]
    $steadyReturn = if ($caseId -eq 'W3') { $discountRate } else { $moatR }
    for ($year = 1; $year -le 10; $year++) {
        $knots = @{}
        foreach ($item in $data) {
            $values = [decimal[]]$item.$caseId.Split(',')
            $value = if ($year -le 4) {
                $values[0]+($year-1)*($values[1]-$values[0])/3d
            } else {
                $values[1]+($year-4)*($values[2]-$values[1])/6d
            }
            $knots[$item.Line] = $value/100d
        }
        if ($caseId -eq 'W3' -and $year -eq 9) { $knots.Sub = -0.04d; $knots.Vol = -0.10d }
        $revenue = 0d
        $fullCalendar = 0d
        $directCostBase = 0d
        for ($channel = 0; $channel -lt 6; $channel++) {
            $growthFactor = 1d+$knots[$salesLines[$channel]]
            if ($channel -eq 1) { $growthFactor *= 1d+$knots.Price }
            if ($year -eq 1) {
                $calendarSales = ($ytdSales26[$channel]+$q4Sales26[$channel])*$growthFactor
                $fullCalendar += $calendarSales
                $seasonShare = ($annualSales[$channel]-$ytdSales25[$channel])/(3d*$annualSales[$channel])
                $segments[$channel] = $q4Sales26[$channel]/3d+$calendarSales*(1d-$seasonShare)
                $directCostBase += $calendarSales*$directRatios[$channel]
            } else {
                $segments[$channel] *= $growthFactor
                $directCostBase += $segments[$channel]*$directRatios[$channel]
            }
            $revenue += $segments[$channel]
        }

        $underlyingSales = $revenue
        $directCost = $directCostBase*$reviewDirectFactor*$knots.Direct*100d
        $costStub = 0d
        $daStub = 0d
        $capexStub = 0d
        $operatingTax = $knots.Taxes
        if ($year -eq 1) {
            $underlyingSales -= $reviewQ4Revenue/3d
            $directCost *= $underlyingSales/$fullCalendar
            foreach ($functionCost in $reviewQ4Function) { $costStub += $functionCost/3d }
            $costStub += $q4Sbc/3d
            $daStub = $reviewQ4Da/3d
            $capexStub = $reviewQ4Capex/3d
            $operatingTax = ($underlyingSales*$knots.Taxes+$reviewQ4Revenue/3d*$q4Rate)/$revenue
        }
        $da = $underlyingSales*$knots.DA+$daStub
        $capex = $underlyingSales*$knots.Capex+$capexStub
        $ebit = $revenue-$directCost-$costStub-$da-$underlyingSales*($knots.Selling+$knots.RD+$knots.GA+$knots.SBC)
        $closingWc = $revenue*$knots.NWC
        $other = $underlyingSales*$knots.OtherInvest
        if ($year -ge 8) {
            $stableOther = $ebit*(1d-$operatingTax)*$steadyGrowth/$steadyReturn - $capex + $da - $closingWc*$steadyGrowth/(1d+$steadyGrowth)
            $other += ($year-7)*($stableOther-$other)/3d
        }
        $plan.Add([pscustomobject]@{ Revenue=$revenue; EBIT=$ebit; DA=$da; Capex=$capex; NWC=$closingWc; Other=$other; Rate=$operatingTax })
    }
    return $plan
}

function Get-ReviewValuation([string]$caseId, [object[]]$plan, [int]$finding, [string]$variant) {
    $usedRate = switch ($variant) { 'Minus' { $discountRate-0.01d } 'Plus' { $discountRate+0.01d } default { $discountRate } }
    $factors = Get-DiscountDivisors $usedRate
    $debtFace = $principal
    $longAssets = $openingLongAssets+($reviewQ4Capex-$reviewQ4Da)*2d/3d
    $otherAssets = $taxLeaseOtherAssets
    $openingWc = $reviewWc-$reviewQ4ReleaseBefore*2d/3d
    $capital = $reviewGrossCapital
    $deductAmortizationFromNi = $finding -lt 2
    if (!$deductAmortizationFromNi) { $openingWc += $feeAmortization/6d }
    if ($finding -ge 3) {
        $openingWc -= $currentFinancingFeeAsset
        $otherAssets -= $noncurrentFinancingFeeAsset
        $capital -= $reviewFinancingAssets
    }
    $borrowShare = $bookDebt/$capital
    $sellerClaims = $sellerCurrent+$sellerLong
    $equity = $reserve+$openingWc+$longAssets+$otherAssets-$otherOpLiab-$debtFace-$sellerClaims
    $discountedOwner = 0d
    $annual = [Collections.Generic.List[object]]::new()
    for ($year = 1; $year -le 10; $year++) {
        $begin = $valueDate.AddYears($year-1)
        $end = $valueDate.AddYears($year)
        $p = $plan[$year-1]
        $ebit = $p.EBIT
        $da = $p.DA
        $capex = $p.Capex
        $endWc = $p.NWC
        if ($variant -eq 'Hold' -and $year -gt 4) {
            $scale = $p.Revenue/$plan[3].Revenue
            $ebit = $plan[3].EBIT*$scale
            $da = $plan[3].DA*$scale
            $capex = $plan[3].Capex*$scale
            $endWc = $plan[3].NWC*$scale
        }
        $variableRate = if ($year -eq 1) { $revolverCoupon } else { $refinancingCoupon[$caseId] }
        $fixedInterest = 0d
        $fixedExposure = 0d
        $grossMaturity = 0d
        foreach ($note in $fixedNotes) {
            $due = [datetime]$note.Maturity
            if ($due -le $begin) { continue }
            $face = [decimal]$note.Amount
            $fixedAmount = $face
            if ($due -le $end) {
                $grossMaturity += $face
                if ($finding -ge 1) { $fixedAmount *= [decimal]($due-$begin).Days/[decimal]($end-$begin).Days }
            }
            $fixedExposure += $fixedAmount
            $fixedInterest += $fixedAmount*[decimal]$note.Coupon
        }
        $couponCash = $fixedInterest+($debtFace-$fixedExposure)*$variableRate
        $drawn = [math]::Max(0d, $debtFace-($principal-$revolverDrawn))
        $undrawnFee = if ($finding -ge 4) { [math]::Max(0d,$revolverCommitment-$drawn)*$commitmentRate } else { 0d }
        $feeCash = 0d
        if (!$deductAmortizationFromNi) {
            if ($year -in @(4,9)) { $grossMaturity += $revolverCommitment }
            $feeCash = $reviewFeeRate*$grossMaturity
        }
        $taxCredit = if ($year -le 5) { $annualTaxAttr[$caseId] } else { 0d }
        $incomeTax = ($ebit-$couponCash-$undrawnFee-$feeAmortization)*$p.Rate-$taxCredit
        $ni = $ebit-$couponCash-$undrawnFee-$incomeTax
        if ($deductAmortizationFromNi) { $ni -= $feeAmortization }
        $investment = $capex-$da+$p.Other+$endWc-$openingWc
        $sellerCash = switch ($year) { 1 { $sellerCurrent } 2 { $sellerLong } default { 0d } }
        $bankCash = 0d
        if ($variant -ne 'NoBorrow') {
            $newDebtCeiling = [math]::Min($principal+$revolverCommitment-$revolverDrawn,$covenant*($ebit+$da))
            $bankCash = [math]::Min($borrowShare*$investment,$newDebtCeiling-$debtFace)
        }
        $ownerCash = $ni-$investment+$bankCash-$sellerCash-$feeCash
        $discountedOwner += $ownerCash/$factors[$year]
        $equity += $ni-$taxCredit-$feeCash-$ownerCash
        $longAssets += $capex-$da+$p.Other
        $otherAssets -= $taxCredit
        $debtFace += $bankCash
        $sellerClaims -= $sellerCash
        $openingWc = $endWc
        $netAssets = $reserve+$longAssets+$otherAssets+$endWc-$otherOpLiab
        $balanceGap = $netAssets-$debtFace-$sellerClaims-$equity
        if ([math]::Abs($balanceGap) -gt $tolerance) { throw "Unbalanced sheet in $caseId year $year." }
        $annual.Add([pscustomobject]@{ End=$end; Revenue=$p.Revenue; EBIT=$ebit; DA=$da; NI=$ni; Owner=$ownerCash; CashFee=$feeCash; CommitmentFee=$undrawnFee })
    }

    $growthForTerminal = $terminalGrowth[$caseId]
    $returnForTerminal = if ($caseId -eq 'W3') { $usedRate } else { $moatR }
    $last = $annual[9]
    $terminalTaxRate = $plan[9].Rate
    $year11Nopat = $last.EBIT*(1d+$growthForTerminal)*(1d-$terminalTaxRate)
    $year11Investment = $growthForTerminal*$year11Nopat/$returnForTerminal
    $year11Borrowing = 0d
    if ($variant -ne 'NoBorrow') {
        $supportedDebt = [math]::Min($debtFace,$covenant*($last.EBIT+$last.DA))
        $year11Borrowing = [math]::Min($year11Investment*$borrowShare,$growthForTerminal*$supportedDebt)
    }
    $terminalDrawn = [math]::Max(0d,$debtFace-($principal-$revolverDrawn))
    $terminalCommitment = if ($finding -ge 4) { [math]::Max(0d,$revolverCommitment-$terminalDrawn)*$commitmentRate } else { 0d }
    $year11Ni = $year11Nopat-($debtFace*$refinancingCoupon[$caseId]+$terminalCommitment)*(1d-$terminalTaxRate)
    $year11CashFee = 0d
    if ($deductAmortizationFromNi) {
        $year11Ni -= $feeAmortization*(1d-$terminalTaxRate)
    } else {
        $year11Ni += $feeAmortization*$terminalTaxRate
        $year11CashFee = $reviewFeeRate*(($debtFace-$terminalDrawn)/$replacementNoteYears+$revolverCommitment/$commitmentRolloverYears+$year11Borrowing)
    }
    $year11Owner = $year11Ni-$year11Investment+$year11Borrowing-$year11CashFee
    $terminalValue = $year11Owner/($usedRate-$growthForTerminal)
    $discountedTerminal = $terminalValue/$factors[10]
    return [pscustomobject]@{
        Value=[math]::Max(0d,($discountedOwner+$discountedTerminal+$reviewExcess)/$denominator)
        Annual=$annual; ExplicitPV=$discountedOwner; TerminalValue=$terminalValue; TerminalPV=$discountedTerminal
        TerminalNopat=$year11Nopat; TerminalInvestment=$year11Investment; TerminalOwner=$year11Owner; Year10Divisor=$factors[10]
    }
}

function Get-ReviewedRecovery([decimal]$rateForRecovery, [decimal]$sellerAtRecovery) {
    $indexRevenue = 0d
    for ($item = 0; $item -lt 3; $item++) { $indexRevenue += $annualSales[$item]+$ytdSales26[$item]-$ytdSales25[$item] }
    $retainedSales = 0.60d*$indexRevenue+0.75d*($reviewHistory.Revenue-$indexRevenue)
    $availableCash = $retainedSales*0.26d*(1d-0.21d)
    $firmValue = $availableCash/$rateForRecovery
    $waterfall = $firmValue-175d-$principal-$sellerAtRecovery
    $factors = Get-DiscountDivisors $rateForRecovery
    return [pscustomobject]@{ Sales=$retainedSales; Cash=$availableCash; EV=$firmValue; Waterfall=$waterfall; Value=$waterfall/$factors[4]/$denominator }
}

$caseRuns = @{}
$signedWeights = [decimal[]]::new(5)
'ID|Original|R1|R2|R3|R4|P1 owner cash|P11 net investment|P11 owner cash|Explicit PV|Terminal value|Terminal PV'
foreach ($caseId in $published.Keys) {
    $plan = @(New-ReviewOperatingPlan $caseId)
    $priceHistory = [decimal[]]::new(5)
    $caseRuns[$caseId] = @{}
    for ($finding = 0; $finding -le 4; $finding++) {
        $valuation = Get-ReviewValuation $caseId $plan $finding 'Base'
        $priceHistory[$finding] = $valuation.Value
        $signedWeights[$finding] += $valuation.Value*$reviewWeights[$caseId]
        if ((Get-Cents $valuation.Value) -ne $published[$caseId][$finding]) { throw "Earlier stage display mismatch, $caseId step $finding." }
    }
    $caseRuns[$caseId].Base = $valuation
    '{0}|{1:F6}|{2:F6}|{3:F6}|{4:F6}|{5:F6}|{6:F4}|{7:F4}|{8:F4}|{9:F4}|{10:F4}|{11:F4}' -f $caseId,$priceHistory[0],$priceHistory[1],$priceHistory[2],$priceHistory[3],$priceHistory[4],$valuation.Annual[0].Owner,$valuation.TerminalInvestment,$valuation.TerminalOwner,$valuation.ExplicitPV,$valuation.TerminalValue,$valuation.TerminalPV
    $variants = @('Minus','Plus','NoBorrow','Hold')
    for ($i = 0; $i -lt $variants.Count; $i++) {
        $v = Get-ReviewValuation $caseId $plan 4 $variants[$i]
        $caseRuns[$caseId][$variants[$i]] = $v.Value
        if ((Get-Cents $v.Value) -ne $reportedSensitivities[$caseId][$i]) { throw "Sensitivity mismatch, $caseId $($variants[$i])." }
    }
    if ($caseId -eq 'W2') {
        'W2 sensitivities {0:F2}, {1:F2}, {2:F2}, {3:F2}' -f $caseRuns.W2.Minus,$caseRuns.W2.Plus,$caseRuns.W2.NoBorrow,$caseRuns.W2.Hold
    }
}

for ($step = 1; $step -le 4; $step++) {
    $weightedEffect = $signedWeights[$step]-$signedWeights[$step-1]
    if ((Get-Cents $weightedEffect) -ne $expectedEffects[$step-1]) { throw "Weighted effect mismatch in R$step." }
    'R{0} weighted effect {1:+0.000000;-0.000000;0.000000}' -f $step,$weightedEffect
}
$priorRecovery = Get-ReviewedRecovery $discountRate ($sellerCurrent+$sellerLong)
$finalRecovery = Get-ReviewedRecovery $discountRate 0d
$lessRecovery = Get-ReviewedRecovery ($discountRate-0.01d) 0d
$moreRecovery = Get-ReviewedRecovery ($discountRate+0.01d) 0d
if ((Get-Cents $priorRecovery.Value) -ne -19.31d -or (Get-Cents $finalRecovery.Value) -ne -18.93d -or
    $lessRecovery.Value -gt 0d -or $moreRecovery.Value -gt 0d) { throw 'W5 recovery did not reconcile.' }
'W5 retained revenue {0:F4}; after-tax cash {1:F4}; firm value {2:F4}; residual {3:F4}; original and corrected raw value {4:F6}/{5:F6}; raw rate sensitivities {6:F6}/{7:F6}' -f $finalRecovery.Sales,$finalRecovery.Cash,$finalRecovery.EV,$finalRecovery.Waterfall,$priorRecovery.Value,$finalRecovery.Value,$lessRecovery.Value,$moreRecovery.Value

$weightSum = 0d
$tableValue = 0d
$outcomes = [Collections.Generic.List[object]]::new()
$jsonRows = [Collections.Generic.List[string]]::new()
foreach ($caseId in $reviewNames.Keys) {
    $weight = $reviewWeights[$caseId]
    $stepSize = if ($weight -lt 0.10d) { 0.01d } else { 0.05d }
    if ($weight -le 0d -or $weight % $stepSize -ne 0d) { throw "Invalid weigh-stage probability for $caseId." }
    $weightSum += $weight
    $shareValue = if ($caseId -eq 'W5') { [math]::Max(0d,$finalRecovery.Value) } else { Get-Cents $caseRuns[$caseId].Base.Value }
    $tableValue += $weight*$shareValue
    $entry = [pscustomobject][ordered]@{name=$reviewNames[$caseId]; probability=$weight; fair_value=$shareValue }
    $outcomes.Add($entry)
    $jsonRows.Add(('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f (ConvertTo-Json -InputObject $entry.name -Compress),$weight.ToString('0.00',$auditCult),$shareValue.ToString('0.00',$auditCult)))
}

$tablePattern = '(?m)^\|\s*(W[1-5])\s*\|\s*([^|]+?)\s*\|\s*(\d+\.\d+)\s*\|\s*\$([\d.]+)\s*\|\s*$'
$priorStage = Split-Path $PSScriptRoot -Parent
$weighText = Get-Content -LiteralPath (Join-Path $priorStage '02-weigh.md') -Raw -Encoding UTF8
$weighOutcomePattern = '(?m)^\|\s*(W[1-5])\s*\|\s*([^|]+?)\s*\|[^|\r\n]+\|\s*\*\*([\d.]+)\*\*\s*\|'
$weighRows = [regex]::Matches($weighText,$weighOutcomePattern)
if ($weighRows.Count -ne $outcomes.Count) { throw 'Unexpected number of weighed outcomes.' }
foreach ($match in $weighRows) {
    $caseId = $match.Groups[1].Value
    if ($reviewNames[$caseId] -cne $match.Groups[2].Value -or $reviewWeights[$caseId] -ne [decimal]$match.Groups[3].Value) {
        throw "The name or weight of $caseId differs from the weigh-stage record." 
    }
}
foreach ($doc in @('04-refute.md','05-compare.md')) {
    $contents = Get-Content -LiteralPath (Join-Path $priorStage $doc) -Raw -Encoding UTF8
    $foundRows = [regex]::Matches($contents,$tablePattern)
    if ($foundRows.Count -ne $outcomes.Count) { throw "Unexpected outcome row count in $doc." }
    foreach ($match in $foundRows) {
        $caseId = $match.Groups[1].Value
        $row = $outcomes[([int]$caseId.Substring(1))-1]
        if ($row.name -cne $match.Groups[2].Value -or $row.probability -ne [decimal]$match.Groups[3].Value -or
            $row.fair_value -ne [decimal]$match.Groups[4].Value) { throw "Printed table mismatch for $caseId in $doc." }
    }
    if ($doc -eq '05-compare.md' -and $contents -notmatch '\| C4 \| W2 \| 0\.20.*0\.20 \| \$471\.18.*\$471\.18 \|') {
        throw 'The C4 adoption does not reconcile with its change log.'
    }
    if ($doc -eq '04-refute.md') {
        foreach ($caseId in $published.Keys) {
            for ($finding = 1; $finding -le 4; $finding++) {
                $before = [regex]::Escape('$'+$published[$caseId][$finding-1].ToString('F2',$auditCult))
                $after = [regex]::Escape('$'+$published[$caseId][$finding].ToString('F2',$auditCult))
                $formattedWeight = [regex]::Escape($reviewWeights[$caseId].ToString('0.00',$auditCult))
                if ($contents -notmatch "\| R$finding \| $caseId \| $formattedWeight[^|]+$formattedWeight \| $before[^|]+$after") { throw "Missing or mismatched change log for $caseId in R$finding." }
            }
        }
        if ($contents -notmatch '\| R5 \| W5 \| 0\.02.*0\.02 \| \$0\.00.*\$0\.00.*19\.31.*18\.93') { throw 'The R5 recovery does not reconcile with its change log.' }
    }
}

$json = "[`n"+($jsonRows -join ",`n")+"`n]"
$roundTrip = ConvertFrom-Json -InputObject $json
if ($roundTrip.Count -ne $outcomes.Count -or [math]::Abs($weightSum-1d) -gt $tolerance -or
    (Get-Cents $tableValue) -ne 378.76d -or (Get-Cents $signedWeights[4]) -ne (Get-Cents $tableValue)) {
    throw "Outcome JSON, probability total or cent reconciliation failed. JSON rows $($roundTrip.Count), weights $weightSum, printed weighted value $tableValue, full precision $($signedWeights[4])."
}
for ($i = 0; $i -lt $outcomes.Count; $i++) {
    $actual = $roundTrip[$i]
    $expectedRow = $outcomes[$i]
    if (($actual.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $actual.name -cne $expectedRow.name -or [decimal]$actual.probability -ne $expectedRow.probability -or
        [decimal]$actual.fair_value -ne $expectedRow.fair_value) { throw "Outcome JSON entry $i does not match the table." }
}
'Weights {0:F10}; printed-value weighted result {1:F6}; unrounded weighted result {2:F6}; year 10 discount divisor {3:F9}' -f $weightSum,$tableValue,$signedWeights[4],$caseRuns.W1.Base.Year10Divisor
$json
