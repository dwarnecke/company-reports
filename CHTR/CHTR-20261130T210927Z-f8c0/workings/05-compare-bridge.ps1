$ErrorActionPreference = 'Stop'

# Outside conventions for diagnostics. Outside forecasts enter only the separate reproduction.
[decimal]$bankRateLow = 0.07
[decimal]$bankRateHigh = 0.075
[decimal]$bankGrowthLow = 0.005
[decimal]$bankGrowthHigh = 0.015
$bankHorizon = 5
[decimal]$l2Discount = 0.20
[decimal]$l2Growth = -0.01
[decimal]$l2Shares = 164.8
[decimal]$l2Multiple = 5
[decimal]$l2Yield = 0.17
[decimal[]]$l2PublishedCash = @(4500,5500,6500,7000,7000)
[decimal]$l2PublishedEBITDA = 27800
[decimal]$l2PublishedNetDebt = 104500
[decimal]$l2PublishedNormalizedCash = 5000
[decimal[]]$proxyFirmCF = @(9400,12100,13800,15000,15700,16800)
[decimal]$slateRate = 0.085
[decimal]$slateStatedRate = 0.0491d+0.05d
[decimal]$slateLongGrowth = 0.025
[decimal]$slateShares = 137.743676
[decimal]$filedDebtCarrying = 107052
[decimal]$filedDebtFace = 108574
[decimal]$filedCash = 573
[decimal]$trailingPoolEarnings = 1734d-48d
[decimal]$septemberPoolBook = 29820d-5852d

. "$PSScriptRoot/04-refute-rebuild.ps1" | Out-Null
$corrected = $stages[-1].Results
[decimal]$weightedBase = $stages[-1].Weighted
[decimal]$bankRate = ($bankRateLow+$bankRateHigh)/2d
[decimal]$bankGrowth = ($bankGrowthLow+$bankGrowthHigh)/2d
[decimal]$fullConversionShares = $shares+$coxConversionUnits

[decimal]$test = 1
for ($i=0; $i -lt 2; $i++) { $test *= 1.10d }
if (121d/$test -ne 100d -or [Math]::Abs($weightedBase-293.246767d) -gt 0.000001d) { throw 'Decimal or Refute baseline check failed.' }

function Get-DecimalRoot([decimal]$number) {
    [decimal]$answer = 1
    for ($step=0; $step -lt 24; $step++) { $answer = ($answer+$number/$answer)/2d }
    $answer
}
function Get-UnleveredCash($row, [int]$index) {
    [decimal]$operatingTax = [Math]::Max(0d,$row.EBIT*$cashTaxRates[$index]-$carryforwardCashUse[$index])
    $row.EBIT-$operatingTax+$row.DA-$row.Capex-$row.WCInvestment-$row.Other
}
function Get-HorizonOwnerCash($model, [int]$horizon,[decimal]$g,[decimal]$discount, [string]$id) {
    $last = $model.Rows[$horizon-1]
    [decimal]$nextInterest = $model.Interest11
    if ($horizon -lt 10) { $nextInterest = $model.Rows[$horizon].Interest }
    [decimal]$nextEBIT = $last.EBIT*(1d+$g)
    [decimal]$taxable = Get-Taxable $nextEBIT ($last.DA*(1d+$g)) $nextInterest ($last.DeviceInterest*(1d+$g)) $true
    [decimal]$investment = $g/$model.R*$nextEBIT*(1d-$nominalTax)
    [decimal]$borrowing = 0
    if ($id -ne 'C') { $borrowing = $leverageShare*$investment }
    [decimal]$cashBeforeCox = $nextEBIT-$nextInterest-[Math]::Max(0d,$taxable)*$nominalTax-$annualParent-$investment+$borrowing
    [decimal]$coxCharge = $annualCox
    [decimal]$converted = $coxConversionUnits/$fullConversionShares*$cashBeforeCox
    if ($converted/($discount-$g) -gt [Math]::Max($coxPrefFace,$annualCox/($discount-$g))) { $coxCharge = $converted }
    $cashBeforeCox-$coxCharge
}
function Get-BridgeValue(
    [decimal]$discount, [int]$horizon, [bool]$firm, [string]$terminal,
    [decimal]$fixedGrowth, [bool]$midyear, [decimal]$denominator,
    [bool]$convertAtOpening, [int]$fadeYears, [decimal]$claimsOverride=-1d, [decimal]$excessOverride=-1d
) {
    [decimal]$weightedValue = 0
    [decimal]$timing = 1
    if ($midyear) { $timing = Get-DecimalRoot (1d+$discount) }
    foreach ($id in $cases.Keys) {
        $model = $corrected[$id]
        $last = $model.Rows[$horizon-1]
        [decimal]$g = $model.G
        if ($fixedGrowth -ne 1d) { $g = $fixedGrowth }
        [decimal]$pv = 0
        for ($p=0; $p -lt $horizon; $p++) {
            [decimal]$cash = $model.Rows[$p].FCFE
            if ($firm) { $cash = Get-UnleveredCash $model.Rows[$p] $p }
            $pv += $cash*(Discount-Factor $discount ($p+1))*$timing
        }
        [decimal]$claims = 0
        [decimal]$endCash = 0
        [decimal]$endNopat = $last.EBIT*(1d-$nominalTax)
        if ($firm) {
            $claims = $model.OpeningDebt+$constantClaims
            if ($convertAtOpening) { $claims -= $coxPrefFace }
            if ($claimsOverride -ge 0d) { $claims = $claimsOverride }
            $endCash = $endNopat*(1d+$g)*(1d-$g/$model.R)
            if ($terminal -eq 'NoExcess' -or $terminal -eq 'Fade') {
                $endCash = $endNopat*(1d+$g)*(1d-$g/$discount)
            }
            if ($terminal -eq 'LastFlow') { $endCash = (Get-UnleveredCash $last ($horizon-1))*(1d+$g) }
            if ($terminal -eq 'Fade') {
                for ($extra=1; $extra -le $fadeYears; $extra++) {
                    $endNopat *= 1d+$g
                    [decimal]$returnAtExtra = $model.R+($discount-$model.R)*$extra/[decimal]$fadeYears
                    $pv += $endNopat*(1d-$g/$returnAtExtra)*(Discount-Factor $discount ($horizon+$extra))*$timing
                }
                $endCash = $endNopat*(1d+$g)*(1d-$g/$discount)
            }
        } else {
            $endCash = Get-HorizonOwnerCash $model $horizon $g $discount $id
            if ($terminal -eq 'LastFlow') { $endCash = $last.FCFE*(1d+$g) }
        }
        [decimal]$terminalPV = $endCash/($discount-$g)*(Discount-Factor $discount ($horizon+$fadeYears))*$timing
        [decimal]$excess = $model.Excess
        if ($excessOverride -ge 0d) { $excess = $excessOverride }
        [decimal]$value = [Math]::Max(0d,($pv+$terminalPV+$excess-$claims)/$denominator)
        $weightedValue += $weights[$id]*$value
    }
    # D retains its separately modeled equity recovery, which is floored at zero.
    $weightedValue+$weights.D*$corrected.D.Value
}
function New-Step([string]$method,[string]$convention,[decimal]$before,[decimal]$after) {
    [pscustomobject]@{Method=$method; Convention=$convention; Effect=$after-$before; Value=$after}
}

[decimal]$ownerCheck = Get-BridgeValue $rate 10 $false 'Reinvest' 1d $false $shares $false 0
if ([Math]::Abs($ownerCheck-$weightedBase) -gt 0.000001d) { throw 'Original owner-flow bridge did not reconcile.' }
[decimal]$firmBasis = Get-BridgeValue $rate 10 $true 'Reinvest' 1d $false $shares $false 0
[decimal]$msNoExcess = Get-BridgeValue $rate 10 $true 'NoExcess' 1d $false $shares $false 0
[decimal]$msFade1 = Get-BridgeValue $rate 10 $true 'Fade' 1d $false $shares $false 1
[decimal]$msFade10 = Get-BridgeValue $rate 10 $true 'Fade' 1d $false $shares $false 10
[decimal]$msExplicit5 = Get-BridgeValue $rate 5 $true 'Fade' 1d $false $shares $false 10

[decimal]$bankShort = Get-BridgeValue $rate $bankHorizon $true 'Reinvest' 1d $false $shares $false 0
[decimal]$bankDiscounted = Get-BridgeValue $bankRate $bankHorizon $true 'Reinvest' 1d $false $shares $false 0
[decimal]$bankAlignedGrowth = Get-BridgeValue $bankRate $bankHorizon $true 'Reinvest' $bankGrowth $false $shares $false 0
[decimal]$bankDirect = Get-BridgeValue $bankRate $bankHorizon $true 'LastFlow' $bankGrowth $false $shares $false 0
[decimal]$bankConverted = Get-BridgeValue $bankRate $bankHorizon $true 'LastFlow' $bankGrowth $false $fullConversionShares $true 0
[decimal]$lionMidyear = Get-BridgeValue $bankRate $bankHorizon $true 'LastFlow' $bankGrowth $true $fullConversionShares $true 0
[decimal]$lionBookClaims = $corrected.B.OpeningDebt+$constantClaims-$coxPrefFace-($filedDebtFace-$filedDebtCarrying)
[decimal]$lionBookValue = Get-BridgeValue $bankRate $bankHorizon $true 'LastFlow' $bankGrowth $true $fullConversionShares $true 0 $lionBookClaims

[decimal]$l2Short = Get-BridgeValue $rate 5 $false 'Reinvest' 1d $false $shares $false 0
[decimal]$l2Rate = Get-BridgeValue $l2Discount 5 $false 'Reinvest' 1d $false $shares $false 0
[decimal]$l2GrowthValue = Get-BridgeValue $l2Discount 5 $false 'Reinvest' $l2Growth $false $shares $false 0
[decimal]$l2Direct = Get-BridgeValue $l2Discount 5 $false 'LastFlow' $l2Growth $false $shares $false 0
[decimal]$l2Denominator = Get-BridgeValue $l2Discount 5 $false 'LastFlow' $l2Growth $false $l2Shares $false 0

[decimal]$slateDisc = Get-BridgeValue $slateRate 10 $true 'Reinvest' 1d $false $shares $false 0
[decimal]$slateNoExcess = Get-BridgeValue $slateRate 10 $true 'NoExcess' 1d $false $shares $false 0
[decimal]$slateGrowth = Get-BridgeValue $slateRate 10 $true 'NoExcess' $slateLongGrowth $false $shares $false 0
[decimal]$slateBook = Get-BridgeValue $slateRate 10 $true 'NoExcess' $slateLongGrowth $false $shares $false 0 $filedDebtCarrying
[decimal]$slateCash = Get-BridgeValue $slateRate 10 $true 'NoExcess' $slateLongGrowth $false $shares $false 0 $filedDebtCarrying $filedCash
[decimal]$slateDenominator = Get-BridgeValue $slateRate 10 $true 'NoExcess' $slateLongGrowth $false $slateShares $false 0 $filedDebtCarrying $filedCash
[decimal]$slateAlternate = Get-BridgeValue $slateStatedRate 10 $true 'NoExcess' $slateLongGrowth $false $slateShares $false 0 $filedDebtCarrying $filedCash
[decimal]$grahamDiagnostic = Get-DecimalRoot (22.5d*($trailingPoolEarnings/$shares)*($septemberPoolBook/$shares))

[decimal]$multipleValue = 0
[decimal]$multipleYearEnd = 0
[decimal]$yieldValue = 0
[decimal]$yieldAfterDebt = 0
[decimal]$l2PublishedDCF = 0
[decimal]$publishedTerminal = $l2PublishedCash[-1]*(1d+$l2Growth)/($l2Discount-$l2Growth)
for ($p=0; $p -lt $l2PublishedCash.Count; $p++) {
    $l2PublishedDCF += $l2PublishedCash[$p]*(Discount-Factor $l2Discount ($p+1))
}
$l2PublishedDCF = ($l2PublishedDCF+$publishedTerminal*(Discount-Factor $l2Discount $l2PublishedCash.Count))/$l2Shares
foreach ($id in $cases.Keys) {
    $row = $corrected[$id].Rows[0]
    [decimal]$endDebt = $row.Debt-$minimumCash-$nonMarketDebt
    [decimal]$exit = [Math]::Max(0d,$l2Multiple*$row.EBITDA-$endDebt-$coxPrefFace)
    $multipleYearEnd += $weights[$id]*$exit/$shares
    $multipleValue += $weights[$id]*($exit+$row.FCFE)*(Discount-Factor $rate 1)/$shares
    $yieldAfterDebt += $weights[$id]*[Math]::Max(0d,$row.FCFE)/$l2Yield/$shares
    $yieldValue += $weights[$id]*[Math]::Max(0d,$row.FCFE-$row.Borrowing)/$l2Yield/$shares
}

$steps = @(
    New-Step 'Morningstar' 'Firm cash flow and opening claims, same rate' $weightedBase $firmBasis
    New-Step 'Morningstar' 'Return on new capital equals discount rate in perpetuity' $firmBasis $msNoExcess
    New-Step 'Morningstar' 'Illustrative one-year fade after P10' $msNoExcess $msFade1
    New-Step 'Morningstar' 'Illustrative ten-year fade instead of one year' $msFade1 $msFade10
    New-Step 'Morningstar' 'Five explicit years instead of ten, same ten-year fade' $msFade10 $msExplicit5
    New-Step 'Citi and LionTree' 'Firm cash flow and opening claims, same rate' $weightedBase $firmBasis
    New-Step 'Citi and LionTree' 'Explicit through P5 ending November 2031' $firmBasis $bankShort
    New-Step 'Citi and LionTree' '7.25% midpoint discount rate' $bankShort $bankDiscounted
    New-Step 'Citi and LionTree' '1.00% midpoint growth' $bankDiscounted $bankAlignedGrowth
    New-Step 'Citi and LionTree' 'Grow final explicit firm cash flow directly' $bankAlignedGrowth $bankDirect
    New-Step 'Citi and LionTree' 'As-converted proxy, remove Cox claim and add conversion shares' $bankDirect $bankConverted
    New-Step 'LionTree' 'Midyear timing' $bankConverted $lionMidyear
    New-Step 'LionTree' 'Remove the September face-to-carrying difference' $lionMidyear $lionBookValue
    New-Step 'L2 owner DCF' 'Five explicit years' $weightedBase $l2Short
    New-Step 'L2 owner DCF' '20% cost of equity' $l2Short $l2Rate
    New-Step 'L2 owner DCF' 'Minus 1.00% terminal growth' $l2Rate $l2GrowthValue
    New-Step 'L2 owner DCF' 'Grow final explicit owner cash directly' $l2GrowthValue $l2Direct
    New-Step 'L2 owner DCF' '164.8 million shares' $l2Direct $l2Denominator
    New-Step 'L2 multiple' 'One-year payout and 5x year-end exit at current r' $weightedBase $multipleValue
    New-Step 'L2 multiple' 'Year-end undiscounted exit quotation, ex annual payout' $multipleValue $multipleYearEnd
    New-Step 'L2 yield' 'Capitalize first-year owner cash at 17% yield' $weightedBase $yieldAfterDebt
    New-Step 'L2 yield' 'Use pre-net-borrowing first-year common cash' $yieldAfterDebt $yieldValue
    New-Step 'Slate Finch' 'Firm cash flow proxy and opening claims, same rate' $weightedBase $firmBasis
    New-Step 'Slate Finch' '8.5% displayed discount rate' $firmBasis $slateDisc
    New-Step 'Slate Finch' 'Set terminal return on new capital to the rate' $slateDisc $slateNoExcess
    New-Step 'Slate Finch' 'Grow at 2.5% in perpetuity with no excess return' $slateNoExcess $slateGrowth
    New-Step 'Slate Finch' 'Use September reported book debt as the sole financing claim' $slateGrowth $slateBook
    New-Step 'Slate Finch' 'Use all September cash as the excess-assets amount' $slateBook $slateCash
    New-Step 'Slate Finch' 'Use the printed historical share count as a proxy' $slateCash $slateDenominator
    New-Step 'Slate Finch' 'Use 9.91% from its alternative rate description' $slateDenominator $slateAlternate
    New-Step 'Slate Finch Graham' 'Use 22.5 times reported earnings and book per share, square rooted' $weightedBase $grahamDiagnostic
    New-Step 'Slate Finch median' 'Median of the 8.5% and Graham diagnostics' $weightedBase (($slateDenominator+$grahamDiagnostic)/2d)
)
$steps | Format-Table Method,Convention,@{Label='Effect';Expression={$_.Effect.ToString('F4')}},@{Label='Value';Expression={$_.Value.ToString('F4')}} -AutoSize
[pscustomobject]@{
    Baseline=$weightedBase; FirmClaims=$corrected.B.OpeningDebt+$constantClaims
    L2PublishedDCFReproduced=$l2PublishedDCF
    L2PublishedMultipleReproduced=($l2Multiple*$l2PublishedEBITDA-$l2PublishedNetDebt-$coxPrefFace)/$l2Shares
    L2PublishedYieldReproduced=$l2PublishedNormalizedCash/$l2Yield/$l2Shares
    BUnleveredP1=Get-UnleveredCash $corrected.B.Rows[0] 0
    BUnleveredP2=Get-UnleveredCash $corrected.B.Rows[1] 1
    BUnleveredP5=Get-UnleveredCash $corrected.B.Rows[4] 4
    FiledTransactionFCFF2026To2031=$proxyFirmCF -join ', '
    GrahamEarningsInput=$trailingPoolEarnings/$shares
    GrahamBookInput=$septemberPoolBook/$shares
} | Format-List
