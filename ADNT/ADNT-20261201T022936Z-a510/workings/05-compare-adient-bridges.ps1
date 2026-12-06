[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

# USD millions and millions of ordinary shares. These inputs are diagnostic only.
# MarketScreener Finances, fiscal forecast tables, retrieved November 30, 2026.
$outsideSales = [decimal[]]@(14902, 15240, 15344)
$outsideIncome = [decimal[]]@(136.5, 163.4, 192.7)
$outsideEps = [decimal[]]@(1.628, 2.396, 3.008)
$outsideQuarterIncome = [decimal[]]@(-15.97, 29.56, 18.31, 21.17)
$outsideQuarterSales = [decimal[]]@(3564, 3746, 3872, 3719)

# Adopted primary-source corrections. The cash floor includes the trapped cash reserve.
$cashFloor = [decimal]750
$upperCashFloor = [decimal]800
$faaPurchaseCny = [decimal]317706319.90
$faaIncomeAppraisalCny = [decimal]318700000
$faaOldOwnership = [decimal]0.50
$faaBuyerOwnership = [decimal]0.49
$cnyPerDollar = [decimal]6.7080

# Outside methods and their issuer-specific public snapshots.
$swsRate = [decimal]0.1379
$swsGrowth = [decimal]0.0391
$swsYear10 = [decimal]299.1
$swsTerminalPV = [decimal]864.3
$filedBasic = [decimal]74.790776
$alphaRate = [decimal]0.089
$alphaYears = 5
$alphaExit = [decimal]13.9
$alphaConversion = [decimal]0.68
$slateShownRate = [decimal]0.09
$slateTreasury = [decimal]0.0494
$slatePremium = [decimal]0.05
$slateGrowth = [decimal]0.025
$slateShares = [decimal]73
$pennyCashMultiple = [decimal]9.3
$fy21FiledSales = [decimal]13680

$knownDiscount = [decimal]144 / ([decimal]1.2 * [decimal]1.2)
if ($knownDiscount -ne 100 -or $knownDiscount.GetType() -ne [decimal]) {
    throw 'Decimal arithmetic check failed.'
}

# Use the independently reproduced and corrected operating paths from Refute.
$null = . (Join-Path $PSScriptRoot '04-refute-adient-rebuild.ps1')
$refuteCases = @($values | ForEach-Object { $_.Fixed })
$baseCases = $refuteCases
$operatingProbability = $probability - $recoveryInputs.P
$lowerGrowth = [decimal]0
$upperGrowth = [decimal]0.10
for ($i=0; $i -lt 48; $i++) {
    $midGrowth = ($lowerGrowth+$upperGrowth)/2
    if ($fy21FiledSales*(Discount-Divisor $midGrowth 5) -lt $fy26Sales) {
        $lowerGrowth = $midGrowth
    } else {
        $upperGrowth = $midGrowth
    }
}
"FY2021 to FY2026 audited sales CAGR = $(($lowerGrowth+$upperGrowth)/2)"

function Mix-Fiscal([decimal]$First, [decimal]$Second, [decimal]$Weight) {
    return $First*(1-$Weight) + $Second*$Weight
}

"Decimal check = $knownDiscount; probability sum = $probability; stub weight = $stubWeight; shares = $shares"
"Standalone quarterly consensus totals sales = $(Sum-Decimal $outsideQuarterSales); NI = $(Sum-Decimal $outsideQuarterIncome)"
foreach ($index in 0..2) {
    "FY$(2027+$index) implied earnings/EPS denominator = $($outsideIncome[$index]/$outsideEps[$index])"
}
foreach ($index in 0..1) {
    $nextIndex = $index+1
    $sales = Mix-Fiscal $outsideSales[$index] $outsideSales[$nextIndex] $stubWeight
    $income = Mix-Fiscal $outsideIncome[$index] $outsideIncome[$nextIndex] $stubWeight
    $weightedSales = [decimal]0
    $weightedIncome = [decimal]0
    $a = $baseCases[0].Years[$index]
    foreach ($case in $baseCases) {
        $row = $case.Years[$index]
        $weightedSales += $inputs[$case.ID].P*$row.Sales
        $weightedIncome += $inputs[$case.ID].P*$row.NI
    }
    $weightedSales /= $operatingProbability
    $weightedIncome /= $operatingProbability
    $scaleGap = ($sales-$a.Sales)*$a.NI/$a.Sales
    $totalGap = $income-$a.NI
    $unallocated = $totalGap-$scaleGap
    "P$nextIndex consensus sales=$sales NI=$income EPS=$($income/$shares)"
    "P$nextIndex weighted conditional sales=$weightedSales NI=$weightedIncome EPS=$($weightedIncome/$shares)"
    "P$nextIndex outcome A sales=$($a.Sales) NI=$($a.NI) EPS=$($a.NI/$shares) margin=$($a.NI/$a.Sales)"
    "P$nextIndex consensus minus A: total=$totalGap scale=$scaleGap combined basis and margin=$unallocated"
}

function Get-Cases([decimal]$Rate, [decimal]$GrowthOverride = 0) {
    foreach ($case in $baseCases) {
        $id = $case.ID
        $original = $inputs[$id].G
        try {
            if ($GrowthOverride -gt 0) { $inputs[$id].G = $GrowthOverride }
            Rebuild $id $Rate -GatePremium -AccelerateReserve
        } finally {
            $inputs[$id].G = $original
        }
    }
}

function Get-TerminalTax([object]$Row, [string]$Id, [decimal]$Growth) {
    $settings = $inputs[$Id]
    $friction = (Read-Path $settings.TaxFriction)[$Row.Year-1]
    $sales = $Row.Sales*(1+$Growth)
    $ebit = $Row.EBIT*(1+$Growth)
    $interest = $Row.Debt*$settings.Refi
    [pscustomobject]@{
        Sales = $sales
        EBIT = $ebit
        Interest = $interest
        UnleveredTax = Model-Tax $ebit 0 $sales $friction 0
        LeveredTax = Model-Tax $ebit $interest $sales $friction 0
    }
}

function Get-WeightedDiagnostic {
    param(
        [object[]]$Cases,
        [decimal]$Rate,
        [int]$Years = 10,
        [ValidateSet('Owner','Firm','NetIncome')][string]$Flow = 'Owner',
        [ValidateSet('Reinvest','GrowCash','EarningsMultiple','CashMultiple')][string]$Terminal = 'Reinvest',
        [decimal]$GrowthOverride = 0,
        [decimal]$Conversion = 1,
        [decimal]$ExitMultiple = 0,
        [decimal]$AssetAdd = $excess,
        [decimal]$ShareCount = $shares,
        [decimal]$YearOneAdjustment = $faaNetEconomic
    )
    $weighted = [decimal]0
    foreach ($case in $Cases) {
        $id = $case.ID
        $settings = $inputs[$id]
        $growth = $settings.G
        if ($GrowthOverride -gt 0) { $growth = $GrowthOverride }
        $last = $case.Years[$Years-1]
        $frictions = Read-Path $settings.TaxFriction
        $taxCredits = Read-Path $settings.NOL
        $explicitPV = [decimal]0
        foreach ($row in $case.Years[0..($Years-1)]) {
            $cash = $row.Owner
            if ($Flow -eq 'Firm') {
                $offset = $row.Year-1
                $unleveredTax = Model-Tax $row.EBIT 0 $row.Sales $frictions[$offset] $taxCredits[$offset]
                $cash += $row.Interest - ($unleveredTax-$row.Tax) - $row.NewDebt
            }
            if ($Flow -eq 'NetIncome') { $cash = $row.NI*$Conversion }
            $explicitPV += $cash/(Discount-Divisor $Rate $row.Year)
        }

        if ($Terminal -eq 'EarningsMultiple') {
            $terminalValue = $last.NI*$ExitMultiple
        } elseif ($Terminal -eq 'CashMultiple') {
            $terminalValue = $last.Owner*$ExitMultiple
        } elseif ($Terminal -eq 'GrowCash') {
            $terminalValue = $last.Owner*(1+$growth)/($Rate-$growth)
        } else {
            $attributes = Get-TerminalTax $last $id $growth
            if ($Years -eq 10) {
                $investment = $case.Invest11
                $terminalCash = $case.Cash11
            } else {
                $nopat = $attributes.EBIT-$attributes.UnleveredTax
                $investment = $growth/$Rate*$nopat
                $minority = $attributes.Sales*$settings.NIShare/100
                $terminalIncome = $attributes.EBIT+(1+$growth)*$last.JV-$minority-
                    $attributes.Interest-$attributes.LeveredTax
                $terminalCash = $terminalIncome-(1-$l)*$investment
            }
            if ($Flow -eq 'Firm') {
                $terminalCash += $attributes.Interest-($attributes.UnleveredTax-$attributes.LeveredTax)-$l*$investment
            }
            $terminalValue = $terminalCash/($Rate-$growth)
        }
        $equityPV = $explicitPV+$terminalValue/(Discount-Divisor $Rate $Years)+$AssetAdd+
            $YearOneAdjustment/(Discount-Divisor $Rate 1)
        if ($Flow -eq 'Firm') { $equityPV -= $debt0 }
        if ($equityPV -gt 0) { $weighted += $settings.P*$equityPV/$ShareCount }
    }
    # Recovery has no residual equity under every diagnostic rate and is left at zero.
    return $weighted
}

function Write-Step([string]$Step, [decimal]$From, [decimal]$To) {
    "$($Step) | effect = $($To-$From) | value = $To"
}

function Add-OperatingReserve([decimal]$Amount) {
    $script:operatingFunding += $Amount
    $script:otherLong0 += $Amount
    $script:eq0 += $Amount
    $script:excess -= $Amount
    $script:l = [decimal]$opening.CarryDebt/$operatingFunding
}

$refuteBase = Get-WeightedDiagnostic -Cases $refuteCases -Rate $r -YearOneAdjustment 0
if ([math]::Abs($refuteBase-$correctedWeighted) -gt [decimal]0.00000001) {
    throw 'The bridge does not start at the corrected weighted value.'
}
"Refute probability-weighted base = $refuteBase"

# Permanently retained cash above the previous cash assumption goes in other operating
# assets. Keeping its sales ratio constant models the reserve changing with group scale.
$increaseInReserve = $cashFloor-$opening.MinCash-$opening.Trapped
Add-OperatingReserve $increaseInReserve
if (($balance0+$increaseInReserve) -ne $operatingFunding) {
    throw 'Revised opening balance does not reconcile.'
}
$baseCases = @(Get-Cases $r)
$cashBase = Get-WeightedDiagnostic -Cases $baseCases -Rate $r -YearOneAdjustment 0
"Compare cash floor=$cashFloor; extra reserve=$increaseInReserve; operating funding=$operatingFunding; L=$l; excess=$excess"
Write-Step 'C1 cash floor' $refuteBase $cashBase

# Account for the transaction as a P1 nonoperating swap. The acquired 49% remains
# in the value of the buyer affiliate. The withholding and synergies are unquantified.
$faaStakeChange = $faaOldOwnership-$faaBuyerOwnership
$faaSaleGross = $faaPurchaseCny*$faaOldOwnership/$cnyPerDollar/1000000
$faaBuyerCashShare = $faaPurchaseCny*$faaBuyerOwnership/$cnyPerDollar/1000000
$faaAppraisedStakeLoss = $faaIncomeAppraisalCny*$faaStakeChange/$cnyPerDollar/1000000
$faaNetEconomic = $faaSaleGross-$faaBuyerCashShare-$faaAppraisedStakeLoss
"FAA seller gross=$faaSaleGross; share of buyer cash=$faaBuyerCashShare; appraised interest ceded=$faaAppraisedStakeLoss; P1 adjustment=$faaNetEconomic"
$base = Get-WeightedDiagnostic -Cases $baseCases -Rate $r
Write-Step 'C2 FAA stake swap' $cashBase $base
"Compare probability-weighted base = $base"

function Add-Faa([object]$Result, [decimal]$Rate) {
    $unfloored = $Result.RawPerShare+$faaNetEconomic/(Discount-Divisor $Rate 1)/$shares
    if ($unfloored -lt 0) { return [decimal]0 }
    return $unfloored
}
$revisedWeightedYearTwoIncome = [decimal]0
foreach ($case in $baseCases) {
    $id = $case.ID
    $priorCase = $refuteCases | Where-Object ID -eq $id
    $belowRate = $r-[decimal]0.01
    $aboveRate = $r+[decimal]0.01
    $below = Rebuild $id $belowRate -GatePremium -AccelerateReserve
    $above = Rebuild $id $aboveRate -GatePremium -AccelerateReserve
    $zero = Rebuild $id $r -GatePremium -AccelerateReserve -NoBorrow
    $hold = Rebuild $id $r -GatePremium -AccelerateReserve -Hold
    $revisedWeightedYearTwoIncome += $inputs[$id].P*$case.Years[1].NI
    "Outcome $id prior=$($priorCase.Value); after C1=$($case.Value); after C2=$(Add-Faa $case $r); minus 100=$(Add-Faa $below $belowRate); plus 100=$(Add-Faa $above $aboveRate); no new borrowing=$(Add-Faa $zero $r); pre-fade=$(Add-Faa $hold $r); P2 NI=$($case.Years[1].NI)"
}
$revisedWeightedYearTwoIncome /= $operatingProbability
"Revised conditional P2 income=$revisedWeightedYearTwoIncome EPS=$($revisedWeightedYearTwoIncome/$shares)"

$extraCashAtUpperFloor = $upperCashFloor-$cashFloor
try {
    Add-OperatingReserve $extraCashAtUpperFloor
    $upperCashCases = @(Get-Cases $r)
    $upperCashValue = Get-WeightedDiagnostic -Cases $upperCashCases -Rate $r
    Write-Step 'Management cash range: upper endpoint, standalone' $base $upperCashValue
} finally {
    Add-OperatingReserve (-$extraCashAtUpperFloor)
}

$firm = Get-WeightedDiagnostic -Cases $baseCases -Rate $r -Flow Firm
Write-Step 'Morningstar generic: cash flow available to debt and common' $base $firm

$swsCases = @(Get-Cases $swsRate)
$sws1 = Get-WeightedDiagnostic -Cases $swsCases -Rate $swsRate
$sws2 = Get-WeightedDiagnostic -Cases $swsCases -Rate $swsRate -Terminal GrowCash
$sws3 = Get-WeightedDiagnostic -Cases $swsCases -Rate $swsRate -Terminal GrowCash -GrowthOverride $swsGrowth
$sws4 = Get-WeightedDiagnostic -Cases $swsCases -Rate $swsRate -Terminal GrowCash -GrowthOverride $swsGrowth -AssetAdd 0
$sws5 = Get-WeightedDiagnostic -Cases $swsCases -Rate $swsRate -Terminal GrowCash -GrowthOverride $swsGrowth -AssetAdd 0 -ShareCount $filedBasic
$swsTerminal = $swsTerminalPV*(Discount-Divisor $swsRate 10)
$impliedGrowth = ($swsRate*$swsTerminal-$swsYear10)/($swsTerminal+$swsYear10)
"SWS terminal growth implied by their rounded published figures = $impliedGrowth"
Write-Step 'SWS: rate' $base $sws1
Write-Step 'SWS: grow year-10 cash flow' $sws1 $sws2
Write-Step 'SWS: terminal growth' $sws2 $sws3
Write-Step 'SWS: remove separate excess assets' $sws3 $sws4
Write-Step 'SWS: filed basic denominator proxy' $sws4 $sws5

$alphaCases = @(Get-Cases $alphaRate)
$alpha1 = Get-WeightedDiagnostic -Cases $alphaCases -Rate $alphaRate
$alpha2 = Get-WeightedDiagnostic -Cases $alphaCases -Rate $alphaRate -Years $alphaYears
$alpha3 = Get-WeightedDiagnostic -Cases $alphaCases -Rate $alphaRate -Years $alphaYears -Terminal EarningsMultiple -ExitMultiple $alphaExit
$alpha4 = Get-WeightedDiagnostic -Cases $alphaCases -Rate $alphaRate -Years $alphaYears -Terminal EarningsMultiple -ExitMultiple $alphaExit -Flow NetIncome -Conversion $alphaConversion
Write-Step 'Alpha Spread: rate' $base $alpha1
Write-Step 'Alpha Spread: horizon' $alpha1 $alpha2
Write-Step 'Alpha Spread: exit earnings multiple' $alpha2 $alpha3
Write-Step 'Alpha Spread: explicit cash conversion' $alpha3 $alpha4

$slateCases = @(Get-Cases $slateShownRate)
$slateGrownCases = @(Get-Cases $slateShownRate $slateGrowth)
$slate1 = Get-WeightedDiagnostic -Cases $slateCases -Rate $slateShownRate
$slate2 = Get-WeightedDiagnostic -Cases $slateGrownCases -Rate $slateShownRate -GrowthOverride $slateGrowth
$slate3 = Get-WeightedDiagnostic -Cases $slateGrownCases -Rate $slateShownRate -GrowthOverride $slateGrowth -Flow Firm
$slate4 = Get-WeightedDiagnostic -Cases $slateGrownCases -Rate $slateShownRate -GrowthOverride $slateGrowth -Flow Firm -AssetAdd ($debt0-$opening.CarryDebt+$opening.Cash)
$slate5 = Get-WeightedDiagnostic -Cases $slateGrownCases -Rate $slateShownRate -GrowthOverride $slateGrowth -Flow Firm -AssetAdd ($debt0-$opening.CarryDebt+$opening.Cash) -ShareCount $slateShares
$slateAlt = $slateTreasury+$slatePremium
$slateAltCases = @(Get-Cases $slateAlt)
$slateAlternateVal = Get-WeightedDiagnostic -Cases $slateAltCases -Rate $slateAlt
Write-Step 'Slate Finch: displayed rate' $base $slate1
Write-Step 'Slate Finch: terminal growth' $slate1 $slate2
Write-Step 'Slate Finch: firm cash-flow basis' $slate2 $slate3
Write-Step 'Slate Finch: September carrying debt less full cash' $slate3 $slate4
Write-Step 'Slate Finch: rounded displayed share count' $slate4 $slate5
Write-Step 'Slate Finch: alternative rate implied by its stated inputs, standalone' $base $slateAlternateVal

$pennyCashLeg = Get-WeightedDiagnostic -Cases $baseCases -Rate $r -Terminal CashMultiple -ExitMultiple $pennyCashMultiple
Write-Step 'Penny and Moat: illustrative company historical P/FCF on P10 owner cash' $base $pennyCashLeg
