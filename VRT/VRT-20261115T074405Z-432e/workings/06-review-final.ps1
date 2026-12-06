$ErrorActionPreference = 'Stop'

# Vertiv Stage 06 (Review): final independent recomputation after Refute/Compare.
# Monetary amounts are USD millions; shares are millions; rates are decimals.

$test = [decimal]100
1..2 | ForEach-Object { $test *= ([decimal]1 + [decimal]0.10) }
if ($test -ne [decimal]121) { throw "Decimal arithmetic test failed: $test" }

function D([string]$value) {
    return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture)
}

# Import only the stated outcome driver register. The schedule and valuation
# formulas below are independently rebuilt and do not use Stage 03/04 results.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

$reviewRate = (D '0.0515') + (D '0.0441')
$reviewShares = D '392.746774'
$tax = D '0.235'
$filedExcessAssets = D '1511.7'
$bookEquity = D '5502.0'
$carryingDebt = D '2928.5'
$grossDebt = (D '850.0') + (D '600.0') + (D '500.0') + (D '500.0') + (D '500.0') + (D '5.2')
$carryingIc = $bookEquity + $carryingDebt - $filedExcessAssets
$grossIc = $bookEquity + $grossDebt - $filedExcessAssets
$carryingL = $carryingDebt / $carryingIc
$grossL = $grossDebt / $grossIc

# Applied R2 timing estimate, rebuilt from the recorded source inputs.
$fy2026AdjustedFcfMid = ((D '2600.0') + (D '2800.0')) / (D '2')
$nineMonthAdjustedFcf = D '2230.3'
$preValuationFraction = (D '46') / (D '92')
$preValuationFcf = ($fy2026AdjustedFcfMid - $nineMonthAdjustedFcf) * $preValuationFraction
$correctedExcessAssets = $filedExcessAssets + $preValuationFcf

function Get-ReviewOtherPath {
    param([pscustomobject]$Outcome)
    $terminalNopatMargin = [decimal]$Outcome.EbitMargin[9] * ([decimal]1 - $tax)
    $terminalNetInvestmentMargin = ([decimal]$Outcome.TerminalGrowth / [decimal]$Outcome.TerminalRonc) * $terminalNopatMargin
    $terminalOtherMargin = $terminalNetInvestmentMargin - ([decimal]$Outcome.CapexMargin[9] - [decimal]$Outcome.DaMargin[9] + [decimal]$Outcome.WcMargin[9])
    $path = [decimal[]]::new(10)
    for ($i = 0; $i -lt 10; $i++) {
        $path[$i] = [decimal]$Outcome.OtherStart + (($terminalOtherMargin - [decimal]$Outcome.OtherStart) * [decimal]$i / [decimal]9)
    }
    return ,$path
}

function Invoke-ReviewDcf {
    param(
        [pscustomobject]$Outcome,
        [decimal]$OpeningDebt,
        [decimal]$OpeningIc,
        [decimal]$LenderShare,
        [decimal]$ExcessAssets
    )

    $otherPath = Get-ReviewOtherPath $Outcome
    $annualizedAmericas = (D '2988.8') * (D '4')
    $annualizedApac = (D '779.3') * (D '4')
    $annualizedEmea = (D '544.7') * (D '4')
    $annualizedTotal = $annualizedAmericas + $annualizedApac + $annualizedEmea
    $p1Revenue = ((D '4413.0') * ((D '46') / (D '92'))) + ([decimal]$Outcome.FY2027Revenue * ((D '319') / (D '365')))
    $americas = $p1Revenue * $annualizedAmericas / $annualizedTotal
    $apac = $p1Revenue * $annualizedApac / $annualizedTotal
    $emea = $p1Revenue * $annualizedEmea / $annualizedTotal

    $debt = $OpeningDebt
    $ic = $OpeningIc
    $discountFactor = [decimal]1
    $pvExplicit = [decimal]0
    $rows = @()
    $maxCashResidual = [decimal]0
    $maxRollResidual = [decimal]0

    for ($period = 1; $period -le 10; $period++) {
        if ($period -gt 1) {
            $growthIndex = $period - 2
            $americas *= ([decimal]1 + [decimal]$Outcome.AmericasGrowth[$growthIndex])
            $apac *= ([decimal]1 + [decimal]$Outcome.ApacGrowth[$growthIndex])
            $emea *= ([decimal]1 + [decimal]$Outcome.EmeaGrowth[$growthIndex])
        }

        $idx = $period - 1
        $revenue = $americas + $apac + $emea
        $ebit = $revenue * [decimal]$Outcome.EbitMargin[$idx]
        $debtRate = if ($period -le 2) { D '0.0513' } else { D '0.0552' }
        $interest = $debt * $debtRate
        $netIncome = ($ebit - $interest) * ([decimal]1 - $tax)
        $da = $revenue * [decimal]$Outcome.DaMargin[$idx]
        $capex = $revenue * [decimal]$Outcome.CapexMargin[$idx]
        $workingCapital = $revenue * [decimal]$Outcome.WcMargin[$idx]
        $otherReinvestment = $revenue * $otherPath[$idx]
        $netInvestment = $capex - $da + $workingCapital + $otherReinvestment
        $netBorrowing = $LenderShare * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $workingCapital - $otherReinvestment + $netBorrowing

        $openingIcForCheck = $ic
        $openingDebtForCheck = $debt
        $ic += $netInvestment
        $debt += $netBorrowing
        $discountFactor *= ([decimal]1 + $reviewRate)
        $pv = $ownerCash / $discountFactor
        $pvExplicit += $pv

        $cashResidual = [decimal][math]::Abs([double]($ownerCash - ($netIncome + $da - $capex - $workingCapital - $otherReinvestment + $netBorrowing)))
        $icResidual = [decimal][math]::Abs([double]($ic - ($openingIcForCheck + $netInvestment)))
        $debtResidual = [decimal][math]::Abs([double]($debt - ($openingDebtForCheck + $netBorrowing)))
        if ($cashResidual -gt $maxCashResidual) { $maxCashResidual = $cashResidual }
        if ($icResidual -gt $maxRollResidual) { $maxRollResidual = $icResidual }
        if ($debtResidual -gt $maxRollResidual) { $maxRollResidual = $debtResidual }

        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; EBIT=$ebit; Interest=$interest; NetIncome=$netIncome
            DA=$da; Capex=$capex; WorkingCapital=$workingCapital; Other=$otherReinvestment
            Investment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            EndingIc=$ic; EndingDebt=$debt; DiscountFactor=$discountFactor; PV=$pv
        }
    }

    $last = $rows[-1]
    $revenue11 = $last.Revenue * ([decimal]1 + [decimal]$Outcome.TerminalGrowth)
    $ebit11 = $revenue11 * [decimal]$Outcome.EbitMargin[9]
    $interest11 = $last.EndingDebt * (D '0.0552')
    $netIncome11 = ($ebit11 - $interest11) * ([decimal]1 - $tax)
    $da11 = $revenue11 * [decimal]$Outcome.DaMargin[9]
    $capex11 = $revenue11 * [decimal]$Outcome.CapexMargin[9]
    $workingCapital11 = $revenue11 * [decimal]$Outcome.WcMargin[9]
    $other11 = $revenue11 * $otherPath[9]
    $investment11 = $capex11 - $da11 + $workingCapital11 + $other11
    $borrowing11 = $LenderShare * $investment11
    $ownerCash11 = $netIncome11 + $da11 - $capex11 - $workingCapital11 - $other11 + $borrowing11
    $terminalValue = $ownerCash11 / ($reviewRate - [decimal]$Outcome.TerminalGrowth)
    $pvTerminal = $terminalValue / $last.DiscountFactor
    $equityValue = $pvExplicit + $pvTerminal + $ExcessAssets
    $unflooredPerShare = $equityValue / $reviewShares
    $perShare = if ($unflooredPerShare -lt [decimal]0) { [decimal]0 } else { $unflooredPerShare }

    return [pscustomobject]@{
        Rows=$rows; PVExplicit=$pvExplicit; TerminalOwnerCash=$ownerCash11
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal; EquityValue=$equityValue
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
        MaxCashResidual=$maxCashResidual; MaxRollResidual=$maxRollResidual
    }
}

$published = [ordered]@{
    O1=D '155.15'; O2=D '106.56'; O3=D '92.04';
    O4=D '61.59'; O5=D '52.07'; O6=D '41.95'
}
$probabilities = [ordered]@{
    O1=D '0.31'; O2=D '0.38'; O3=D '0.11';
    O4=D '0.08'; O5=D '0.06'; O6=D '0.06'
}

$reviewResults = [ordered]@{}
$probabilitySum = [decimal]0
$weightedUnrounded = [decimal]0
$weightedRounded = [decimal]0

Write-Output ("Decimal test: {0:N2}" -f $test)
Write-Output ("Debt carrying/principal={0:N1}/{1:N1}; L={2:P6}; pre-valuation FCF={3:N2}; corrected excess assets={4:N2}" -f $carryingDebt,$grossDebt,$grossL,$preValuationFcf,$correctedExcessAssets)
Write-Output 'Final independent recomputation:'
foreach ($o in $outcomes) {
    $original = Invoke-ReviewDcf $o $carryingDebt $carryingIc $carryingL $filedExcessAssets
    $afterR1 = Invoke-ReviewDcf $o $grossDebt $grossIc $grossL $filedExcessAssets
    $final = Invoke-ReviewDcf $o $grossDebt $grossIc $grossL $correctedExcessAssets
    $reviewResults[$o.ID] = [pscustomobject]@{ Original=$original; AfterR1=$afterR1; Final=$final }

    $rounded = [decimal][math]::Round($final.PerShare,2,[MidpointRounding]::AwayFromZero)
    if ($rounded -ne $published[$o.ID]) { throw "Published value mismatch for $($o.ID): $rounded vs $($published[$o.ID])" }
    if ($final.MaxCashResidual -ne [decimal]0 -or $final.MaxRollResidual -ne [decimal]0) { throw "Schedule identity failure for $($o.ID)" }

    $probabilitySum += [decimal]$o.Probability
    $weightedUnrounded += [decimal]$o.Probability * $final.PerShare
    $weightedRounded += [decimal]$o.Probability * $rounded
    Write-Output ("{0}: original={1:N8}; R1={2:N8}; final={3:N8}; P1 revenue={4:N3}; P10 owner cash={5:N3}; PV explicit={6:N3}; PV terminal={7:N3}; equity={8:N3}" -f `
        $o.ID,$original.PerShare,$afterR1.PerShare,$final.PerShare,$final.Rows[0].Revenue,$final.Rows[9].OwnerCash,$final.PVExplicit,$final.PVTerminal,$final.EquityValue)
}

if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) { throw "Probability sum failed: $probabilitySum" }
$weightedRoundedToCent = [decimal][math]::Round($weightedRounded,2,[MidpointRounding]::AwayFromZero)
$weightedUnroundedToCent = [decimal][math]::Round($weightedUnrounded,2,[MidpointRounding]::AwayFromZero)
if ($weightedRoundedToCent -ne (D '109.28') -or $weightedUnroundedToCent -ne (D '109.28')) { throw "Weighted value mismatch" }
Write-Output ("Probability sum={0:N9}; weighted unrounded={1:N8}; weighted from table={2:N8}; both to cent={3:N2}" -f $probabilitySum,$weightedUnrounded,$weightedRounded,$weightedRoundedToCent)

# Validate the exact final JSON form and contents.
$json = @'
[
  {"name": "Systems leader", "probability": 0.31, "fair_value": 155.15},
  {"name": "Competitive parity", "probability": 0.38, "fair_value": 106.56},
  {"name": "Power bottleneck", "probability": 0.11, "fair_value": 92.04},
  {"name": "Buyer control", "probability": 0.08, "fair_value": 61.59},
  {"name": "Demand reset", "probability": 0.06, "fair_value": 52.07},
  {"name": "Execution fracture", "probability": 0.06, "fair_value": 41.95}
]
'@
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 6) { throw "JSON outcome count failed" }
$expectedNames = @('Systems leader','Competitive parity','Power bottleneck','Buyer control','Demand reset','Execution fracture')
$ids = @('O1','O2','O3','O4','O5','O6')
$jsonProbabilitySum = [decimal]0
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $keys = @($parsed[$i].PSObject.Properties.Name)
    if (($keys -join ',') -ne 'name,probability,fair_value') { throw "JSON fields failed at index ${i}: $($keys -join ',')" }
    if ($parsed[$i].name -ne $expectedNames[$i]) { throw "JSON name failed at index $i" }
    if ([decimal]$parsed[$i].probability -ne $probabilities[$ids[$i]]) { throw "JSON probability failed at index $i" }
    if ([decimal]$parsed[$i].fair_value -ne $published[$ids[$i]]) { throw "JSON fair value failed at index $i" }
    $jsonProbabilitySum += [decimal]$parsed[$i].probability
}
if ($jsonProbabilitySum -ne [decimal]1) { throw "JSON probability sum failed" }
Write-Output ("JSON parsed: outcomes={0}; fields exact=yes; probability sum={1:N9}; values match=yes" -f $parsed.Count,$jsonProbabilitySum)
Write-Output $json
