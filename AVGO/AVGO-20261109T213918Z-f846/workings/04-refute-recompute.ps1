$ErrorActionPreference = 'Stop'

# Refute-stage independent recomputation. Currency is USD millions except
# per-share amounts. This imports only the model's stated inputs, then rebuilds
# the statements and DCF without using its solved owner-cash-flow schedules.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

[decimal]$known = [decimal]7 * [decimal]8
if ($known -ne [decimal]56) { throw 'Decimal arithmetic smoke test failed.' }

function Get-RefuteDiscountFactor([decimal]$Rate, [int]$Period) {
    [decimal]$factor = 1
    foreach ($unused in 1..$Period) {
        $factor = $factor * ([decimal]1 + $Rate)
    }
    return $factor
}

function Invoke-RefuteModel($Outcome, [decimal]$DiscountRate, [bool]$NoBorrowing, [bool]$HoldP5Ratios) {
    [decimal]$nwcOpen = $openingNwc
    [decimal]$ppeOpen = $openingPpe
    [decimal]$intangOpen = $openingIntangibles
    [decimal]$debtOpen = $openingDebt
    [decimal]$pv = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [int]$period = $i + 1
        [int]$ratioIndex = if ($HoldP5Ratios -and $period -gt 5) { 4 } else { $i }

        if ($Outcome.RestructureYear -gt 0 -and $period -gt $Outcome.RestructureYear) {
            $rows += [pscustomobject]@{Period=$period; Revenue=[decimal]0; Ebit=[decimal]0; EbitRate=[decimal]0; Interest=[decimal]0; SpecialLoss=[decimal]0; Tax=[decimal]0; NetIncome=[decimal]0; DA=[decimal]0; Capex=[decimal]0; Nwc=[decimal]0; WCInvestment=[decimal]0; NetInvestment=[decimal]0; NetBorrowing=[decimal]0; OwnerCash=[decimal]0; Ppe=[decimal]0; Intangibles=[decimal]0; Debt=[decimal]0; InvestedCapital=[decimal]0}
            continue
        }

        [decimal]$revenue = $Outcome.Ai[$i] + $Outcome.NonAi[$i] + $Outcome.Software[$i]
        [decimal]$grossProfit = $revenue * $Outcome.Gross[$ratioIndex]
        [decimal]$ebitRate = $Outcome.Ebit[$ratioIndex]
        [decimal]$ebit = $revenue * $ebitRate
        if ($ebit -gt $grossProfit) { throw "$($Outcome.Id) period $period EBIT exceeds gross profit." }

        [decimal]$interest = $debtOpen * $interestRates[$i]
        [decimal]$specialLoss = if ($period -eq $Outcome.SpecialLossYear) { $Outcome.SpecialLoss } else { [decimal]0 }
        [decimal]$pretax = $ebit - $interest - $specialLoss
        [decimal]$taxRate = if ($HoldP5Ratios -and $period -gt 5) { $taxRates[4] } else { $taxRates[$i] }
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
        [decimal]$netIncome = $pretax - $tax

        [decimal]$capexRate = $Outcome.Capex[$ratioIndex]
        [decimal]$capex = $revenue * $capexRate
        [decimal]$depreciation = ($ppeOpen * [decimal]'0.20') + ($capex * [decimal]'0.05')
        if ($depreciation -gt ($ppeOpen + $capex)) { $depreciation = $ppeOpen + $capex }
        [decimal]$amortization = $amortizationSchedule[$i]
        if ($amortization -gt $intangOpen) { $amortization = $intangOpen }
        [decimal]$da = $depreciation + $amortization

        [decimal]$nwcRate = $Outcome.Nwc[$ratioIndex]
        [decimal]$nwcClose = $revenue * $nwcRate
        [decimal]$wcInvestment = $nwcClose - $nwcOpen
        [decimal]$netInvestment = $capex - $da + $wcInvestment
        [decimal]$netBorrowing = if ($NoBorrowing) { [decimal]0 } else { $L * $netInvestment }
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment + $netBorrowing

        [decimal]$ppeClose = $ppeOpen + $capex - $depreciation
        [decimal]$intangClose = $intangOpen - $amortization
        [decimal]$debtClose = $debtOpen + $netBorrowing
        [decimal]$investedCapital = $openingOperatingCash + $nwcClose + $ppeClose + $intangClose + $openingGoodwill + $openingOtherNetLongTerm

        [decimal]$receipt = if ($Outcome.RestructureYear -gt 0 -and $period -ge $Outcome.RestructureYear) { [decimal]0 } else { $ownerCash }
        $pv += $receipt / (Get-RefuteDiscountFactor $DiscountRate $period)

        $rows += [pscustomobject]@{Period=$period; Revenue=$revenue; Ebit=$ebit; EbitRate=$ebitRate; Interest=$interest; SpecialLoss=$specialLoss; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; Nwc=$nwcClose; WCInvestment=$wcInvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; Ppe=$ppeClose; Intangibles=$intangClose; Debt=$debtClose; InvestedCapital=$investedCapital}

        # Independent roll-forward identities.
        if (($ppeOpen + $capex - $depreciation) -ne $ppeClose) { throw 'PPE roll-forward failed.' }
        if (($intangOpen - $amortization) -ne $intangClose) { throw 'Intangible roll-forward failed.' }
        if (($debtOpen + $netBorrowing) -ne $debtClose) { throw 'Debt roll-forward failed.' }
        if (($investedCapital - ($openingOperatingCash + $nwcClose + $ppeClose + $intangClose + $openingGoodwill + $openingOtherNetLongTerm)) -ne 0) { throw 'Invested-capital sum failed.' }

        $nwcOpen = $nwcClose
        $ppeOpen = $ppeClose
        $intangOpen = $intangClose
        $debtOpen = $debtClose
    }

    [decimal]$terminalValue = 0
    $terminal = $null
    if ($Outcome.RestructureYear -eq 0) {
        $p10 = $rows[9]
        [decimal]$revenue11 = $p10.Revenue * ([decimal]1 + $g)
        [decimal]$ebit11 = $revenue11 * $p10.EbitRate
        [decimal]$interest11 = $p10.Debt * $interestRates[9]
        [decimal]$pretax11 = $ebit11 - $interest11
        [decimal]$tax11 = if ($pretax11 -gt 0) { $pretax11 * $taxRates[9] } else { [decimal]0 }
        [decimal]$netIncome11 = $pretax11 - $tax11
        [decimal]$capex11 = $revenue11 * $Outcome.Capex[9]
        [decimal]$depreciation11 = ($p10.Ppe * [decimal]'0.20') + ($capex11 * [decimal]'0.05')
        if ($depreciation11 -gt ($p10.Ppe + $capex11)) { $depreciation11 = $p10.Ppe + $capex11 }
        [decimal]$nwc11 = $revenue11 * $Outcome.Nwc[9]
        [decimal]$wcInvestment11 = $nwc11 - $p10.Nwc
        [decimal]$netInvestment11 = $capex11 - $depreciation11 + $wcInvestment11
        [decimal]$netBorrowing11 = if ($NoBorrowing) { [decimal]0 } else { $L * $netInvestment11 }
        [decimal]$ownerCash11 = $netIncome11 + $depreciation11 - $capex11 - $wcInvestment11 + $netBorrowing11
        $terminalValue = $ownerCash11 / ($DiscountRate - $g)
        $pv += $terminalValue / (Get-RefuteDiscountFactor $DiscountRate 10)

        [decimal]$ppe11 = $p10.Ppe + $capex11 - $depreciation11
        [decimal]$ic11 = $openingOperatingCash + $nwc11 + $ppe11 + $p10.Intangibles + $openingGoodwill + $openingOtherNetLongTerm
        [decimal]$nopat10 = $p10.Ebit * ([decimal]1 - $taxRates[9])
        [decimal]$nopat11 = $ebit11 * ([decimal]1 - $taxRates[9])
        [decimal]$reinvestmentRate = if ($nopat11 -ne 0) { $netInvestment11 / $nopat11 } else { [decimal]0 }
        [decimal]$impliedRonic = if ($reinvestmentRate -ne 0) { $g / $reinvestmentRate } else { [decimal]0 }
        [decimal]$balanceRonic = if (($ic11 - $p10.InvestedCapital) -ne 0) { ($nopat11 - $nopat10) / ($ic11 - $p10.InvestedCapital) } else { [decimal]0 }
        $terminal = [pscustomobject]@{Revenue=$revenue11; Ebit=$ebit11; DA=$depreciation11; Capex=$capex11; WCInvestment=$wcInvestment11; NetInvestment=$netInvestment11; NetBorrowing=$netBorrowing11; OwnerCash=$ownerCash11; TV=$terminalValue; InvestedCapital=$ic11; Nopat=$nopat11; ReinvestmentRate=$reinvestmentRate; ImpliedRonic=$impliedRonic; BalanceRonic=$balanceRonic}
    }

    [decimal]$equityUnfloored = $pv + $excessAssets
    [decimal]$equity = if ($equityUnfloored -gt 0) { $equityUnfloored } else { [decimal]0 }
    return [pscustomobject]@{Rows=$rows; Terminal=$terminal; PvFuture=$pv; EquityUnfloored=$equityUnfloored; Equity=$equity; PerShare=($equity/$shares); TerminalValue=$terminalValue}
}

function Invoke-OwnerMarginCheck($Outcome, [bool]$HoldP5) {
    # Independent reconstruction of the published valuation convention: the
    # Weigh-stage owner-cash margin is the economic driver and EBIT is the
    # balancing amount. No modeled schedule row is imported.
    [decimal]$nwcOpen = $openingNwc
    [decimal]$ppeOpen = $openingPpe
    [decimal]$intangOpen = $openingIntangibles
    [decimal]$debtOpen = $openingDebt
    [decimal]$pv = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [int]$period = $i + 1
        [int]$ratioIndex = if ($HoldP5 -and $period -gt 5) { 4 } else { $i }
        if ($Outcome.RestructureYear -gt 0 -and $period -gt $Outcome.RestructureYear) {
            $rows += [pscustomobject]@{Period=$period; Revenue=[decimal]0; Ebit=[decimal]0; EbitRate=[decimal]0; NetIncome=[decimal]0; DA=[decimal]0; Capex=[decimal]0; Nwc=[decimal]0; WCInvestment=[decimal]0; NetInvestment=[decimal]0; NetBorrowing=[decimal]0; OwnerCash=[decimal]0; Ppe=[decimal]0; Intangibles=[decimal]0; Debt=[decimal]0; InvestedCapital=[decimal]0}
            continue
        }

        [decimal]$revenue = $Outcome.Ai[$i] + $Outcome.NonAi[$i] + $Outcome.Software[$i]
        [decimal]$capex = $revenue * $Outcome.Capex[$ratioIndex]
        [decimal]$depreciation = ($ppeOpen * [decimal]'0.20') + ($capex * [decimal]'0.05')
        if ($depreciation -gt ($ppeOpen + $capex)) { $depreciation = $ppeOpen + $capex }
        [decimal]$amortization = $amortizationSchedule[$i]
        if ($amortization -gt $intangOpen) { $amortization = $intangOpen }
        [decimal]$da = $depreciation + $amortization
        [decimal]$nwcClose = $revenue * $Outcome.Nwc[$ratioIndex]
        [decimal]$wcInvestment = $nwcClose - $nwcOpen
        [decimal]$netInvestment = $capex - $da + $wcInvestment
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$interest = $debtOpen * $interestRates[$i]
        [decimal]$specialLoss = if ($period -eq $Outcome.SpecialLossYear) { $Outcome.SpecialLoss } else { [decimal]0 }

        [decimal]$ebit = 0
        [decimal]$netIncome = 0
        [decimal]$ownerCash = 0
        if ($Outcome.Id -ne 'O10') {
            [decimal]$targetOwnerCash = $revenue * $Outcome.OwnerMargin[$ratioIndex]
            [decimal]$bridgeBeforeNi = $da - $capex - $wcInvestment + $netBorrowing
            $netIncome = $targetOwnerCash - $bridgeBeforeNi
            [decimal]$taxRate = if ($HoldP5 -and $period -gt 5) { $taxRates[4] } else { $taxRates[$i] }
            [decimal]$pretax = if ($netIncome -gt 0) { $netIncome / ([decimal]1 - $taxRate) } else { $netIncome }
            $ebit = $pretax + $interest + $specialLoss
            $ownerCash = $netIncome + $bridgeBeforeNi
        } else {
            $ebit = $revenue * $Outcome.Ebit[$i]
            [decimal]$pretax = $ebit - $interest - $specialLoss
            [decimal]$taxRate = if ($HoldP5 -and $period -gt 5) { $taxRates[4] } else { $taxRates[$i] }
            [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
            $netIncome = $pretax - $tax
            $ownerCash = $netIncome + $da - $capex - $wcInvestment + $netBorrowing
        }

        [decimal]$ppeClose = $ppeOpen + $capex - $depreciation
        [decimal]$intangClose = $intangOpen - $amortization
        [decimal]$debtClose = $debtOpen + $netBorrowing
        [decimal]$icClose = $openingOperatingCash + $nwcClose + $ppeClose + $intangClose + $openingGoodwill + $openingOtherNetLongTerm
        [decimal]$receipt = if ($Outcome.RestructureYear -gt 0 -and $period -ge $Outcome.RestructureYear) { [decimal]0 } else { $ownerCash }
        $pv += $receipt / (Get-RefuteDiscountFactor $r $period)
        $rows += [pscustomobject]@{Period=$period; Revenue=$revenue; Ebit=$ebit; EbitRate=($ebit/$revenue); NetIncome=$netIncome; DA=$da; Capex=$capex; Nwc=$nwcClose; WCInvestment=$wcInvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; Ppe=$ppeClose; Intangibles=$intangClose; Debt=$debtClose; InvestedCapital=$icClose}

        if (($icClose - ($openingOperatingCash + $nwcClose + $ppeClose + $intangClose + $openingGoodwill + $openingOtherNetLongTerm)) -ne 0) { throw 'Owner-margin IC check failed.' }
        if ([math]::Abs([double](($debtClose - $debtOpen) - $netBorrowing)) -gt 0.000000001) { throw "Owner-margin debt check failed for $($Outcome.Id) P$period." }
        $nwcOpen=$nwcClose; $ppeOpen=$ppeClose; $intangOpen=$intangClose; $debtOpen=$debtClose
    }

    [decimal]$terminalValue = 0
    if ($Outcome.RestructureYear -eq 0) {
        $p10 = $rows[9]
        [int]$terminalRatioIndex = if ($HoldP5) { 4 } else { 9 }
        [decimal]$revenue11 = $p10.Revenue * ([decimal]1 + $g)
        [decimal]$ebit11 = $revenue11 * $p10.EbitRate
        [decimal]$interest11 = $p10.Debt * $interestRates[9]
        [decimal]$pretax11 = $ebit11 - $interest11
        [decimal]$terminalTaxRate = if ($HoldP5) { $taxRates[4] } else { $taxRates[9] }
        [decimal]$tax11 = if ($pretax11 -gt 0) { $pretax11 * $terminalTaxRate } else { [decimal]0 }
        [decimal]$netIncome11 = $pretax11 - $tax11
        [decimal]$capex11 = $revenue11 * $Outcome.Capex[$terminalRatioIndex]
        [decimal]$depreciation11 = ($p10.Ppe * [decimal]'0.20') + ($capex11 * [decimal]'0.05')
        [decimal]$nwc11 = $revenue11 * $Outcome.Nwc[$terminalRatioIndex]
        [decimal]$wcInvestment11 = $nwc11 - $p10.Nwc
        [decimal]$netInvestment11 = $capex11 - $depreciation11 + $wcInvestment11
        [decimal]$netBorrowing11 = $L * $netInvestment11
        [decimal]$ownerCash11 = $netIncome11 + $depreciation11 - $capex11 - $wcInvestment11 + $netBorrowing11
        $terminalValue = $ownerCash11 / ($r - $g)
        $pv += $terminalValue / (Get-RefuteDiscountFactor $r 10)
    }
    [decimal]$equity = $pv + $excessAssets
    if ($equity -lt 0) { $equity = 0 }
    return [pscustomobject]@{Rows=$rows; TerminalValue=$terminalValue; PerShare=($equity/$shares)}
}

# Independently rederive the TTM baseline from the three filing columns.
$ttmInputs = @(
    [pscustomobject]@{Line='Revenue'; FY25=[decimal]63887; YTD26=[decimal]71089; YTD25=[decimal]45872},
    [pscustomobject]@{Line='Common NI'; FY25=[decimal]23126; YTD26=[decimal]29747; YTD25=[decimal]14608},
    [pscustomobject]@{Line='Amortization'; FY25=[decimal]8201; YTD26=[decimal]6047; YTD25=[decimal]6116},
    [pscustomobject]@{Line='Depreciation'; FY25=[decimal]574; YTD26=[decimal]484; YTD25=[decimal]426},
    [pscustomobject]@{Line='Capex'; FY25=[decimal]623; YTD26=[decimal]1013; YTD25=[decimal]386},
    [pscustomobject]@{Line='WC investment'; FY25=[decimal]4882; YTD26=[decimal]9996; YTD25=[decimal]3860},
    [pscustomobject]@{Line='Debt proceeds'; FY25=[decimal]15666; YTD26=[decimal]4474; YTD25=[decimal]11183},
    [pscustomobject]@{Line='Debt repayments'; FY25=[decimal]18478; YTD26=[decimal]10528; YTD25=[decimal]14840}
)

$refute = @{}
[decimal]$weightedModeled = 0
[decimal]$weightedRecomputed = 0
[decimal]$weightedOwnerCheck = 0
$ownerChecks = @{}
$ownerHoldChecks = @{}
foreach ($o in $outcomes) {
    $base = Invoke-RefuteModel $o $r $false $false
    $noBorrow = Invoke-RefuteModel $o $r $true $false
    $holdP5 = Invoke-RefuteModel $o $r $false $true
    $refute[$o.Id] = [pscustomobject]@{Base=$base; NoBorrow=$noBorrow; HoldP5=$holdP5}
    $weightedModeled += $o.Probability * $results[$o.Id].Base.PerShare
    $weightedRecomputed += $o.Probability * $base.PerShare
    $ownerChecks[$o.Id] = Invoke-OwnerMarginCheck $o $false
    $ownerHoldChecks[$o.Id] = Invoke-OwnerMarginCheck $o $true
    $weightedOwnerCheck += $o.Probability * $ownerChecks[$o.Id].PerShare
}

Write-Output ('Known arithmetic check: 7 * 8 = {0}' -f $known)
Write-Output 'TTM independent recomputation'
foreach ($line in $ttmInputs) {
    [decimal]$ttm = $line.FY25 + $line.YTD26 - $line.YTD25
    Write-Output ('{0}|{1:N0}|{2:N0}|{3:N0}|{4:N0}' -f $line.Line,$line.FY25,$line.YTD26,$line.YTD25,$ttm)
}
[decimal]$ttmNI = 23126 + 29747 - 14608
[decimal]$ttmDA = (8201 + 6047 - 6116) + (574 + 484 - 426)
[decimal]$ttmIntangibleAmortization = 8062 + (4422 + 1520) - (4486 + 1524)
[decimal]$ttmCorrectedDA = $ttmIntangibleAmortization + (574 + 484 - 426)
[decimal]$ttmCapex = 623 + 1013 - 386
[decimal]$ttmWC = 4882 + 9996 - 3860
[decimal]$ttmNetBorrow = (15666 + 4474 - 11183) - (18478 + 10528 - 14840)
[decimal]$ttmOwnerCash = $ttmNI + $ttmDA - $ttmCapex - $ttmWC + $ttmNetBorrow
[decimal]$ttmCorrectedOwnerCash = $ttmNI + $ttmCorrectedDA - $ttmCapex - $ttmWC + $ttmNetBorrow
Write-Output ('TTM bridge: NI={0:N0}; D&A={1:N0}; capex={2:N0}; WC={3:N0}; net borrowing={4:N0}; owner cash={5:N0}' -f $ttmNI,$ttmDA,$ttmCapex,$ttmWC,$ttmNetBorrow,$ttmOwnerCash)
Write-Output ('Corrected TTM bridge excluding ROU amortization: intangible amortization={0:N0}; D&A={1:N0}; owner cash={2:N0}; correction={3:N0}' -f $ttmIntangibleAmortization,$ttmCorrectedDA,$ttmCorrectedOwnerCash,($ttmCorrectedOwnerCash-$ttmOwnerCash))
Write-Output 'Corrected historical D&A (acquisition-intangible amortization plus depreciation)'
$correctedHistory = @(
    [pscustomobject]@{FY=2021; Revenue=[decimal]27450; DA=[decimal](3427+1976+539)},
    [pscustomobject]@{FY=2022; Revenue=[decimal]33203; DA=[decimal](2847+1512+529)},
    [pscustomobject]@{FY=2023; Revenue=[decimal]35819; DA=[decimal](1853+1394+502)},
    [pscustomobject]@{FY=2024; Revenue=[decimal]51574; DA=[decimal](6023+3244+593)},
    [pscustomobject]@{FY=2025; Revenue=[decimal]63887; DA=[decimal](6031+2031+574)}
)
foreach ($h in $correctedHistory) { Write-Output ('{0}|{1:N0}|{2:P4}' -f $h.FY,$h.DA,($h.DA/$h.Revenue)) }
Write-Output ('Rate check: {0:P4} + {1:P4} = {2:P4}; probability sum={3:N12}' -f $treasury10Y,$impliedErp,$r,(($outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum))
Write-Output ''
Write-Output 'Outcome|Modeled|Recomputed|Change|No borrowing|Hold P5|P1 owner margin|P10 owner margin|Terminal owner cash|TV share'
foreach ($o in $outcomes) {
    $old = $results[$o.Id].Base
    $new = $refute[$o.Id].Base
    $p1 = $new.Rows[0]
    $p10 = $new.Rows[9]
    [decimal]$tvPv = if ($new.TerminalValue -ne 0) { $new.TerminalValue / (Get-RefuteDiscountFactor $r 10) } else { [decimal]0 }
    [decimal]$tvShare = if ($new.PvFuture -ne 0) { $tvPv / $new.PvFuture } else { [decimal]0 }
    [decimal]$p10OwnerMargin = if ($p10.Revenue -ne 0) { $p10.OwnerCash / $p10.Revenue } else { [decimal]0 }
    [decimal]$terminalOwnerCash = if ($null -ne $new.Terminal) { $new.Terminal.OwnerCash } else { [decimal]0 }
    Write-Output ('{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:P4}|{7:P4}|{8:N3}|{9:P4}' -f $o.Id,$old.PerShare,$new.PerShare,($new.PerShare-$old.PerShare),$refute[$o.Id].NoBorrow.PerShare,$refute[$o.Id].HoldP5.PerShare,($p1.OwnerCash/$p1.Revenue),$p10OwnerMargin,$terminalOwnerCash,$tvShare)
}
Write-Output ('Weighted|{0:N6}|{1:N6}|{2:N6}' -f $weightedModeled,$weightedRecomputed,($weightedRecomputed-$weightedModeled))
Write-Output ''
Write-Output 'Independent owner-margin convention check'
Write-Output 'Outcome|Modeled|Recomputed|Difference'
foreach ($o in $outcomes) {
    [decimal]$oldValue = $results[$o.Id].Base.PerShare
    [decimal]$checkValue = $ownerChecks[$o.Id].PerShare
    Write-Output ('{0}|{1:N9}|{2:N9}|{3:N12}' -f $o.Id,$oldValue,$checkValue,($checkValue-$oldValue))
}
Write-Output ('Weighted|{0:N9}|{1:N9}|{2:N12}' -f $weightedModeled,$weightedOwnerCheck,($weightedOwnerCheck-$weightedModeled))
Write-Output ''
Write-Output 'Independent pre-fade P5-ratio sensitivity check'
Write-Output 'Outcome|Modeled hold-P5|Recomputed hold-P5|Difference'
foreach ($o in $outcomes) {
    Write-Output ('{0}|{1:N9}|{2:N9}|{3:N12}' -f $o.Id,$results[$o.Id].HoldP5.PerShare,$ownerHoldChecks[$o.Id].PerShare,($ownerHoldChecks[$o.Id].PerShare-$results[$o.Id].HoldP5.PerShare))
}
Write-Output ''
Write-Output 'O9 loss-assumption bounds holding the published P3 operating EBIT fixed'
$o9p3 = $ownerChecks['O9'].Rows[2]
[decimal]$o9P3OpeningDebt = $ownerChecks['O9'].Rows[1].Debt
[decimal]$o9P3Interest = $o9P3OpeningDebt * $interestRates[2]
[decimal]$o9P3Bridge = $o9p3.DA - $o9p3.Capex - $o9p3.WCInvestment + $o9p3.NetBorrowing
foreach ($altLoss in @([decimal]'72000',[decimal]'24000',[decimal]'10000')) {
    [decimal]$altPretax = $o9p3.Ebit - $o9P3Interest - $altLoss
    [decimal]$altTax = if ($altPretax -gt 0) { $altPretax * $taxRates[2] } else { [decimal]0 }
    [decimal]$altOwnerCash = ($altPretax - $altTax) + $o9P3Bridge
    [decimal]$deltaP3 = $altOwnerCash - $o9p3.OwnerCash
    [decimal]$deltaShare = ($deltaP3 / (Get-RefuteDiscountFactor $r 3)) / $shares
    Write-Output ('Loss={0:N0}|P3 owner cash={1:N3}|O9 effect/share={2:N6}|weighted effect/share={3:N6}' -f $altLoss,$altOwnerCash,$deltaShare,([decimal]'0.07'*$deltaShare))
}
Write-Output ''
Write-Output 'Terminal checks'
Write-Output 'Outcome|Revenue11|EBIT11|NOPAT11|Net investment11|Reinvestment rate|g/reinvestment|Balance RONIC|IC11'
foreach ($o in $outcomes | Where-Object {$_.Id -ne 'O10'}) {
    $t = $refute[$o.Id].Base.Terminal
    Write-Output ('{0}|{1:N2}|{2:N2}|{3:N2}|{4:N2}|{5:P4}|{6:P4}|{7:P4}|{8:N2}' -f $o.Id,$t.Revenue,$t.Ebit,$t.Nopat,$t.NetInvestment,$t.ReinvestmentRate,$t.ImpliedRonic,$t.BalanceRonic,$t.InvestedCapital)
}
