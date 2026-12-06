# CRWV refute-stage pre-fade-ratio sensitivity.
# Reuses the independently restated scenario inputs and decimal helpers from
# 04-refute-recompute.ps1; monetary amounts are USD billions.
$capturedSetupOutput = . .\04-refute-recompute.ps1

function Get-HoldValue {
    param($Outcome)
    [decimal[]]$revenue = @(0) * 10
    [decimal[]]$daRatio = @($Outcome.DaRatio)
    [decimal[]]$ebitdaRatio = @($Outcome.EbitdaRatio)
    [decimal[]]$otherRatio = @($Outcome.OtherRatio)
    [decimal[]]$capex = @(0) * 10
    [decimal[]]$wc = @(0) * 10
    [decimal]$fy27Revenue = $Outcome.ActiveGW[0] * $Outcome.RevPerGW[0]
    $revenue[0] = $Q4RevenueMid * $StubQ4Share + $fy27Revenue * $Fy2027Share
    1..9 | ForEach-Object { $revenue[$_] = $Outcome.ActiveGW[$_] * $Outcome.RevPerGW[$_] }
    [decimal]$period1Da = $Q3QuarterDa * $StubQ4Share + ($fy27Revenue * $daRatio[0]) * $Fy2027Share
    $daRatio[0] = $period1Da / $revenue[0]
    $capex[0] = $Q4CapexMid * $StubQ4Share + $Outcome.Fy27Capex * $Fy2027Share
    1..6 | ForEach-Object { $capex[$_] = $Outcome.CapexP2P7[$_ - 1] }
    0..6 | ForEach-Object { $wc[$_] = $Outcome.WcP1P7[$_] }
    [decimal]$capexRatio7 = $capex[6] / $revenue[6]
    [decimal]$wcRatio7 = $wc[6] / $revenue[6]
    7..9 | ForEach-Object {
        $daRatio[$_] = $daRatio[6]
        $ebitdaRatio[$_] = $ebitdaRatio[6]
        $otherRatio[$_] = $otherRatio[6]
        $capex[$_] = $revenue[$_] * $capexRatio7
        $wc[$_] = $revenue[$_] * $wcRatio7
    }

    [decimal]$debt = $OpeningDebt
    [decimal]$nol = $OpeningFederalNol
    [decimal]$df = 1
    [decimal]$pv = 0
    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$da = $revenue[$i] * $daRatio[$i]
        [decimal]$ebit = $revenue[$i] * ($ebitdaRatio[$i] - $daRatio[$i])
        [decimal]$interest = $debt * $Outcome.InterestRate[$i]
        [decimal]$pretax = $ebit - $interest
        $taxResult = Get-TaxAndNol -Pretax $pretax -Nol $nol
        $nol = $taxResult.Nol
        [decimal]$netIncome = $pretax - $taxResult.Tax
        [decimal]$netInvestment = $capex[$i] - $da + $wc[$i] + $revenue[$i] * $otherRatio[$i]
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCash = $netIncome - $netInvestment + $netBorrowing
        $debt += $netBorrowing
        $df *= ((Dec '1') + $R)
        $pv += $ownerCash / $df
    }

    [decimal]$terminalDf = 1
    [decimal]$terminalPvAt10 = 0
    [decimal]$terminalRevenue = $revenue[9]
    [decimal]$lastOwnerCash = 0
    for ($k = 1; $k -le 400; $k++) {
        $terminalRevenue *= ((Dec '1') + $G)
        [decimal]$da = $terminalRevenue * $daRatio[9]
        [decimal]$ebit = $terminalRevenue * ($ebitdaRatio[9] - $daRatio[9])
        [decimal]$interest = $debt * $Outcome.InterestRate[9]
        [decimal]$pretax = $ebit - $interest
        $taxResult = Get-TaxAndNol -Pretax $pretax -Nol $nol
        $nol = $taxResult.Nol
        [decimal]$netIncome = $pretax - $taxResult.Tax
        [decimal]$netInvestment = $terminalRevenue * ($capexRatio7 - $daRatio[9] + $wcRatio7 + $otherRatio[9])
        [decimal]$netBorrowing = $L * $netInvestment
        $lastOwnerCash = $netIncome - $netInvestment + $netBorrowing
        $debt += $netBorrowing
        $terminalDf *= ((Dec '1') + $R)
        $terminalPvAt10 += $lastOwnerCash / $terminalDf
    }
    [decimal]$tail = ($lastOwnerCash * ((Dec '1') + $G)) / ($R - $G)
    $terminalPvAt10 += $tail / $terminalDf
    [decimal]$unfloored = ($pv + $terminalPvAt10/$df + $ExcessAssets) / $Shares
    [decimal]$floored = $(if ($unfloored -gt 0) { $unfloored } else { Dec '0' })
    return [pscustomobject]@{ ID=$Outcome.ID; Floored=$floored; Unfloored=$unfloored }
}

Write-Output 'Corrected pre-fade-ratio sensitivities, including finance-lease debt:'
foreach ($outcome in $Outcomes) {
    $hold = Get-HoldValue $outcome
    Write-Output ('{0}: {1:N2} (unfloored {2:N2})' -f $hold.ID, $hold.Floored, $hold.Unfloored)
}
