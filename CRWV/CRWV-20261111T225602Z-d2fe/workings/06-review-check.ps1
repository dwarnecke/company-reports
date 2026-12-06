# Final review of the post-refute/post-compare CRWV outcomes.
# USD billions except shares and per-share values.
# Inputs are the corrected driver arrays produced in 04-refute-check.ps1.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'decimal addition failed' }
if (([decimal]10 / [decimal]4) -ne [decimal]2.5) { throw 'decimal division failed' }

# Load the recorded drivers and suppress that script's report. The calculations
# below use a separate implementation of the DCF formulas.
$null = . (Join-Path $PSScriptRoot '04-refute-check.ps1')

function AbsD([decimal]$x) { if ($x -lt 0) { return -$x }; return $x }
function RoundCent([decimal]$x) { [decimal]::Round($x, 2, [MidpointRounding]::AwayFromZero) }

function Review-OperatingDcf([object]$o) {
    [decimal]$debt = $OpeningDebt
    [decimal]$ic = $OpeningIc
    [decimal]$discount = 1
    [decimal]$pvExplicit = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$revenue = $o.Rev[$i]
        [decimal]$ebit = $revenue * $o.Margin[$i]
        [decimal]$interest = $debt * $o.Interest[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $o.Tax[$i] } else { 0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $o.Da[$i]
        [decimal]$capex = $revenue * $o.Capex[$i]
        [decimal]$workingCapital = $revenue * $o.Wc[$i]
        [decimal]$other = $revenue * $o.Other[$i]
        [decimal]$netInvestment = $capex - $da + $workingCapital + $other
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $workingCapital - $other + $netBorrowing

        $ic += $netInvestment
        $debt += $netBorrowing
        $discount *= 1 + $R
        [decimal]$pv = $ownerCash / $discount
        $pvExplicit += $pv

        $rows += [pscustomobject]@{
            Period = $i + 1
            Revenue = $revenue
            NetIncome = $netIncome
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash
            EndInvestedCapital = $ic
            EndDebt = $debt
            DiscountFactor = $discount
            PresentValue = $pv
        }
    }

    $last = $rows[-1]
    [decimal]$terminalRevenue = $last.Revenue * (1 + $o.G)
    [decimal]$terminalEbit = $terminalRevenue * $o.TermMargin
    [decimal]$terminalInterest = $last.EndDebt * $o.Interest[9]
    [decimal]$terminalPretax = $terminalEbit - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * [decimal]0.25 } else { 0 }
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax

    # R2 correction: stable invested capital and debt both grow at g.
    [decimal]$terminalNetInvestment = $o.G * $last.EndInvestedCapital
    [decimal]$terminalNetBorrowing = $L * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNetIncome - $terminalNetInvestment + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($R - $o.G)
    [decimal]$pvTerminal = $terminalValue / $last.DiscountFactor
    [decimal]$unfloored = $pvExplicit + $pvTerminal + $Excess
    [decimal]$equity = if ($unfloored -gt 0) { $unfloored } else { 0 }

    [pscustomobject]@{
        Rows = $rows
        PvExplicit = $pvExplicit
        PvTerminal = $pvTerminal
        Unfloored = $unfloored
        PerShare = $equity / $Shares
        TerminalRevenue = $terminalRevenue
        TerminalNetInvestment = $terminalNetInvestment
    }
}

function Review-DistressDcf {
    [decimal[]]$revenue = @(([decimal]19.930 - [decimal]4.836 / [decimal]92), [decimal]15)
    [decimal[]]$margin = @([decimal]0.16, [decimal]0.28)
    [decimal[]]$daRatio = @([decimal]0.40, [decimal]0.40)
    [decimal]$periodOneCapex = [decimal]19.930 * [decimal]0.33432 - [decimal]7.350 / [decimal]92
    [decimal]$periodTwoCapex = [decimal]15 * [decimal]0.15
    [decimal[]]$capex = @($periodOneCapex, $periodTwoCapex)
    [decimal[]]$wcRatio = @([decimal]0.05, [decimal]0.05)
    [decimal[]]$otherRatio = @([decimal]0.005, [decimal]0.005)
    [decimal[]]$interestRate = @([decimal]0.12, [decimal]0.14)
    [decimal[]]$borrowingRatio = @([decimal]-0.20, [decimal]-0.20)

    [decimal]$debt = $OpeningDebt
    [decimal]$discount = 1
    [decimal]$pv = 0
    for ($i = 0; $i -lt 2; $i++) {
        [decimal]$ebit = $revenue[$i] * $margin[$i]
        [decimal]$netIncome = $ebit - $debt * $interestRate[$i]
        [decimal]$da = $revenue[$i] * $daRatio[$i]
        [decimal]$wc = $revenue[$i] * $wcRatio[$i]
        [decimal]$other = $revenue[$i] * $otherRatio[$i]
        [decimal]$netBorrowing = $revenue[$i] * $borrowingRatio[$i]
        [decimal]$ownerCash = $netIncome + $da - $capex[$i] - $wc - $other + $netBorrowing
        $debt += $netBorrowing
        $discount *= 1 + $R
        $pv += $ownerCash / $discount
    }
    [decimal]$unfloored = $pv + $Excess
    [decimal]$equity = if ($unfloored -gt 0) { $unfloored } else { 0 }
    [pscustomobject]@{ Unfloored = $unfloored; PerShare = $equity / $Shares }
}

$review = [ordered]@{}
foreach ($o in $CorrectedOs) { $review[$o.Id] = Review-OperatingDcf $o }
$review['P5'] = Review-DistressDcf

$names = [ordered]@{
    P1 = 'Platform Flywheel'
    P2 = 'Fleet Harvest'
    P3 = 'Capital Treadmill'
    P4 = 'Capacity Mismatch'
    P5 = 'Debt Restructuring'
}
$descriptions = [ordered]@{
    P1 = 'Platform cross-sell and managed inference compound demand while financing remains available and margins fade to a no-excess-return terminal level.'
    P2 = 'Contracted infrastructure and older-GPU renewals produce cash as growth slows and the fleet is harvested.'
    P3 = 'Revenue grows, but repeated hardware replacement and constrained margins keep owner returns below the equity hurdle.'
    P4 = 'Capacity delivery and demand timing diverge, leaving underutilized assets and no residual common-equity value.'
    P5 = 'Debt service and refinancing fail, causing restructuring with no recovery for common shareholders.'
}
$probabilities = [ordered]@{ P1=[decimal]0.17; P2=[decimal]0.30; P3=[decimal]0.28; P4=[decimal]0.17; P5=[decimal]0.08 }

# Check independently recomputed values against the post-refute values.
foreach ($id in $names.Keys) {
    if ((AbsD ($review[$id].PerShare - $Corrected[$id].PerShare)) -gt [decimal]0.0000005) {
        throw "$id review value differs from post-refute value"
    }
}

[decimal]$probabilityTotal = 0
[decimal]$weightedUnrounded = 0
[decimal]$weightedDisplayed = 0
foreach ($id in $names.Keys) {
    $probabilityTotal += $probabilities[$id]
    $weightedUnrounded += $probabilities[$id] * $review[$id].PerShare
    $weightedDisplayed += $probabilities[$id] * (RoundCent $review[$id].PerShare)
}
if ((AbsD ($probabilityTotal - 1)) -gt [decimal]0.000000001) { throw 'probabilities do not sum to one' }

# Validate that the final runner JSON has exactly the requested schema and
# repeats the cent-rounded outcome table.
$json = @'
[
  {"id": "P1", "name": "Platform Flywheel", "description": "Platform cross-sell and managed inference compound demand while financing remains available and margins fade to a no-excess-return terminal level.", "probability": 0.17, "fair_value": 111.02},
  {"id": "P2", "name": "Fleet Harvest", "description": "Contracted infrastructure and older-GPU renewals produce cash as growth slows and the fleet is harvested.", "probability": 0.30, "fair_value": 66.41},
  {"id": "P3", "name": "Capital Treadmill", "description": "Revenue grows, but repeated hardware replacement and constrained margins keep owner returns below the equity hurdle.", "probability": 0.28, "fair_value": 2.85},
  {"id": "P4", "name": "Capacity Mismatch", "description": "Capacity delivery and demand timing diverge, leaving underutilized assets and no residual common-equity value.", "probability": 0.17, "fair_value": 0.00},
  {"id": "P5", "name": "Debt Restructuring", "description": "Debt service and refinancing fail, causing restructuring with no recovery for common shareholders.", "probability": 0.08, "fair_value": 0.00}
]
'@
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 5) { throw 'JSON outcome count' }
if (($parsed.id | Select-Object -Unique).Count -ne 5) { throw 'JSON IDs are not unique' }
$required = @('id','name','description','probability','fair_value')
foreach ($item in $parsed) {
    $keys = @($item.PSObject.Properties.Name)
    if ($keys.Count -ne $required.Count) { throw "$($item.id) JSON field count" }
    foreach ($key in $required) { if ($key -notin $keys) { throw "$($item.id) missing $key" } }
    if ($item.name -ne $names[$item.id]) { throw "$($item.id) JSON name" }
    if ([decimal]$item.probability -ne $probabilities[$item.id]) { throw "$($item.id) JSON probability" }
    if ([decimal]$item.fair_value -ne (RoundCent $review[$item.id].PerShare)) { throw "$($item.id) JSON value" }
}

Write-Output 'RECOMPUTATION'
foreach ($id in $names.Keys) {
    Write-Output ("{0}: prior={1:N6}; review={2:N6}; displayed={3:N2}" -f $id,$Corrected[$id].PerShare,$review[$id].PerShare,(RoundCent $review[$id].PerShare))
}
Write-Output ("Probability total={0:N12}" -f $probabilityTotal)
Write-Output ("Weighted from unrounded schedules={0:N6}; to cents={1:N2}" -f $weightedUnrounded,(RoundCent $weightedUnrounded))
Write-Output ("Weighted from displayed outcome values={0:N6}; to cents={1:N2}" -f $weightedDisplayed,(RoundCent $weightedDisplayed))
Write-Output 'APPLIED FINDING EFFECTS'
Write-Output ("R1 weighted={0:N6}" -f ($WTiming-$WOriginal))
Write-Output ("R2 weighted={0:N6}" -f ($WStable-$WTiming))
Write-Output ("R3 weighted={0:N6}" -f ($WCorrected-$WStable))
Write-Output 'JSON parse/schema/table match=PASS'
