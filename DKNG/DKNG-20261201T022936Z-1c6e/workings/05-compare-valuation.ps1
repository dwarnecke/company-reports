param([string]$OutputPath = (Join-Path $PSScriptRoot '05-compare-attempt-1'))

$ErrorActionPreference = 'Stop'
# Load the corrected model's drivers and valuation functions without its report.
. (Join-Path $PSScriptRoot '04-refute-valuation.ps1') > $null

# C1 is the only operational change. The Q4 proxy is anchored to the issuer's
# latest disclosed quarterly advocacy amount, not to an external estimate.
$advocacyQ4 = [decimal]12.825
$stockAnalyzaRate = [decimal]0.11
$stockAnalyzaShares = [decimal]505.5
$stockAnalyzaGrowth = [decimal]0.03
$stockAnalyzaCashCapex = [decimal]0.028
$stockAnalyzaExitMultiple = [decimal]10
$stockAnalyzaDcfWeight = [decimal]0.60
$centryRate = [decimal]0.0863
$illustrativeMorningstarFade = 5
$terminalRolloverFees = (([decimal]559.50 * $termOneFeeRate) + ([decimal]652.75 * $termTwoFeeRate)) / $renewedTermYears
$goingConcerns = 'A','B','C','D'

Check ([decimal]105 / (1 + [decimal]0.05) - 100) 'Known PV failed'
$initialExcess = $excess
$q4.EBIT -= $advocacyQ4
$q4.Overhead += $advocacyQ4
# Adjust the elapsed cash bridge and December spend separately. Excess cash
# and elapsed earnings decline equally, so opening operating equity is unchanged.
$cashChange -= $advocacyQ4 * $elapsed
$excess -= $advocacyQ4 * $elapsed
$bridgeEarnings -= $advocacyQ4 * $elapsed

function Weighted($values) {
    $sum = [decimal]0
    foreach ($scenarioId in $goingConcerns) { $sum += $scenarios[$scenarioId].Probability * $values[$scenarioId] }
    $sum
}

function Get-FederalTaxShield([decimal]$unused, [decimal]$firstTaxableIncome, [decimal]$growth, [decimal]$discount, [decimal]$factorAtYearTen) {
    $pv = [decimal]0; $taxable = $firstTaxableIncome; $factor = $factorAtYearTen
    while ($unused -gt 0 -and $taxable -gt 0) {
        $lossUsed = Min $unused ($taxable * $operations.FederalNolLimit)
        $factor *= $discount
        $pv += $operations.FederalRate * $lossUsed * $factor
        $unused -= $lossUsed
        $taxable *= 1 + $growth
    }
    $pv
}

function Discount-Owner($schedule, [decimal]$discountRate, [decimal]$shareCount) {
    $df = [decimal]1; $pv = [decimal]0
    $discount = [decimal]1 / (1 + $discountRate)
    foreach ($line in $schedule.Rows) {
        $df *= $discount
        $pv += $line.Owner * $df
    }
    $pv += $schedule.P11Owner * $df / ($discountRate - $schedule.G)
    if ($schedule.ID -eq 'D') {
        $firstTaxableIncome = ($schedule.P11NI + $terminalRolloverFees) / $afterTaxOperating
        $pv += Get-FederalTaxShield $schedule.NOLLeft $firstTaxableIncome $schedule.G $discount $df
    }
    Max 0 (($pv + $excess) / $shareCount)
}

function Discount-Firm($schedule, [int]$fadeYears) {
    # Rebuild operating taxes with interest removed, preserving the run's
    # jurisdictional pools, cash floor and credit limits. The rate stays at r.
    $oldLoss = $operations.FederalPre2018Nol; $federalLoss = $operations.FederalNol
    $stateLoss = $operations.StateNol; $federalCredits = $operations.FederalCredits; $stateCredits = $operations.StateCredits
    $discount = [decimal]1 / (1 + $r); $df = [decimal]1; $pv = [decimal]0
    foreach ($line in $schedule.Rows) {
        $base = Max 0 $line.EBIT
        $oldDeduction = Min $oldLoss $base; $oldLoss -= $oldDeduction
        $deduction = Min $federalLoss (($base - $oldDeduction) * $operations.FederalNolLimit); $federalLoss -= $deduction
        $federalTax = ($base - $oldDeduction - $deduction) * $operations.FederalRate
        $stateLoss = Max 0 ($stateLoss - $operations.StateNolAnnualExpiry)
        $stateDeduction = Min $stateLoss ($base * $operations.StateNolLimit); $stateLoss -= $stateDeduction
        $stateTax = ($base - $stateDeduction) * $operations.OtherTaxRate
        $room = Max 0 ($federalTax + $stateTax - $operations.TaxFloor)
        $federalUsed = Min $room (Min $federalTax (Min $federalCredits $operations.FederalAnnualCredit))
        $stateUsed = Min ($room - $federalUsed) (Min $stateTax (Min $stateCredits $operations.StateAnnualCredit))
        $federalCredits -= $federalUsed; $stateCredits -= $stateUsed
        $tax = Max $operations.TaxFloor ($federalTax + $stateTax - $federalUsed - $stateUsed)
        $df *= $discount
        $pv += ($line.EBIT - $tax - $line.Investment) * $df
    }
    if ($schedule.ID -eq 'D') { $pv += Get-FederalTaxShield $federalLoss ($schedule.P11NOPAT/$afterTaxOperating) $schedule.G $discount $df }
    $nextNOPAT = $schedule.P11NOPAT
    $return = $schedule.R
    if ($fadeYears -gt 0 -and $return -gt $r) {
        $reduction = ($return - $r) / [decimal]$fadeYears
        for ($i = 1; $i -le $fadeYears; $i++) {
            $df *= $discount
            $pv += $nextNOPAT * (1 - $schedule.G / $return) * $df
            $nextNOPAT *= 1 + $schedule.G
            $return -= $reduction
        }
        Check ($return - $r) 'Illustrative Morningstar fade misses the steady state'
    }
    $pv += $nextNOPAT * (1 - $schedule.G / $return) * $df / ($r - $schedule.G)
    Max 0 (($pv + $excess - $face) / $shares)
}

function Discount-Exit($schedule, [decimal]$discountRate, [decimal]$shareCount) {
    $df = [decimal]1; $pv = [decimal]0
    $discount = [decimal]1 / (1 + $discountRate)
    foreach ($line in $schedule.Rows[0..2]) {
        $df *= $discount
        $pv += $line.Owner * $df
    }
    $exitEbitda = $schedule.Rows[3].EBIT + $schedule.Rows[3].DA
    $saleEquity = $stockAnalyzaExitMultiple * $exitEbitda - $schedule.Rows[2].Debt
    Max 0 (($pv + $saleEquity * $df + $excess) / $shareCount)
}

$corrected = @{}; $before = @{}; $sens = @(); $csv = @()
$firmBasis = @{}; $firmFade = @{}; $centry = @{}
$blogRate = @{}; $blogShares = @{}; $blogGrowth = @{}; $blogMargin = @{}; $blogCapex = @{}; $blogExit = @{}
foreach ($id in $goingConcerns) {
    $before[$id] = $all["${id}7"].Price
    $case = $scenarios[$id]
    $forecast = @(Build-Periods $case)
    $base = Value-Case $id $forecast $r 7
    $corrected[$id] = $base.Price
    Check ((Discount-Owner $base $r $shares) - $base.Price) "$id independent PV of owner cash flow"
    $csv += foreach ($line in $base.Rows[0..1]) {
        [pscustomobject]@{ ID=$id; Period=$line.P; Sales=$line.Sales; NetIncome=$line.NI; EBIT=$line.EBIT; Tax=$line.Tax; Interest=$line.Interest }
    }
    $sens += [pscustomobject]@{
        ID=$id; Before=$before[$id]; After=$base.Price
        Plus100=(Value-Case $id $forecast ($r + [decimal]0.01) 7).Price
        Minus100=(Value-Case $id $forecast ($r - [decimal]0.01) 7).Price
        NoNew=(Value-Case $id $forecast $r 7 -NoNew).Price
        Freeze=(Value-Case $id $forecast $r 7 -Freeze).Price
    }

    $firmBasis[$id] = Discount-Firm $base 0
    $firmFade[$id] = Discount-Firm $base $illustrativeMorningstarFade
    $centry[$id] = Discount-Owner $base $centryRate $shares
    $blogRate[$id] = Discount-Owner $base $stockAnalyzaRate $shares
    $blogShares[$id] = Discount-Owner $base $stockAnalyzaRate $stockAnalyzaShares
    $blogExit[$id] = Discount-Exit $base $stockAnalyzaRate $stockAnalyzaShares

    $originalGrowth = $case.G
    $case.G = $stockAnalyzaGrowth
    $growthSchedule = Value-Case $id $forecast $r 7
    $blogGrowth[$id] = Discount-Owner $growthSchedule $stockAnalyzaRate $stockAnalyzaShares
    # The blog holds adjusted EBITDA margin constant during the fade. Use the
    # corrected model's after-SBC EBITDA margin as the closest available proxy.
    $p5 = $forecast[4]
    $margin = ($p5.EBIT + $p5.DA) / $p5.Sales
    $held = for ($i = 0; $i -lt $forecast.Count; $i++) {
        $line = $forecast[$i].Clone()
        if ($i -ge 5) { $line.EBIT = $line.Sales * $margin - $line.DA }
        $line
    }
    $constantMarginSchedule = Value-Case $id @($held) $r 7
    $blogMargin[$id] = Discount-Owner $constantMarginSchedule $stockAnalyzaRate $stockAnalyzaShares
    foreach ($line in $held) { $line.Capex = $line.Sales * $stockAnalyzaCashCapex }
    $capexSchedule = Value-Case $id @($held) $r 7
    $blogCapex[$id] = Discount-Owner $capexSchedule $stockAnalyzaRate $stockAnalyzaShares
    $case.G = $originalGrowth
}

$csv | Export-Csv -LiteralPath (Join-Path $OutputPath 'going-concern.csv') -NoTypeInformation -Encoding UTF8
$baseWeighted = Weighted $corrected
$beforeWeighted = Weighted $before
'C1 excess before {0:F6}, after {1:F6}; weighted before {2:F8}, after {3:F8}, delta {4:F8}' -f $initialExcess,$excess,$beforeWeighted,$baseWeighted,($baseWeighted-$beforeWeighted)
Print-Rows $sens @('ID','Before','After','Minus100','Plus100','NoNew','Freeze')

$S1 = Weighted $blogRate; $S2 = Weighted $blogShares; $S3 = Weighted $blogGrowth; $S4 = Weighted $blogMargin; $S5 = Weighted $blogCapex; $SX = Weighted $blogExit
$M1 = Weighted $firmBasis; $M2 = Weighted $firmFade; $centryValue = Weighted $centry
$blend = $S5 * $stockAnalyzaDcfWeight + $SX * (1 - $stockAnalyzaDcfWeight)
$steps = @(
    [pscustomobject]@{ Method='Morningstar'; Step='FCFF with modeled taxes before interest and face debt deducted'; Value=$M1; Effect=$M1-$baseWeighted }
    [pscustomobject]@{ Method='Morningstar'; Step='C return fades to rate over five illustrative years'; Value=$M2; Effect=$M2-$M1 }
    [pscustomobject]@{ Method='Stock Analyza'; Step='11% discount rate only'; Value=$S1; Effect=$S1-$baseWeighted }
    [pscustomobject]@{ Method='Stock Analyza'; Step='505.5m shares'; Value=$S2; Effect=$S2-$S1 }
    [pscustomobject]@{ Method='Stock Analyza DCF'; Step='3% terminal growth across going concerns'; Value=$S3; Effect=$S3-$S2 }
    [pscustomobject]@{ Method='Stock Analyza DCF'; Step='After-SBC EBITDA margin flat from P5'; Value=$S4; Effect=$S4-$S3 }
    [pscustomobject]@{ Method='Stock Analyza DCF'; Step='Explicit cash capex and cash software at 2.8% of sales'; Value=$S5; Effect=$S5-$S4 }
    [pscustomobject]@{ Method='Stock Analyza exit branch from S2'; Step='10x forward after-SBC EBITDA exit at P3'; Value=$SX; Effect=$SX-$S2 }
    [pscustomobject]@{ Method='Stock Analyza blend from S5'; Step='60% DCF / 40% exit'; Value=$blend; Effect=$blend-$S5 }
    [pscustomobject]@{ Method='CentryResearch'; Step='8.63% discount rate only'; Value=$centryValue; Effect=$centryValue-$baseWeighted }
)
Print-Rows $steps @('Method','Step','Value','Effect')
