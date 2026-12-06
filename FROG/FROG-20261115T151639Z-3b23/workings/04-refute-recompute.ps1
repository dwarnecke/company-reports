$ErrorActionPreference = 'Stop'

# Independent refutation-stage recomputation for JFrog (FROG).
# USD millions except per-share values. All arithmetic is [decimal].

$test = [decimal]7.50 / [decimal]3
if ($test -ne [decimal]2.50) { throw 'Decimal test failed.' }
Write-Output ('DECIMAL_TEST 7.50 / 3 = {0} PASS' -f $test)

# ----- Filing baseline inputs -----
$fy25 = [pscustomobject]@{
    Revenue=[decimal]531.840; NetIncome=[decimal]-71.819; DA=[decimal]24.503; Capex=[decimal]3.460
    AR=[decimal]-29.328; Prepaids=[decimal]-5.491; ContractCosts=[decimal]-15.069
    AP=[decimal]3.618; Accrued=[decimal]20.775; DeferredRevenue=[decimal]67.757
}
$m9_26 = [pscustomobject]@{
    Revenue=[decimal]496.919; NetIncome=[decimal]-5.879; DA=[decimal]15.142; Capex=[decimal]7.200
    AR=[decimal]-16.994; Prepaids=[decimal]-14.317; ContractCosts=[decimal]-24.260
    AP=[decimal]1.315; Accrued=[decimal]9.934; DeferredRevenue=[decimal]80.622
}
$m9_25 = [pscustomobject]@{
    Revenue=[decimal]386.534; NetIncome=[decimal]-56.609; DA=[decimal]18.931; Capex=[decimal]2.620
    AR=[decimal]-13.922; Prepaids=[decimal]-2.973; ContractCosts=[decimal]-6.661
    AP=[decimal]6.712; Accrued=[decimal]4.301; DeferredRevenue=[decimal]34.533
}

function Get-WcContribution([pscustomobject]$x) {
    $x.AR + $x.Prepaids + $x.ContractCosts + $x.AP + $x.Accrued + $x.DeferredRevenue
}

$ttmRevenue = $fy25.Revenue + $m9_26.Revenue - $m9_25.Revenue
$ttmNi = $fy25.NetIncome + $m9_26.NetIncome - $m9_25.NetIncome
$ttmDa = $fy25.DA + $m9_26.DA - $m9_25.DA
$ttmCapex = $fy25.Capex + $m9_26.Capex - $m9_25.Capex
$ttmWcContribution = (Get-WcContribution $fy25) + (Get-WcContribution $m9_26) - (Get-WcContribution $m9_25)
$ttmWcInvestment = -$ttmWcContribution
$ttmOwnerCash = $ttmNi + $ttmDa - $ttmCapex - $ttmWcInvestment
Write-Output ('TTM revenue={0:F3} NI={1:F3} D&A={2:F3} capex={3:F3} WC_investment={4:F3} owner_cash={5:F3}' -f
    $ttmRevenue,$ttmNi,$ttmDa,$ttmCapex,$ttmWcInvestment,$ttmOwnerCash)
Write-Output ('TTM_INPUTS FY25_WC_investment={0:F3} 9M26_WC_investment={1:F3} 9M25_WC_investment={2:F3}' -f
    (-(Get-WcContribution $fy25)),(-(Get-WcContribution $m9_26)),(-(Get-WcContribution $m9_25)))

# ----- Common valuation inputs, independently keyed from the sources/model register -----
$treasury = [decimal]0.0515
$erp = [decimal]0.0441
$r = $treasury + $erp
$shares = [decimal]124.621715 + [decimal]8.050150 + [decimal]0.761775 + [decimal]0.251452
$minimumOperatingCash = [decimal]75.000
$excessAssets = [decimal]75.187 + [decimal]805.701 - $minimumOperatingCash
$debt = [decimal]0
$openingOperatingAssets = $minimumOperatingCash + [decimal]136.951 + [decimal]30.598 + [decimal]50.225 +
    [decimal]30.181 + [decimal]9.947 + [decimal]27.541 + [decimal]371.512 + [decimal]109.291 + [decimal]11.622
$openingOperatingLiabilities = [decimal]15.478 + [decimal]88.780 + [decimal]9.246 + [decimal]102.768 +
    [decimal]387.922 + [decimal]34.704 + [decimal]9.810
$openingIc = $openingOperatingAssets - $openingOperatingLiabilities
$L = $debt / $openingIc
$fy26Revenue = [decimal]681.000
$q4FutureRevenue = [decimal]92.000
$stubDays = [decimal]46
$currentDays = [decimal]319
$yearDays = [decimal]365
$openingNol = [decimal]239.700
$minimumForeignTax = [decimal]0.005
$taxRate = [decimal]0.20
Write-Output ('CONSTANTS r={0:P4} shares={1:F6} excess_assets={2:F3} opening_IC={3:F3} debt={4:F3} L={5:P4}' -f
    $r,$shares,$excessAssets,$openingIc,$debt,$L)
$filingP1Da = ([decimal]2.607 * [decimal]46 / [decimal]92) +
    ([decimal]10.117 * [decimal]319 / [decimal]365) +
    (([decimal]4.038 - [decimal]3.021) * [decimal]4)
Write-Output ('SOURCE_TEST filing_based_P1_DA={0:F3}' -f $filingP1Da)

$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='AI control plane'; Probability=[decimal]0.30; G=[decimal]0.040; Modeled=[decimal]35.5349
        Growth=@([decimal]0.20,[decimal]0.18,[decimal]0.16,[decimal]0.14,[decimal]0.12,[decimal]0.10,[decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.06)
        Op=@([decimal]0.025,[decimal]0.060,[decimal]0.100,[decimal]0.135,[decimal]0.16875,[decimal]0.185,[decimal]0.200,[decimal]0.215,[decimal]0.225,[decimal]0.23125)
        DA=@([decimal]0.020,[decimal]0.018,[decimal]0.017,[decimal]0.016,[decimal]0.015,[decimal]0.015,[decimal]0.016,[decimal]0.018,[decimal]0.019,[decimal]0.020)
        Capex=@([decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.017,[decimal]0.019,[decimal]0.021,[decimal]0.023,[decimal]0.025)
        WC=@([decimal]-0.045,[decimal]-0.042,[decimal]-0.040,[decimal]-0.038,[decimal]-0.035,[decimal]-0.030,[decimal]-0.025,[decimal]-0.015,[decimal]-0.005,[decimal]0.005)
    },
    [pscustomobject]@{
        Id='O2'; Name='Artifact specialist'; Probability=[decimal]0.50; G=[decimal]0.030; Modeled=[decimal]18.8232
        Growth=@([decimal]0.15,[decimal]0.13,[decimal]0.11,[decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.04,[decimal]0.04)
        Op=@([decimal]0.005,[decimal]0.030,[decimal]0.055,[decimal]0.080,[decimal]0.10625,[decimal]0.120,[decimal]0.130,[decimal]0.140,[decimal]0.150,[decimal]0.15625)
        DA=@([decimal]0.020,[decimal]0.018,[decimal]0.017,[decimal]0.016,[decimal]0.015,[decimal]0.015,[decimal]0.016,[decimal]0.018,[decimal]0.019,[decimal]0.020)
        Capex=@([decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.017,[decimal]0.019,[decimal]0.021,[decimal]0.023,[decimal]0.025)
        WC=@([decimal]-0.040,[decimal]-0.038,[decimal]-0.035,[decimal]-0.032,[decimal]-0.030,[decimal]-0.025,[decimal]-0.020,[decimal]-0.010,[decimal]0.000,[decimal]0.005)
    },
    [pscustomobject]@{
        Id='O3'; Name='Suite displacement'; Probability=[decimal]0.20; G=[decimal]0.025; Modeled=[decimal]4.4196
        Growth=@([decimal]0.05,[decimal]0.02,[decimal]0.00,[decimal]-0.03,[decimal]-0.05,[decimal]-0.03,[decimal]0.00,[decimal]0.02,[decimal]0.03,[decimal]0.03)
        Op=@([decimal]-0.075,[decimal]-0.095,[decimal]-0.105,[decimal]-0.110,[decimal]-0.115,[decimal]-0.090,[decimal]-0.050,[decimal]-0.010,[decimal]0.015,[decimal]0.035)
        DA=@([decimal]0.020,[decimal]0.018,[decimal]0.017,[decimal]0.016,[decimal]0.015,[decimal]0.015,[decimal]0.016,[decimal]0.018,[decimal]0.019,[decimal]0.020)
        Capex=@([decimal]0.015,[decimal]0.014,[decimal]0.013,[decimal]0.012,[decimal]0.010,[decimal]0.010,[decimal]0.012,[decimal]0.015,[decimal]0.018,[decimal]0.020)
        WC=@([decimal]-0.030,[decimal]-0.020,[decimal]-0.010,[decimal]0.000,[decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.010)
    }
)

function Get-Case {
    param(
        [pscustomobject]$O,
        [bool]$HoldPeriod5AfterPeriod5=$false,
        [bool]$DisallowNol=$false,
        [bool]$UseFilingP1Da=$false
    )

    $calendarRevenue = @()
    $prior = $fy26Revenue
    foreach ($growth in $O.Growth) {
        $prior *= ([decimal]1 + $growth)
        $calendarRevenue += $prior
    }
    $revenue = @()
    $revenue += $q4FutureRevenue + $calendarRevenue[0] * $currentDays / $yearDays
    for ($i=1; $i -lt 10; $i++) {
        $revenue += $calendarRevenue[$i-1] * $stubDays / $yearDays + $calendarRevenue[$i] * $currentDays / $yearDays
    }

    $nol = if ($DisallowNol) { [decimal]0 } else { $openingNol }
    $rows = @()
    $factor = [decimal]1
    $pvExplicit = [decimal]0
    $ic = $openingIc
    $maxRollDifference = [decimal]0

    for ($i=0; $i -lt 10; $i++) {
        $ratioIndex = if ($HoldPeriod5AfterPeriod5 -and $i -gt 4) { 4 } else { $i }
        $rev = [decimal]$revenue[$i]
        $ebit = $rev * $O.Op[$ratioIndex]
        $positive = if ($ebit -gt 0) { $ebit } else { [decimal]0 }
        $nolUsed = if ($positive -lt $nol) { $positive } else { $nol }
        $taxable = $positive - $nolUsed
        $tax = $rev * $minimumForeignTax + $taxable * $taxRate
        $nol -= $nolUsed
        $nopat = $ebit - $tax
        $da = $rev * $O.DA[$ratioIndex]
        if ($UseFilingP1Da -and $i -eq 0) {
            # Remaining 2026 and 319/365 of disclosed 2027 acquired-intangible amortization,
            # plus annualized Q3 PP&E depreciation: (4.038 total D&A - 3.021 acquired amortization)*4.
            $da = $filingP1Da
        }
        $capex = $rev * $O.Capex[$ratioIndex]
        $wc = $rev * $O.WC[$ratioIndex]
        $netInvestment = $capex - $da + $wc
        $netBorrowing = $L * $netInvestment
        $ownerCash = $nopat + $da - $capex - $wc + $netBorrowing
        $openingThisIc = $ic
        $ic += $netInvestment
        $rollCheck = $ic - ($openingThisIc + $netInvestment)
        $absoluteRollCheck = if ($rollCheck -lt [decimal]0) { -$rollCheck } else { $rollCheck }
        if ($absoluteRollCheck -gt $maxRollDifference) { $maxRollDifference = $absoluteRollCheck }
        $factor *= ([decimal]1 + $r)
        $pv = $ownerCash / $factor
        $pvExplicit += $pv
        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$rev; Ebit=$ebit; Tax=$tax; Nopat=$nopat; DA=$da; Capex=$capex
            WC=$wc; NetInvestment=$netInvestment; OwnerCash=$ownerCash; IC=$ic; PV=$pv; Nol=$nol
        }
    }

    $terminalIndex = if ($HoldPeriod5AfterPeriod5) { 4 } else { 9 }
    $last = $rows[9]
    $terminalRevenue = $last.Revenue * ([decimal]1 + $O.G)
    $terminalEbit = $terminalRevenue * $O.Op[$terminalIndex]
    $terminalPositive = if ($terminalEbit -gt 0) { $terminalEbit } else { [decimal]0 }
    $terminalNolUsed = if ($terminalPositive -lt $nol) { $terminalPositive } else { $nol }
    $terminalTaxable = $terminalPositive - $terminalNolUsed
    $terminalTax = $terminalRevenue * $minimumForeignTax + $terminalTaxable * $taxRate
    $terminalNopat = $terminalEbit - $terminalTax
    $terminalDa = $terminalRevenue * $O.DA[$terminalIndex]
    $terminalCapex = $terminalRevenue * $O.Capex[$terminalIndex]
    $terminalWc = $terminalRevenue * $O.WC[$terminalIndex]
    $terminalInvestment = $terminalCapex - $terminalDa + $terminalWc
    $terminalOwnerCash = $terminalNopat + $terminalDa - $terminalCapex - $terminalWc
    $terminalIc = $last.IC + $terminalInvestment
    $tv = $terminalOwnerCash / ($r - $O.G)
    $pvTv = $tv / $factor
    $unfloored = $pvExplicit + $pvTv + $excessAssets
    $floored = if ($unfloored -gt 0) { $unfloored } else { [decimal]0 }
    $perShare = $floored / $shares

    $reinvestmentRate = if ($terminalNopat -ne 0) { $terminalInvestment / $terminalNopat } else { $null }
    $formulaRoc = if (($null -ne $reinvestmentRate) -and ($reinvestmentRate -ne 0)) { $O.G / $reinvestmentRate } else { $null }
    # Period-10 investment equals IC10-IC9 and funds the following steady-state NOPAT increment.
    $p10IcChange = $rows[9].IC - $rows[8].IC
    $incrementalNopat = $terminalNopat - $rows[9].Nopat
    $balanceSheetNewCapitalRoc = if ($p10IcChange -ne 0) { $incrementalNopat / $p10IcChange } else { $null }

    [pscustomobject]@{
        Id=$O.Id; Rows=$rows; PvExplicit=$pvExplicit; TV=$tv; PvTV=$pvTv; Unfloored=$unfloored
        PerShare=$perShare; TerminalOwnerCash=$terminalOwnerCash; TerminalNopat=$terminalNopat
        TerminalDA=$terminalDa; TerminalCapex=$terminalCapex; TerminalWC=$terminalWc
        TerminalInvestment=$terminalInvestment; FormulaRoc=$formulaRoc; BalanceSheetNewCapitalRoc=$balanceSheetNewCapitalRoc
        MaxRollDifference=$maxRollDifference
    }
}

$baseCases = @()
$holdCases = @()
$noNolCases = @()
$filingP1DaCases = @()
$probabilitySum = [decimal]0
$weightedModeled = [decimal]0
$weightedRecomputed = [decimal]0
$weightedNoNol = [decimal]0
$weightedHold = [decimal]0
$weightedHoldNoNol = [decimal]0
$weightedFilingP1Da = [decimal]0
$weightedNoNolFilingP1Da = [decimal]0
$holdNoNolCases = @()
$noNolFilingP1DaCases = @()

foreach ($o in $outcomes) {
    $base = Get-Case -O $o
    $hold = Get-Case -O $o -HoldPeriod5AfterPeriod5 $true
    $noNol = Get-Case -O $o -DisallowNol $true
    $filingDa = Get-Case -O $o -UseFilingP1Da $true
    $holdNoNol = Get-Case -O $o -HoldPeriod5AfterPeriod5 $true -DisallowNol $true
    $noNolFilingDa = Get-Case -O $o -DisallowNol $true -UseFilingP1Da $true
    $baseCases += $base; $holdCases += $hold; $noNolCases += $noNol; $filingP1DaCases += $filingDa
    $holdNoNolCases += $holdNoNol; $noNolFilingP1DaCases += $noNolFilingDa
    $probabilitySum += $o.Probability
    $weightedModeled += $o.Probability * $o.Modeled
    $weightedRecomputed += $o.Probability * $base.PerShare
    $weightedNoNol += $o.Probability * $noNol.PerShare
    $weightedHold += $o.Probability * $hold.PerShare
    $weightedHoldNoNol += $o.Probability * $holdNoNol.PerShare
    $weightedFilingP1Da += $o.Probability * $filingDa.PerShare
    $weightedNoNolFilingP1Da += $o.Probability * $noNolFilingDa.PerShare
    Write-Output (('CASE {0} modeled={1:F4} recomputed={2:F4} difference={3:F4} full_P5_hold={4:F4} full_P5_unfloored={5:F4} no_NOL={6:F4} ' +
        'filing_P1_DA={7:F4} formula_ROC={8} BS_new_capital_ROC={9} roll_difference={10:F12}') -f
        $o.Id,$o.Modeled,$base.PerShare,($base.PerShare-$o.Modeled),$hold.PerShare,($hold.Unfloored/$shares),$noNol.PerShare,$filingDa.PerShare,
        $(if ($null -eq $base.FormulaRoc) {'NM'} else {$base.FormulaRoc.ToString('P4')}),
        $(if ($null -eq $base.BalanceSheetNewCapitalRoc) {'NM'} else {$base.BalanceSheetNewCapitalRoc.ToString('P4')}),
        $base.MaxRollDifference)
    $p1 = $base.Rows[0]
    Write-Output (('AUDIT {0} P1_revenue={1:F3} P1_margin={2:P4} P1_DA={3:F3} P1_capex={4:F3} P1_tax={5:F3} ' +
        'PV_explicit={6:F3} TV={7:F3} PV_TV={8:F3} equity={9:F3} terminal_NI={10:F3} terminal_investment={11:F3}') -f
        $o.Id,$p1.Revenue,($p1.Ebit/$p1.Revenue),$p1.DA,$p1.Capex,$p1.Tax,$base.PvExplicit,$base.TV,$base.PvTV,
        $base.Unfloored,$base.TerminalNopat,$base.TerminalInvestment)
}

Write-Output ('CHECK r={0:P4} probability={1:F12} weighted_modeled={2:F4} weighted_recomputed={3:F4} weighted_no_NOL={4:F4}' -f
    $r,$probabilitySum,$weightedModeled,$weightedRecomputed,$weightedNoNol)
Write-Output ('WEIGHTED full_hold={0:F4} full_hold_no_NOL={1:F4} filing_P1_DA={2:F4} no_NOL_plus_filing_P1_DA={3:F4}' -f
    $weightedHold,$weightedHoldNoNol,$weightedFilingP1Da,$weightedNoNolFilingP1Da)
$reportedHoldO1 = [decimal]34.9502
$reportedHoldO2 = [decimal]18.8232
$reportedHoldO3 = [decimal]0
$reportedHoldWeighted = [decimal]0.30 * $reportedHoldO1 + [decimal]0.50 * $reportedHoldO2 + [decimal]0.20 * $reportedHoldO3
$reportedHoldO3Unfloored = [decimal]-0.0223
Write-Output ('SENSITIVITY_CORRECTION O1={0:F4} O2={1:F4} O3_floored={2:F4} O3_unfloored={3:F4} weighted={4:F4}' -f
    ($holdCases[0].PerShare-$reportedHoldO1),($holdCases[1].PerShare-$reportedHoldO2),
    ($holdCases[2].PerShare-$reportedHoldO3),(($holdCases[2].Unfloored/$shares)-$reportedHoldO3Unfloored),
    ($weightedHold-$reportedHoldWeighted))
Write-Output ('REPATRIATION_BOUND per_share={0:F4}' -f (-([decimal]2.000/$shares)))
$q3WcContribution = (Get-WcContribution $m9_26) -
    ([decimal]-15.931 + [decimal]-8.467 + [decimal]-10.634 + [decimal]-6.069 + [decimal]16.257 + [decimal]43.763)
$q3WcInvestment = -$q3WcContribution
$q3NormalizedOwnerCash = [decimal]6.553 - [decimal]8.091 - [decimal]3.612 +
    [decimal]4.038 - [decimal]2.823 - $q3WcInvestment
$balanceSheetStubProxy = $q3NormalizedOwnerCash * [decimal]46 / [decimal]92
Write-Output ('BALANCE_SHEET_STUB_PROXY Q3_WC_investment={0:F3} Q3_normalized_owner_cash={1:F3} 46_day_amount={2:F3} per_share={3:F4}' -f
    $q3WcInvestment,$q3NormalizedOwnerCash,$balanceSheetStubProxy,($balanceSheetStubProxy/$shares))
if ($probabilitySum -ne [decimal]1) { throw 'Probability total failed.' }

# Correctly recomputed effects for the non-applied assumption tests.
for ($i=0; $i -lt $outcomes.Count; $i++) {
    Write-Output ('EFFECT {0} full_hold={1:F4} no_NOL={2:F4} filing_P1_DA={3:F4}' -f $outcomes[$i].Id,
        ($holdCases[$i].PerShare-$baseCases[$i].PerShare),
        ($noNolCases[$i].PerShare-$baseCases[$i].PerShare),
        ($filingP1DaCases[$i].PerShare-$baseCases[$i].PerShare))
    Write-Output ('CORRECTED {0} no_NOL={1:F4} no_NOL_full_hold={2:F4} no_NOL_full_hold_unfloored={3:F4} no_NOL_plus_filing_P1_DA={4:F4}' -f
        $outcomes[$i].Id,$noNolCases[$i].PerShare,$holdNoNolCases[$i].PerShare,
        ($holdNoNolCases[$i].Unfloored/$shares),$noNolFilingP1DaCases[$i].PerShare)
    Write-Output ('CORRECTED_DETAIL {0} PV_explicit={1:F3} TV={2:F3} PV_TV={3:F3} equity={4:F3} terminal_NI={5:F3} terminal_investment={6:F3} formula_ROC={7} BS_new_capital_ROC={8}' -f
        $outcomes[$i].Id,$noNolCases[$i].PvExplicit,$noNolCases[$i].TV,$noNolCases[$i].PvTV,
        $noNolCases[$i].Unfloored,$noNolCases[$i].TerminalNopat,$noNolCases[$i].TerminalInvestment,
        $(if ($null -eq $noNolCases[$i].FormulaRoc) {'NM'} else {$noNolCases[$i].FormulaRoc.ToString('P4')}),
        $(if ($null -eq $noNolCases[$i].BalanceSheetNewCapitalRoc) {'NM'} else {$noNolCases[$i].BalanceSheetNewCapitalRoc.ToString('P4')}))
    $correctedP1 = $noNolCases[$i].Rows[0]
    Write-Output ('CORRECTED_P1_BRIDGE {0} EBIT={1:F3} tax={2:F3} NI={3:F3} DA={4:F3} capex={5:F3} WC_investment={6:F3} other=0.000 borrowing=0.000 owner_cash={7:F3}' -f
        $outcomes[$i].Id,$correctedP1.Ebit,$correctedP1.Tax,$correctedP1.Nopat,$correctedP1.DA,
        $correctedP1.Capex,$correctedP1.WC,$correctedP1.OwnerCash)
    Write-Output ('CORRECTED_TERMINAL_BRIDGE {0} NI={1:F3} DA={2:F3} capex={3:F3} WC_investment={4:F3} other=0.000 borrowing=0.000 owner_cash={5:F3}' -f
        $outcomes[$i].Id,$noNolCases[$i].TerminalNopat,$noNolCases[$i].TerminalDA,$noNolCases[$i].TerminalCapex,
        $noNolCases[$i].TerminalWC,$noNolCases[$i].TerminalOwnerCash)
}
