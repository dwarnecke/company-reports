param([switch]$Annual)

$ErrorActionPreference = 'Stop'

# Filed balance and share inputs, with the Stage 03 forecast conventions.
$riskFree = [decimal]0.0506
$riskPremium = [decimal]0.0462
$baseRate = $riskFree + $riskPremium
$totalEquitySep = [decimal]2919.836
$availableCashSep = [decimal]1936.114
$licenseDebtSep = [decimal]4.607 + [decimal]55.345 + [decimal]3.974
$openingReserve = [decimal]100
$operatingCashRate = [decimal]0.02
$septExcessCash = $availableCashSep - $openingReserve
$debtFraction = $licenseDebtSep / ($totalEquitySep + $licenseDebtSep - $septExcessCash)
$dilutedShares = ([decimal]45555575 + 220260482 - 2369528 + 189452 + 5584728 + 122791) / 1000000
$octNovCashUse = ([decimal]229.912 - [decimal]129.085 + [decimal]64.705 - [decimal]39.177) * 2 / 3
$excessAssets = $septExcessCash - $octNovCashUse
$openingProducts = [decimal]162.598 + [decimal]101.027 +
    ([decimal]64.705 - [decimal]39.177 - [decimal]27.868 + [decimal]18.460) * 2 / 3
$operatingFixed = [decimal]771.506 + [decimal]30.171 - [decimal]31.995
$openingTrade = ([decimal]3.254 + [decimal]0.336 + [decimal]8.057 + [decimal]39.894 + [decimal]20.373 + [decimal]11.546) -
    ([decimal]19.478 + [decimal]60.475 + [decimal]0.605 - [decimal]2.858 - [decimal]4.607 - [decimal]3.974)
$taxShare = [decimal[]]@(.75, .25)
$taxRate = [decimal[]]@(.24, .25)
$taxLossUse = [decimal[]]@(.80, .50)
$taxLossShare = [decimal[]]@(.156, 1)
$openingTaxLoss = [decimal[]]@(0, 200)
# UK statutory accounts Note 10 and the December 1 ECB cross, USD per GBP.
$dollarsPerPound = [decimal]1.0907 / [decimal]0.83543
$ukDisclosedLosses = [decimal]165.838 * $dollarsPerPound
$ukDeductionsAllowance = [decimal]5 * $dollarsPerPound
$cashTaxMinimum = [decimal]0.45
$debtCoupon = [decimal]0.09
$effectiveStatutory = $taxShare[0] * $taxRate[0] + $taxShare[1] * $taxRate[1]
$baseProtectedReturn = [decimal]0.14
$weights = [ordered]@{ R = [decimal]0.45; C = [decimal]0.20; U = [decimal]0.15; P = [decimal]0.10; F = [decimal]0.10 }
$perpetualGrowth = @{ R = [decimal]0.03; C = [decimal]0.035; U = [decimal]0.04; P = [decimal]0.025 }
$preFadeYear = @{ R = 8; C = 8; U = 17; P = 8 }
$weighYear5 = @{ R = 120; C = 300; U = 600; P = 60 }
$weighYear10 = @{ R = 200; C = 1200; U = 3600; P = 100 }
$reportedRaw = @{ R = [decimal]2.6306695058729466320152023658; C = [decimal]-1.9848161349131006792521804773
    U = [decimal]16.321834360328790801933083899; P = [decimal]3.2766419017928242886011641851 }
$initialDelivery = [decimal]18
$marketFY27 = [decimal[]]@(56, 3)
$fiscalQ4 = ([decimal]31 + [decimal]34) / 2 - [decimal]22.285
$decemberSoftware = [decimal]0.35

$divisor = [decimal]1
foreach ($n in 1..2) { $divisor *= [decimal]1.25 }
if ([decimal]100 / $divisor -ne [decimal]64) { throw 'Discount control failed.' }
$sumWeights = [decimal]0
foreach ($amount in $weights.Values) { $sumWeights += $amount }
if ($sumWeights -ne 1) { throw 'Probability total differs from one.' }

# Read only the stated case inputs. No Stage 03 schedule or executable logic is read or run.
$statedInputFile = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$paths = @{}
$case = ''
foreach ($line in Get-Content -LiteralPath $statedInputFile) {
    if ($line -match "^\s{4}([RCUP]) = @\{.*Rows = @'$" ) {
        $case = $Matches[1]
        $paths[$case] = [System.Collections.Generic.List[object]]::new()
    } elseif ($case -and $line.StartsWith("'@")) {
        $case = ''
    } elseif ($case) {
        $fields = [decimal[]]($line.Trim() -split '\s+')
        if ($fields.Count -ne 18) { throw "Unrecognized drivers for $case." }
        $paths[$case].Add($fields)
    }
}

function Settle-Tax {
    param([decimal]$OperatingIncome, [decimal]$Interest, [decimal[]]$Loss, [decimal]$UkAllowance)
    $base = [decimal[]]@(($OperatingIncome * $taxShare[0] - $Interest), ($OperatingIncome * $taxShare[1]))
    $tax = [decimal]0
    $noShieldTax = [decimal]0
    foreach ($j in 0..1) {
        if ($base[$j] -ge 0) {
            $profitsExemptFromTheLimit = [decimal]0
            if ($j -eq 1) { $profitsExemptFromTheLimit = [math]::Min($UkAllowance, $base[$j]) }
            $maximumDeduction = $profitsExemptFromTheLimit + ($base[$j] - $profitsExemptFromTheLimit) * $taxLossUse[$j]
            $usedLoss = [math]::Min($Loss[$j], $maximumDeduction)
            $tax += $taxRate[$j] * ($base[$j] - $usedLoss)
            $noShieldTax += $taxRate[$j] * $base[$j]
            $Loss[$j] -= $usedLoss
        } else {
            $Loss[$j] -= $base[$j] * $taxLossShare[$j]
        }
    }
    $cashTax = [math]::Max($cashTaxMinimum, $tax)
    [pscustomobject]@{ CashTax = $cashTax; Relief = [math]::Max($cashTaxMinimum, $noShieldTax) - $cashTax }
}

function Run-IndependentCase {
    param([string]$Id, [decimal]$DiscountRate, [decimal]$BorrowingShare,
        [switch]$CorrectReserve, [switch]$CorrectMoat, [switch]$CorrectTax, [switch]$Freeze)

    $g = $perpetualGrowth[$Id]
    $termReturn = $DiscountRate
    $baseReturn = $baseRate
    if ($Id -eq 'U' -and -not $CorrectMoat) {
        $termReturn = $baseProtectedReturn
        $baseReturn = $baseProtectedReturn
    }
    $count = $paths[$Id].Count + 1
    if (($Id -eq 'U' -and $count -ne 20) -or ($Id -ne 'U' -and $count -ne 10)) { throw "Incorrect length for $Id." }
    $taxLoss = $openingTaxLoss.Clone()
    $ukAllowance = [decimal]0
    if ($CorrectTax) {
        $ukAllowance = $ukDeductionsAllowance
        $taxLoss[1] = $ukDisclosedLosses
    }
    $oldDebt = $licenseDebtSep
    $netPlant = $openingProducts
    $priorWorking = $openingTrade + $openingReserve
    $book = $netPlant + $operatingFixed + $priorWorking - $oldDebt
    $pv = [decimal]0
    $factor = [decimal]1
    $rows = [System.Collections.Generic.List[object]]::new()
    $funded = [decimal]0
    $peak = [decimal]0

    for ($year = 1; $year -le $count; $year++) {
        if ($year -eq 1) {
            $a = $fiscalQ4 / 3 - $decemberSoftware + $marketFY27[0] * 11 / 12
            $h = $initialDelivery
            $s = $decemberSoftware + $marketFY27[1] * 11 / 12
            $gross = [decimal]0.36 * $a + [decimal]0.30 * $h + [decimal]0.65 * $s
            $rd = ([decimal]102 * 4 + [decimal]435 * 11) / 12
            $sales = ([decimal]16 * 4 + [decimal]66 * 11) / 12
            $ga = ([decimal]22 * 4 + [decimal]88 * 11) / 12
            $da = ([decimal]9.75 * 4 + [decimal]43 * 11) / 12
            $capex = ([decimal]28 * 4 + [decimal]118 * 11) / 12
            $coreRatio = [decimal]0.15
            $other = ([decimal]0.4 * 4 + [decimal]1.6 * 11) / 12
            $lease = [decimal]5.773
            $retirement = [decimal]0
        } else {
            $p = $paths[$Id][$year - 2]
            $a = $p[0] * $p[1]; $h = $p[2] * $p[3]; $s = $p[4] * $p[5]
            $gross = $a * $p[6] + $h * $p[7] + $s * $p[8]
            $rd = $p[9]; $sales = $p[10]; $ga = $p[11]
            $capex = $p[13]; $da = $p[14]; $coreRatio = $p[15]
            $other = $p[16] * ($a + $h + $s)
            $lease = [decimal]0
            if ($year -eq 2) { $lease = [decimal]1.444 }
            $retirement = $p[17]
        }
        $rev = $a + $h + $s
        $operatingIncome = $gross - ($rd + $sales + $ga)
        if ($Freeze -and $year -gt $preFadeYear[$Id]) {
            $ref = $rows[$preFadeYear[$Id] - 1]
            $operatingIncome = $rev * ($ref.EBIT / $ref.Revenue)
            $capex = $rev * ($ref.Capex / $ref.Revenue)
            $da = $rev * ($ref.DA / $ref.Revenue)
            $coreRatio = $ref.TradeRatio
        }
        $opCash = [math]::Max($openingReserve, $operatingCashRate * $rev)
        $trade = $rev * $coreRatio + $lease
        $operatingWorking = $opCash + $trade
        $workingThatGrows = $operatingWorking
        if ($CorrectReserve) { $workingThatGrows = $trade + $operatingCashRate * $rev }
        if ($year -eq $count -and -not $Freeze) {
            $forwardNetInvestment = $operatingIncome * (1 + $g) * (1 - $effectiveStatutory) * $g / $baseReturn
            $forwardCapex = $forwardNetInvestment + (1 + $g) * ($da - $other) - $g * $workingThatGrows
            $capex = $forwardCapex / (1 + $g)
        }
        $interest = $debtCoupon * $oldDebt
        $tax = Settle-Tax $operatingIncome $interest $taxLoss $ukAllowance
        $earnings = $operatingIncome - $interest - $tax.CashTax
        $deltaWorking = $operatingWorking - $priorWorking
        $investment = $capex + $deltaWorking + $other - $da
        $newDebt = [math]::Max([decimal]0, $oldDebt + $BorrowingShare * $investment)
        $paidToOwner = $earnings + ($da - $capex) - $deltaWorking - $other + ($newDebt - $oldDebt)
        $book = $book + $earnings - $retirement - $paidToOwner
        $netPlant = $netPlant + $capex + $other - $da - $retirement
        $assets = $operatingWorking + $netPlant + $operatingFixed
        $residual = $assets - $newDebt - $book
        if ([math]::Abs($residual) -gt [decimal]0.000001 -or $netPlant -lt 0) {
            throw "$Id balance did not reconcile in period $year."
        }
        $factor *= 1 + $DiscountRate
        $periodPV = $paidToOwner / $factor
        $pv += $periodPV
        $funded -= $paidToOwner
        $peak = [math]::Max($peak, $funded)
        $rows.Add([pscustomobject]@{ P = $year; Access = $a; Hardware = $h; Software = $s; Revenue = $rev
            EBIT = $operatingIncome; Interest = $interest; Tax = $tax.CashTax; NI = $earnings; TradeRatio = $coreRatio
            DA = $da; Capex = $capex; WC = $deltaWorking; Other = $other; NetInvestment = $investment
            NetBorrowed = $newDebt - $oldDebt; FCFE = $paidToOwner; PV = $periodPV; OpCash = $opCash
            Trade = $trade; Plant = $netPlant; Capital = $assets; Debt = $newDebt; Equity = $book; Residual = $residual
            GrowingWorking = $workingThatGrows })
        $oldDebt = $newDebt
        $priorWorking = $operatingWorking
    }

    $last = $rows[$count - 1]
    $tSales = $last.Revenue * (1 + $g)
    $tEBIT = $last.EBIT * (1 + $g)
    $tNopat = $tEBIT * (1 - $effectiveStatutory)
    $tIndependentReinvestment = $tNopat * $g / $termReturn
    $tDA = $last.DA * (1 + $g)
    $tOther = $last.Other * (1 + $g)
    $tWC = $last.GrowingWorking * $g
    $tInvestment = $tIndependentReinvestment
    if ($Freeze) { $tInvestment = $last.Capex * (1 + $g) + $tOther + $tWC - $tDA }
    $tCapex = $tInvestment + $tDA - $tWC - $tOther
    $tBorrowed = $tInvestment * $BorrowingShare
    $tInterest = $last.Debt * $debtCoupon
    $tNI = $tNopat - $tInterest * (1 - $taxRate[0])
    $tFCFE = $tNI - $tInvestment + $tBorrowed
    $ordinaryGordon = $tFCFE / ($DiscountRate - $g)

    # Value the growing component at its steady debt interest and the opening
    # fixed-dollar debt mismatch as a level perpetual interest obligation.
    $steadyDebt = $tBorrowed / $g
    $steadyInterestAfterTax = $steadyDebt * $debtCoupon * (1 - $taxRate[0])
    $fixedInterest = ($last.Debt - $steadyDebt) * $debtCoupon * (1 - $taxRate[0])
    $exactGordon = ($tNopat - $steadyInterestAfterTax - $tInvestment + $tBorrowed) / ($DiscountRate - $g) -
        $fixedInterest / $DiscountRate

    $future = $factor
    $debt = $last.Debt
    $financing = $tBorrowed
    $ebit = $tEBIT
    $pvRelief = [decimal]0
    $endUS = $taxLoss[0]
    $endUK = $taxLoss[1]
    for ($year = 1; $year -le 250 -and ($taxLoss[0] + $taxLoss[1] -gt 0); $year++) {
        $future *= 1 + $DiscountRate
        $tax = Settle-Tax $ebit ($debt * $debtCoupon) $taxLoss $ukAllowance
        $pvRelief += $tax.Relief / $future
        $debt += $financing
        $financing *= 1 + $g
        $ebit *= 1 + $g
    }
    if ($taxLoss[0] + $taxLoss[1] -gt 0) { throw "$Id failed to exhaust finite losses." }
    $raw = ($pv + $exactGordon / $factor + $pvRelief + $excessAssets) / $dilutedShares
    [pscustomobject]@{ Id = $Id; Raw = $raw; Value = [math]::Max([decimal]0, $raw); Opps = $rows; Peak = $peak
        Growth = $g; Return = $termReturn; LastGrowth = $last.Revenue / $rows[$count - 2].Revenue - 1
        Margin = $last.EBIT / $last.Revenue; ReinvestmentShare = $tInvestment / $tNopat
        TerminalRevenue = $tSales; TerminalEBIT = $tEBIT; NOPAT = $tNopat; TerminalNI = $tNI; TerminalInterest = $tInterest
        TerminalWorking = $tWC; TerminalReinvest = $tInvestment; FormulaReinvest = $tIndependentReinvestment
        TerminalCapex = $tCapex; TerminalDA = $tDA; TerminalOther = $tOther; ProductiveInvestment = $tCapex + $tOther - $tDA
        TerminalNewDebt = $tBorrowed; TerminalFCFE = $tFCFE; Gordon = $ordinaryGordon; PVGordon = $ordinaryGordon / $factor
        PVFinancingTiming = ($exactGordon - $ordinaryGordon) / $factor; PVOwner = $pv; PVShields = $pvRelief
        LastUSLosses = $endUS; LastUKLosses = $endUK }
}

$sets = [ordered]@{ Inherited = @{}; ReserveOnly = @{}; ReserveAndMoat = @{}; Corrected = @{} }
foreach ($id in 'R', 'C', 'U', 'P') {
    $sets.Inherited[$id] = Run-IndependentCase $id $baseRate $debtFraction
    $sets.ReserveOnly[$id] = Run-IndependentCase $id $baseRate $debtFraction -CorrectReserve
    $sets.ReserveAndMoat[$id] = Run-IndependentCase $id $baseRate $debtFraction -CorrectReserve -CorrectMoat
    $sets.Corrected[$id] = Run-IndependentCase $id $baseRate $debtFraction -CorrectReserve -CorrectMoat -CorrectTax
    if ([math]::Abs($sets.Inherited[$id].Raw - $reportedRaw[$id]) -gt [decimal]0.00000001) {
        throw "$id does not reproduce the original unfloored value."
    }
    if ($sets.Corrected[$id].TerminalReinvest -ne $sets.Corrected[$id].FormulaReinvest) {
        throw "$id terminal reinvestment does not reconcile to NOPAT times g over R."
    }
    if ($sets.Inherited[$id].Opps[4].Revenue -ne $weighYear5[$id] -or
        $sets.Inherited[$id].Opps[9].Revenue -ne $weighYear10[$id]) { throw "$id did not match the Weigh anchors." }
}

$failureClaims = [decimal]50 + [decimal]35 - [decimal]57 - [decimal]45
$failureDiscount = [decimal]1
foreach ($year in 1..5) { $failureDiscount *= 1 + $baseRate }
$failureRaw = $failureClaims / ($failureDiscount * $dilutedShares)
$failure = [math]::Max([decimal]0, $failureRaw)
$weightedByStep = @{}
foreach ($name in $sets.Keys) {
    $weighted = $weights.F * $failure
    foreach ($id in 'R', 'C', 'U', 'P') {
        $case = $sets[$name][$id]
        $weighted += $weights[$id] * $case.Value
        $commonFields = $case | Select-Object * -ExcludeProperty Opps
        Write-Output ("{0} {1} {2}" -f $name, $id, ($commonFields | ConvertTo-Json -Compress))
    }
    $weightedByStep[$name] = $weighted
    Write-Output "$name weighted $weighted."
}
Write-Output "R1 weighted effect $($weightedByStep.ReserveOnly - $weightedByStep.Inherited)."
Write-Output "R2 weighted effect $($weightedByStep.ReserveAndMoat - $weightedByStep.ReserveOnly)."
Write-Output "R3 weighted effect $($weightedByStep.Corrected - $weightedByStep.ReserveAndMoat)."

foreach ($id in 'R', 'C', 'U', 'P') {
    $low = Run-IndependentCase $id ($baseRate - [decimal]0.01) $debtFraction -CorrectReserve -CorrectMoat -CorrectTax
    $high = Run-IndependentCase $id ($baseRate + [decimal]0.01) $debtFraction -CorrectReserve -CorrectMoat -CorrectTax
    $noBorrow = Run-IndependentCase $id $baseRate 0 -CorrectReserve -CorrectMoat -CorrectTax
    $sameRatios = Run-IndependentCase $id $baseRate $debtFraction -CorrectReserve -CorrectMoat -CorrectTax -Freeze
    Write-Output "Corrected sensitivities $id $($low.Value) / $($high.Value) / $($noBorrow.Value) / $($sameRatios.Value); raw $($low.Raw) / $($high.Raw) / $($noBorrow.Raw) / $($sameRatios.Raw)."
    $originalFrozen = Run-IndependentCase $id $baseRate $debtFraction -Freeze
    Write-Output "Stage 03 pre-fade control $id P$($preFadeYear[$id]) $($originalFrozen.Raw)."
    $beforeTax = $sets.ReserveAndMoat[$id].Opps
    $afterTax = $sets.Corrected[$id].Opps
    $firstPhaseMargin = ($afterTax[9].EBIT - $afterTax[4].EBIT) / ($afterTax[9].Revenue - $afterTax[4].Revenue)
    Write-Output "Incremental EBIT margin $id from P5 to P10 $firstPhaseMargin."
    if ($id -eq 'U') {
        $maturePhaseMargin = ($afterTax[19].EBIT - $afterTax[9].EBIT) / ($afterTax[19].Revenue - $afterTax[9].Revenue)
        Write-Output "Incremental EBIT margin U from P10 to P20 $maturePhaseMargin."
    }
    for ($i = 0; $i -lt $afterTax.Count; $i++) {
        if ($beforeTax[$i].Tax -ne $afterTax[$i].Tax) {
            Write-Output "Tax schedule $id P$($afterTax[$i].P) $($beforeTax[$i].Tax) to $($afterTax[$i].Tax); owner flow $($afterTax[$i].FCFE)."
        }
    }
    if ($Annual) {
        Write-Output ("Corrected annual schedule {0}" -f $id)
        $sets.Corrected[$id].Opps | ConvertTo-Csv -NoTypeInformation | Write-Output
    }
}
Write-Output ("Shared P1 {0}" -f ($sets.Inherited.R.Opps[0] | ConvertTo-Json -Compress))
Write-Output "F residual $failureClaims; raw $failureRaw; after floor $failure."
Write-Output "Rate $baseRate; weighted probabilities $sumWeights; leverage $debtFraction; excess $excessAssets; shares $dilutedShares."
Write-Output "UK loss anchor $ukDisclosedLosses and annual allowance $ukDeductionsAllowance in USDm (cross $dollarsPerPound)."

# Demonstrate where the original Software Pivot's declining productive base breaks.
$plant = $sets.Inherited.P.Opps[9].Plant
$netProductiveChange = $sets.Inherited.P.ProductiveInvestment
$firstNegative = 0
for ($year = 11; $year -le 250; $year++) {
    $plant += $netProductiveChange
    if ($plant -lt 0) { $firstNegative = $year; break }
    $netProductiveChange *= 1 + $perpetualGrowth.P
}
if ($firstNegative -eq 0 -or $sets.Corrected.P.ProductiveInvestment -le 0) {
    throw 'Unexpected Software Pivot productive-asset result.'
}
Write-Output "Inherited P first negative productive assets in P$firstNegative ($plant)."
