$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# MarketScreener US November 16, 2026 snapshot, Projected Income Statement.
# Total revenue and the reported net-income forecast line, USD millions.
$fy27 = @{ Revenue = 47629d; NI = 504.5d }
$fy28 = @{ Revenue = 50939d; NI = 678d }
$q426 = @{ Revenue = 11939d; NI = 16.39d }
$q427 = @{ Revenue = 12022d; NI = 94.48d }
$first9m28 = @{ Revenue = 12229d + 12687d + 12944d; NI = 191.3d + 170.7d + 148.2d }
$issuedDenominator = 52.2d
$quarterDenominator = 51.5d

# Standalone bridge conventions. None is used in the company valuation.
# Slate Finch print report dated November 28, 2026.
$slateDiscount = .09d
$slateFooterDiscount = .0494d + .05d
$slateGrowthEarly = -.009d
$slateGrowthFinal = .025d
$slateCashMargin = .024d
$slateEquipment = .01d
$slateWorkingCapital = .04d
$slateDebt = 3800d
$slateCash = 8600d
# Penny & Moat November 28, 2026 historical cash-flow multiple.
$pennyCashMultiple = 8d
# Molina complaint paragraphs 9, 15 and 60. Diagnostic upper bound if wholly retained.
$starFunding = 140d

# Source the verified Refute drivers and calculations, suppressing its printed report.
$null = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')
$passes = @{}
$baseWeighted = 0d
$goingConcernWeight = 0d
foreach ($id in $caseIds) {
    $passes[$id] = Measure-Case $id $r $true $false $true $true $true
    $baseWeighted += $passes[$id].Value * $probability[$id]
    $goingConcernWeight += $probability[$id]
}
function Display([decimal]$n) { return $n.ToString('0.0000', [cultureinfo]::InvariantCulture) }
function Show-Effect([string]$label, [decimal]$result, [decimal]$previous) {
    "$label | weighted $(Display $result) | delta $(Display ($result - $previous))"
}

$quarter28 = @{ Revenue = $fy28.Revenue - $first9m28.Revenue; NI = $fy28.NI - $first9m28.NI }
$rebased = @(
    @{ Revenue = $fy27.Revenue + ($q426.Revenue - $q427.Revenue) / 3d
       NI = $fy27.NI + ($q426.NI - $q427.NI) / 3d }
    @{ Revenue = $fy28.Revenue + ($q427.Revenue - $quarter28.Revenue) / 3d
       NI = $fy28.NI + ($q427.NI - $quarter28.NI) / 3d }
)
"Base weighted value $(Display $baseWeighted); coverage of operating schedules $goingConcernWeight"
"Derived Q4 2028 sales $($quarter28.Revenue) and net income $($quarter28.NI)"
for ($p = 0; $p -lt 2; $p++) {
    $weightedSales = 0d
    $weightedIncome = 0d
    foreach ($id in $caseIds) {
        $weightedSales += $passes[$id].Rows[$p].Revenue * $probability[$id]
        $weightedIncome += $passes[$id].Rows[$p].NetIncome * $probability[$id]
    }
    $a = $passes['A'].Rows[$p]
    $con = $rebased[$p]
    $gap = $con.NI - $a.NetIncome
    $scale = ($con.Revenue - $a.Revenue) * $a.NetIncome / $a.Revenue
    "Period $($p + 1) | consensus $(Display $con.Revenue) $(Display $con.NI) $(Display ($con.NI / $shares))"
    "Weighted contributions | $(Display $weightedSales) $(Display $weightedIncome) $(Display ($weightedIncome / $shares))"
    "Conditional model | $(Display ($weightedSales / $goingConcernWeight)) $(Display ($weightedIncome / $goingConcernWeight)) $(Display ($weightedIncome / $goingConcernWeight / $shares))"
    "A | $(Display $a.Revenue) $(Display $a.NetIncome) $(Display ($a.NetIncome / $shares))"
    "Consensus minus A | NI $(Display $gap) | scale $(Display $scale) | basis and margin residual $(Display ($gap - $scale))"
    "A after-tax acquired intangible amortization add-back diagnostic | $(Display ($a.Intangible * (1d - $taxRate)))"
}

# Keep the same equity floor, scenario probabilities, year-end timing and D recovery.
# FCFF conversion changes the cash flow and its matching equity bridge together.
function Firm-DCF([decimal]$discount, [decimal]$newReturn, [int]$horizon, [bool]$commonGrowth, [decimal]$growthOverride) {
    [decimal]$out = 0d
    foreach ($id in $caseIds) {
        $rows = $passes[$id].Rows
        $g = $terminalGrowth[$id]
        if ($commonGrowth) { $g = $growthOverride }
        [decimal]$factor = 1d
        [decimal]$future = 0d
        for ($i = 0; $i -lt $horizon; $i++) {
            $row = $rows[$i]
            $factor *= 1d + $discount
            $freeCash = $row.EBIT * (1d - $taxRate) - $row.NetInv
            $future += $freeCash / $factor
        }
        $nextNopat = $rows[$horizon - 1].EBIT * (1d - $taxRate) * (1d + $g)
        $terminal = $nextNopat * (1d - $g / $newReturn) / ($discount - $g)
        $equity = ($future + $terminal / $factor + $excess - $financing) / $shares
        $out += [math]::Max(0d, $equity) * $probability[$id]
    }
    return $out
}
$firmSame = Firm-DCF $r $r 10 $false 0d
$bookWacc = (1d - $loanFraction) * $r + $loanFraction * $creditBase * (1d - $taxRate)
$firmWacc = Firm-DCF $bookWacc $r 10 $false 0d
$firmReturn = Firm-DCF $bookWacc $bookWacc 10 $false 0d
$firmFive = Firm-DCF $bookWacc $bookWacc 5 $false 0d
Show-Effect 'Morningstar cash flow and matched equity bridge' $firmSame $baseWeighted
"Illustrative WACC $bookWacc, using opening financing weight, debt cost and tax"
Show-Effect 'Morningstar diagnostic discount rate' $firmWacc $firmSame
Show-Effect 'Morningstar terminal return' $firmReturn $firmWacc
Show-Effect 'Morningstar 5-year endpoint without a separate positive-spread fade' $firmFive $firmReturn

function Owner-Rediscount([decimal]$discount, [decimal]$newReturn, [decimal]$shareCount, [decimal]$exitMultiple, [bool]$dividendsOnly = $false) {
    [decimal]$out = 0d
    foreach ($id in $caseIds) {
        $scenario = $passes[$id]
        [decimal]$factor = 1d
        [decimal]$future = 0d
        foreach ($row in $scenario.Rows) {
            $factor *= 1d + $discount
            if (!$dividendsOnly) { $future += $row.Owner / $factor }
        }
        $g = $terminalGrowth[$id]
        $terminalNI = Cash-After-Tax ($scenario.NOPAT / (1d - $taxRate) - $scenario.TermInterest)
        $terminalInv = $scenario.NOPAT * $g / $newReturn
        $terminalOwner = $terminalNI - (1d - $loanFraction) * $terminalInv
        $terminal = $terminalOwner / ($discount - $g)
        if ($exitMultiple -gt 0d) { $terminal = $scenario.Rows[-1].Owner * $exitMultiple }
        $out += [math]::Max(0d, ($future + $terminal / $factor + $excess) / $shareCount) * $probability[$id]
    }
    return $out
}
if ([math]::Abs((Owner-Rediscount $r $r $shares 0d) - $baseWeighted) -gt .0000001d) {
    throw 'Opening valuation bridge does not reconcile.'
}
$slateDiscountOnly = Owner-Rediscount $slateDiscount $r $shares 0d
$slateReturn = Owner-Rediscount $slateDiscount $slateDiscount $shares 0d
Show-Effect 'Slate Finch worked calculation discount rate' $slateDiscountOnly $baseWeighted
Show-Effect 'Slate Finch after-horizon return equals its displayed discount rate' $slateReturn $slateDiscountOnly
$slateFooterOnly = Owner-Rediscount $slateFooterDiscount $r $shares 0d
Show-Effect 'Slate Finch alternate footer rate, 9.94% discount only' $slateFooterOnly $baseWeighted
Show-Effect 'Slate Finch alternate footer terminal return' (Owner-Rediscount $slateFooterDiscount $slateFooterDiscount $shares 0d) $slateFooterOnly
$pennyExit = Owner-Rediscount $r $r $shares $pennyCashMultiple
Show-Effect 'Penny & Moat 8x P10 owner cash flow proxy' $pennyExit $baseWeighted
Show-Effect 'Penny & Moat cash-flow leg with zero interim dividends' (Owner-Rediscount $r $r $shares $pennyCashMultiple $true) $pennyExit

# Published data for the screen use rounded, public parameters. The flat cash margin
# excludes incremental growth investment, which the screen charges separately.
function Slate-Proxy([bool]$screenCapital, [bool]$screenGrowth, [bool]$screenBalance, [decimal]$shareCount) {
    [decimal]$out = 0d
    foreach ($id in $caseIds) {
        $v = $passes[$id]
        $growth = $terminalGrowth[$id]
        if ($screenGrowth) { $growth = $slateGrowthFinal }
        [decimal]$factor = 1d
        [decimal]$prevSales = $actual.Revenue
        [decimal]$currentSales = 0d
        [decimal]$presentCash = 0d
        for ($i = 0; $i -lt 10; $i++) {
            $currentSales = $v.Rows[$i].Revenue
            if ($screenGrowth) {
                $yearGrowth = $slateGrowthEarly
                if ($i -ge 5) {
                    $yearGrowth += ($slateGrowthFinal - $slateGrowthEarly) * ($i - 4) / 5d
                }
                $currentSales = $prevSales * (1d + $yearGrowth)
            }
            $investment = $v.Rows[$i].NetInv
            if ($screenCapital) {
                $investment = ($slateEquipment + $slateWorkingCapital) * [math]::Max(0d, $currentSales - $prevSales)
            }
            $factor *= 1d + $slateDiscount
            $presentCash += ($currentSales * $slateCashMargin - $investment) / $factor
            $prevSales = $currentSales
        }
        $nextCashBeforeGrowthCapital = $currentSales * (1d + $growth) * $slateCashMargin
        $terminal = $nextCashBeforeGrowthCapital * (1d - $growth / $slateDiscount) / ($slateDiscount - $growth)
        $netAssets = $excess - $financing
        if ($screenBalance) { $netAssets = $slateCash - $slateDebt }
        $out += $probability[$id] * [math]::Max(0d, ($presentCash + $terminal / $factor + $netAssets) / $shareCount)
    }
    return $out
}
$slateCashBasis = Slate-Proxy $false $false $false $shares
$slateCapitalStep = Slate-Proxy $true $false $false $shares
$slateGrowthStep = Slate-Proxy $true $true $false $shares
$slateBalanceStep = Slate-Proxy $true $true $true $shares
Show-Effect 'Slate Finch 2.4% pre-growth cash margin with matched debt bridge' $slateCashBasis $slateReturn
Show-Effect 'Slate Finch 5% growth capital proxy' $slateCapitalStep $slateCashBasis
Show-Effect 'Slate Finch TTM revenue and growth path proxy' $slateGrowthStep $slateCapitalStep
Show-Effect 'Slate Finch published cash and debt convention' $slateBalanceStep $slateGrowthStep
Show-Effect 'Slate Finch indicative 51.5m diluted denominator' (Slate-Proxy $true $true $true $quarterDenominator) $slateBalanceStep

Show-Effect 'Denominator only: 52.2m issued versus 52.5m diluted estimate' (Owner-Rediscount $r $r $issuedDenominator 0d) $baseWeighted
Show-Effect 'Denominator only: 51.5m quarterly weighted-average dilute' (Owner-Rediscount $r $r $quarterDenominator 0d) $baseWeighted
$starP2 = $starFunding * 11d / 12d * (1d - $taxRate)
$starP3 = $starFunding / 12d * (1d - $taxRate)
$starFactor = 1d
$starPv = 0d
foreach ($period in 1..3) {
    $starFactor *= 1d + $r
    if ($period -eq 2) { $starPv += $starP2 / $starFactor }
    if ($period -eq 3) { $starPv += $starP3 / $starFactor }
}
"Stars gross-payment one-year static upper-bound diagnostic, before member reinvestment, per continuing share $(Display ($starPv / $shares))"

foreach ($id in $caseIds) {
    $low = Measure-Case $id ($r - .01d) $true $false $true $true $true
    $high = Measure-Case $id ($r + .01d) $true $false $true $true $true
    $unfunded = Measure-Case $id $r $false $false $true $true $true
    $noFade = Measure-Case $id $r $true $true $true $true $true
    "Outcome $id value $(Display $passes[$id].Value); sensitivities $(Display $low.Value), $(Display $high.Value), $(Display $unfunded.Value), $(Display $noFade.Value)"
}
