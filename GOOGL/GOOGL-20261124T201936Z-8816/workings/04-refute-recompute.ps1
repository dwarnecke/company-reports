$ErrorActionPreference = 'Stop'

# Independent refutation calculation for Alphabet as of 2026-11-24.
# USD millions except rates and per-share values. Inputs are at the top.

[decimal]$treasuryYield = 0.0492
[decimal]$erp = 0.0441
[decimal]$r = $treasuryYield + $erp
[decimal]$g = 0.0400
[decimal]$taxRate = 0.1900
[decimal]$interestRate = 0.0450
[decimal]$shares = 12368

# Latest reported balance sheet and post-balance-sheet financings.
[decimal]$reportedDebt = 126118
[decimal]$reportedEquityIncludingPreferred = 677549
[decimal]$cashAndMarketable = 265098
[decimal]$nonMarketable = 135230
[decimal]$minimumOperatingCash = 11777.45
[decimal]$deferredTaxLiabilityClassifiedNonOperating = 27833
[decimal]$longTermTaxPayableClassifiedNonOperating = 12219
[decimal]$legalAccrualClassifiedNonOperating = 13800
[decimal]$preferredLiquidationClaim = 19250
[decimal]$postBalancePreferredDividend = ([decimal]19250 * [decimal]0.0625) / [decimal]4
[decimal]$euroDebtUsd = 6000 * [decimal]1.0981
[decimal]$waymoDebt = 5000
[decimal]$postBalanceDebtAndCash = $euroDebtUsd + $waymoDebt
[decimal]$openingDebt = $reportedDebt + $postBalanceDebtAndCash

# Reproduce the model's original capital classification.
[decimal]$modeledInvestedCapital = $reportedDebt + $reportedEquityIncludingPreferred -
    $cashAndMarketable - $nonMarketable
[decimal]$modeledL = $reportedDebt / $modeledInvestedCapital

# Correction: only net non-operating assets are removed from invested capital.
# Preferred stock remains a capital source in this total-capital denominator.
[decimal]$netNonOperatingAssetsBeforePreferred = $cashAndMarketable + $nonMarketable -
    $minimumOperatingCash - $deferredTaxLiabilityClassifiedNonOperating -
    $longTermTaxPayableClassifiedNonOperating - $legalAccrualClassifiedNonOperating
[decimal]$correctedInvestedCapital = $reportedDebt + $reportedEquityIncludingPreferred -
    $netNonOperatingAssetsBeforePreferred
[decimal]$correctedL = $reportedDebt / $correctedInvestedCapital

[decimal]$modeledExcessAssets = $cashAndMarketable + $nonMarketable + $postBalanceDebtAndCash -
    $minimumOperatingCash - $deferredTaxLiabilityClassifiedNonOperating -
    $longTermTaxPayableClassifiedNonOperating - $legalAccrualClassifiedNonOperating -
    $preferredLiquidationClaim
[decimal]$correctedExcessAssets = $modeledExcessAssets - $postBalancePreferredDividend

# Reported-history bridge used to recheck the baseline and a normalized owner-CF floor.
[decimal]$ttmRevenue = 402836 + 357269 - 289007
[decimal]$ttmOperatingIncome = 129039 + 121042 - 93105
[decimal]$ttmNormalizedOperatingIncome = $ttmOperatingIncome + 2500
[decimal]$ttmInterestExpense = 736 + 2778 - 438
[decimal]$ttmPreferredDividends = 384
[decimal]$ttmMinimumDandA = (21136 + 21955 - 15096) + 920
[decimal]$ttmCapex = 91447 + 131953 - 63596
[decimal]$ttmWorkingCapitalInvestment = -3844 + 35132 - 797
[decimal]$ttmOtherReinvestment = 1592 + 34103 - 1425
[decimal]$ttmNormalizedNetIncomeCommon = (($ttmNormalizedOperatingIncome - $ttmInterestExpense) *
    ([decimal]1 - $taxRate)) - $ttmPreferredDividends
[decimal]$correctedHistoricalRoic = ($ttmNormalizedOperatingIncome * ([decimal]1-$taxRate)) /
    $correctedInvestedCapital
[decimal]$ttmNetInvestmentFloor = $ttmCapex - $ttmMinimumDandA +
    $ttmWorkingCapitalInvestment + $ttmOtherReinvestment
[decimal]$ttmOwnerCashFlowNoBorrowingFloor = $ttmNormalizedNetIncomeCommon - $ttmNetInvestmentFloor
[decimal]$ttmOwnerCashFlowCorrectedPolicyFloor = $ttmOwnerCashFlowNoBorrowingFloor +
    ($correctedL * $ttmNetInvestmentFloor)

function Pcts([string]$text) {
    return @($text.Split(',') | ForEach-Object { [decimal]$_.Trim() / [decimal]100 })
}

# These are the prior model's stated drivers, re-entered here rather than loaded from its script.
$cases = [ordered]@{
    O1 = [ordered]@{
        Name='Embedded AI'; Probability=[decimal]0.35; TerminalR=[decimal]0.1400
        FY27=@([decimal]420590.627,[decimal]134060.168,[decimal]2042.018)
        Growth=@((Pcts '10,9,8,7,6,5.5,5,4.5,4'),(Pcts '30,24,20,16,13,10,8,6,4.5'),(Pcts '25,20,15,12,10,8,6,5,4'))
        Margin=@((Pcts '40.5,40.5,40.4,40.3,40.2,40.1,40,40,40,40'),(Pcts '30,32,33,33,32,31,30,29,28,28'),(Pcts '-500,-350,-250,-180,-120,-70,-30,0,5,10'))
        Corp=(Pcts '5.5,5.2,5,4.8,4.6,4.4,4.2,4,4,4'); Capex=(Pcts '38,33,28,23,19,16,14,12,11,10')
        DA=(Pcts '7.5,9,10.5,11,10.5,10,9.5,9,8.5,8'); WC=(Pcts '5,3,2.5,2,1.5,1.2,1,0.8,0.7,0.7')
        Other=(Pcts '1,1,1,1,0.8,0.8,0.7,0.7,0.7,0.7')
    }
    O2 = [ordered]@{
        Name='Agent Displacement'; Probability=[decimal]0.20; TerminalR=$r
        FY27=@([decimal]395385.535,[decimal]123660.459,[decimal]1870.122)
        Growth=@((Pcts '0,-5,-7,-7,-5,-3,-1,2,4'),(Pcts '25,18,14,10,8,6,5,4.5,4'),(Pcts '15,10,8,6,5,5,4,4,4'))
        Margin=@((Pcts '36,32,27,23,20,19,19,20,21,22'),(Pcts '26,27,27,26,25,24,23,22,22,22'),(Pcts '-600,-500,-400,-300,-220,-160,-110,-80,-60,-40'))
        Corp=(Pcts '7,7,6.8,6.5,6,5.5,5,4.8,4.6,4.5'); Capex=(Pcts '34,26,18,12,9,8,8,8,8,8')
        DA=(Pcts '7.5,9,10,10,9,8,7.5,7,7,7'); WC=(Pcts '3,1,-1,-1,-0.5,0,0.3,0.5,0.7,0.7')
        Other=(Pcts '0.8,0.8,0.8,0.7,0.7,0.7,0.7,0.7,0.7,0.7')
    }
    O3 = [ordered]@{
        Name='Compute Platform'; Probability=[decimal]0.15; TerminalR=[decimal]0.1400
        FY27=@([decimal]407987.523,[decimal]160058.884,[decimal]1956.070)
        Growth=@((Pcts '6,4,2,1,2,3,3.5,4,4'),(Pcts '50,35,25,20,16,13,10,7,5'),(Pcts '20,15,12,10,8,6,5,4.5,4'))
        Margin=@((Pcts '39,37,35,33,32,32,32,32,32,32'),(Pcts '28,30,32,33,34,34,34,34,34,34'),(Pcts '-550,-400,-300,-220,-150,-100,-60,-30,0,5'))
        Corp=(Pcts '6.5,6.2,6,5.8,5.5,5.2,5,4.8,4.6,4.5'); Capex=(Pcts '42,38,33,28,24,21,18,16,14,12')
        DA=(Pcts '7.5,9,11,12,12,12,11.5,11,10,9'); WC=(Pcts '8,6,4,3,2.5,2,1.5,1.2,1,1')
        Other=(Pcts '1.5,1.5,1.5,1.3,1.2,1.1,1,1,1,1')
    }
    O4 = [ordered]@{
        Name='Capacity Trap'; Probability=[decimal]0.15; TerminalR=[decimal]0.1200
        FY27=@([decimal]416389.220,[decimal]144459.878,[decimal]1870.122)
        Growth=@((Pcts '9,8,7,6,5.5,5,4.5,4,4'),(Pcts '35,20,10,4,2,3,4,4,4'),(Pcts '15,10,8,6,5,5,4,4,4'))
        Margin=@((Pcts '40,40,39.5,39,39,39,39,39,39,39'),(Pcts '18,10,4,-2,-5,0,8,14,18,20'),(Pcts '-650,-550,-450,-350,-250,-180,-120,-80,-40,0'))
        Corp=(Pcts '6.5,7,7,6.5,6,5.5,5,4.8,4.5,4.5'); Capex=(Pcts '42,40,34,25,15,10,8,8,8,8')
        DA=(Pcts '7.5,9,11,13,14,13,11,9,8,7.5'); WC=(Pcts '7,5,3,1,-2,-1,0,0.5,0.7,0.7')
        Other=(Pcts '1,1,1,1,0.5,0.3,0.3,0.3,0.3,0.3')
    }
    O5 = [ordered]@{
        Name='Court Unbundling'; Probability=[decimal]0.08; TerminalR=[decimal]0.1100
        FY27=@([decimal]403787.232,[decimal]128860.872,[decimal]1870.122)
        Growth=@((Pcts '3,-2,-3,-2,0,2,3,4,4'),(Pcts '28,20,15,12,9,7,6,5,4'),(Pcts '15,10,8,6,5,5,4,4,4'))
        Margin=@((Pcts '37,34,31,29,28,28,29,30,30,30'),(Pcts '28,29,29,28,27,26,25,24,24,24'),(Pcts '-600,-500,-400,-300,-220,-160,-110,-80,-50,-30'))
        Corp=(Pcts '6,6,5.8,5.7,5.6,5.5,5.3,5.2,5,5'); Capex=(Pcts '36,31,26,21,17,14,12,10,9,8')
        DA=(Pcts '7.5,9,10.5,11,10.5,10,9,8.5,8,7.5'); WC=(Pcts '4,2,1,0,0.3,0.5,0.7,0.7,0.7,0.7')
        Other=(Pcts '1,1,1,1,0.9,0.8,0.8,0.7,0.7,0.7')
    }
    O6 = [ordered]@{
        Name='Autonomy Network'; Probability=[decimal]0.05; TerminalR=[decimal]0.1400
        FY27=@([decimal]416389.220,[decimal]128860.872,[decimal]2898.150)
        Growth=@((Pcts '9,8,7,6,5.5,5,4.5,4,4'),(Pcts '28,22,18,15,12,10,8,6,4.5'),(Pcts '70,60,50,40,30,22,16,10,5'))
        Margin=@((Pcts '40,40,39.8,39.5,39.2,39,39,39,39,39'),(Pcts '30,31,31,30,30,29,28,27,27,27'),(Pcts '-300,-150,-70,-25,-5,5,10,15,18,20'))
        Corp=(Pcts '6,5.8,5.6,5.4,5.2,5,4.8,4.6,4.5,4.5'); Capex=(Pcts '39,35,31,27,23,20,17,15,13,11')
        DA=(Pcts '7.5,9,10,11,11,10.5,10,9.5,9,8.5'); WC=(Pcts '5,4,3,2.5,2,1.8,1.5,1.2,1,1')
        Other=(Pcts '2,2,1.8,1.6,1.5,1.4,1.3,1.2,1.1,1')
    }
}

[decimal]$q4Weight = [decimal]38 / [decimal]365
[decimal]$fy27Weight = [decimal]327 / [decimal]365
$q4Annualized = @([decimal]393200,[decimal]144000,[decimal]1600)

function PreferredDividend([int]$p) {
    if ($p -le 2) { return [decimal]1203.125 }
    if ($p -eq 3) { return [decimal]601.5625 }
    return [decimal]0
}

function Value-Case {
    param(
        [hashtable]$Case,
        [decimal]$DiscountRate,
        [decimal]$DebtShare,
        [decimal]$OpeningOperatingCapital,
        [decimal]$EquityExcessAssets,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios,
        [switch]$AlignFadeToTerminalReinvestment,
        [switch]$MoveTerminalRWithDiscountRate
    )

    [decimal[]]$revenue = @([decimal]0,[decimal]0,[decimal]0)
    [decimal]$debt = $openingDebt
    [decimal]$operatingCapital = $OpeningOperatingCapital
    [decimal]$pvTenYears = 0
    [decimal]$factor = [decimal]1 / ([decimal]1 + $DiscountRate)
    $rows = @()

    # Test the original P10 ratios against the terminal g/R reinvestment rule.
    [decimal[]]$p10RevenueBySegment = @([decimal]0,[decimal]0,[decimal]0)
    for ($segment = 0; $segment -lt 3; $segment++) {
        $p10RevenueBySegment[$segment] = $q4Weight * $q4Annualized[$segment] +
            $fy27Weight * [decimal]$Case.FY27[$segment]
        for ($growthYear = 0; $growthYear -lt 9; $growthYear++) {
            $p10RevenueBySegment[$segment] *= ([decimal]1 + [decimal]$Case.Growth[$segment][$growthYear])
        }
    }
    [decimal]$p10RevenueForFade = $p10RevenueBySegment[0] + $p10RevenueBySegment[1] + $p10RevenueBySegment[2]
    [decimal]$p10OperatingIncomeForFade = -($p10RevenueForFade * [decimal]$Case.Corp[9])
    for ($segment = 0; $segment -lt 3; $segment++) {
        $p10OperatingIncomeForFade += $p10RevenueBySegment[$segment] * [decimal]$Case.Margin[$segment][9]
    }
    [decimal]$p10NopatForFade = $p10OperatingIncomeForFade * ([decimal]1 - $taxRate)
    [decimal]$p10RequiredNetInvestment = ($g / [decimal]$Case.TerminalR) * $p10NopatForFade
    [decimal]$p10OriginalNetInvestment = $p10RevenueForFade *
        ([decimal]$Case.Capex[9] - [decimal]$Case.DA[9] + [decimal]$Case.WC[9] + [decimal]$Case.Other[9])
    [decimal]$p10RequiredCapexRatio = ($p10RequiredNetInvestment / $p10RevenueForFade) +
        [decimal]$Case.DA[9] - [decimal]$Case.WC[9] - [decimal]$Case.Other[9]
    [decimal]$p10CapexRatioCorrection = $p10RequiredCapexRatio - [decimal]$Case.Capex[9]

    for ($year = 0; $year -lt 10; $year++) {
        if ($year -eq 0) {
            for ($segment = 0; $segment -lt 3; $segment++) {
                $revenue[$segment] = $q4Weight * $q4Annualized[$segment] +
                    $fy27Weight * [decimal]$Case.FY27[$segment]
            }
        } else {
            for ($segment = 0; $segment -lt 3; $segment++) {
                $revenue[$segment] *= ([decimal]1 + [decimal]$Case.Growth[$segment][$year - 1])
            }
        }
        [decimal]$totalRevenue = $revenue[0] + $revenue[1] + $revenue[2]
        [int]$ratioYear = if ($HoldPreFadeRatios -and $year -gt 2) { 2 } else { $year }
        [decimal]$operatingIncome = -($totalRevenue * [decimal]$Case.Corp[$ratioYear])
        for ($segment = 0; $segment -lt 3; $segment++) {
            $operatingIncome += $revenue[$segment] * [decimal]$Case.Margin[$segment][$ratioYear]
        }
        [decimal]$openingDebtForYear = $debt
        [decimal]$interest = $openingDebtForYear * $interestRate
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
        [decimal]$netIncomeCommon = $pretax - $tax - (PreferredDividend ($year + 1))
        [decimal]$capexRatio = [decimal]$Case.Capex[$ratioYear]
        if ($AlignFadeToTerminalReinvestment -and -not $HoldPreFadeRatios -and $year -gt 2) {
            # Seven equal steps from zero correction in P3 to full correction in P10.
            $capexRatio += $p10CapexRatioCorrection * ([decimal]($year - 2) / [decimal]7)
        }
        [decimal]$capex = $totalRevenue * $capexRatio
        [decimal]$da = $totalRevenue * [decimal]$Case.DA[$ratioYear]
        [decimal]$wc = $totalRevenue * [decimal]$Case.WC[$ratioYear]
        [decimal]$other = $totalRevenue * [decimal]$Case.Other[$year]
        [decimal]$netInvestment = $capex - $da + $wc + $other
        [decimal]$newDebt = if ($NoNewBorrowing) { [decimal]0 } else { $DebtShare * $netInvestment }
        [decimal]$ownerCashFlow = $netIncomeCommon - $netInvestment + $newDebt
        $debt += $newDebt
        $operatingCapital += $netInvestment
        [decimal]$equityFunding = $operatingCapital - $debt
        [decimal]$balanceError = $operatingCapital - $debt - $equityFunding
        if ($balanceError -ne 0) { throw "Operating balance sheet did not balance in year $($year + 1)." }
        $pvTenYears += $ownerCashFlow * $factor
        $rows += [pscustomobject]@{
            P=$year+1; Revenue=$totalRevenue; OI=$operatingIncome; NetIncome=$netIncomeCommon
            DA=$da; Capex=$capex; WC=$wc; Other=$other; NetInvestment=$netInvestment
            Borrowing=$newDebt; OwnerCashFlow=$ownerCashFlow; Debt=$debt
            OperatingCapital=$operatingCapital; EquityFunding=$equityFunding; DiscountFactor=$factor
        }
        $factor *= ([decimal]1 / ([decimal]1 + $DiscountRate))
    }

    $last = $rows[-1]
    [decimal]$terminalR = [decimal]$Case.TerminalR
    if ($MoveTerminalRWithDiscountRate) {
        $terminalR += ($DiscountRate - $r)
    }
    [decimal]$p11Revenue = [decimal]$last.Revenue * ([decimal]1 + $g)
    [decimal]$p10Margin = [decimal]$last.OI / [decimal]$last.Revenue
    [decimal]$p11OI = $p11Revenue * $p10Margin
    [decimal]$p11Nopat = $p11OI * ([decimal]1 - $taxRate)
    [decimal]$p11NetInvestment = ($g / $terminalR) * $p11Nopat
    [decimal]$p11Interest = [decimal]$last.Debt * $interestRate
    [decimal]$p11Pretax = $p11OI - $p11Interest
    [decimal]$p11Tax = if ($p11Pretax -gt 0) { $p11Pretax * $taxRate } else { [decimal]0 }
    [decimal]$p11NetIncome = $p11Pretax - $p11Tax
    [decimal]$p11Borrowing = if ($NoNewBorrowing) { [decimal]0 } else { $DebtShare * $p11NetInvestment }
    [decimal]$p11OwnerCashFlow = $p11NetIncome - $p11NetInvestment + $p11Borrowing
    [decimal]$terminalValue = $p11OwnerCashFlow / ($DiscountRate - $g)
    [decimal]$pvTerminal = $terminalValue * [decimal]$last.DiscountFactor
    [decimal]$equity = $pvTenYears + $pvTerminal + $EquityExcessAssets
    [decimal]$flooredEquity = if ($equity -gt 0) { $equity } else { [decimal]0 }

    return [pscustomobject]@{
        Rows=$rows; PVForecast=$pvTenYears; PVTerminal=$pvTerminal; TerminalValue=$terminalValue
        P11Nopat=$p11Nopat; P11NetInvestment=$p11NetInvestment; P11Borrowing=$p11Borrowing
        P11NetIncome=$p11NetIncome; P11OwnerCashFlow=$p11OwnerCashFlow; TerminalR=$terminalR
        ReinvestmentShare=($g/$terminalR); Equity=$flooredEquity; UnflooredEquity=$equity
        PerShare=($flooredEquity/$shares); P10Margin=$p10Margin
        P10OriginalNetInvestment=$p10OriginalNetInvestment
        P10RequiredNetInvestment=$p10RequiredNetInvestment
        P10RequiredCapexRatio=$p10RequiredCapexRatio
    }
}

# Required decimal/repeated-multiplication known check.
[decimal]$knownFactor = [decimal]1 / ([decimal]1 + [decimal]0.10)
[decimal]$knownTwoPeriod = $knownFactor * $knownFactor
if ([decimal]::Round($knownTwoPeriod,6) -ne [decimal]0.826446) {
    throw 'Known decimal calculation failed.'
}

$modeled = [ordered]@{}
$capitalCorrectedOnly = [ordered]@{}
$fadeCorrectedBeforeDividend = [ordered]@{}
$corrected = [ordered]@{}
$sensitivities = [ordered]@{}
$fixedRTerminalSensitivityAudit = [ordered]@{}
foreach ($item in $cases.GetEnumerator()) {
    $modeled[$item.Key] = Value-Case -Case $item.Value -DiscountRate $r -DebtShare $modeledL `
        -OpeningOperatingCapital $modeledInvestedCapital -EquityExcessAssets $modeledExcessAssets
    $capitalCorrectedOnly[$item.Key] = Value-Case -Case $item.Value -DiscountRate $r -DebtShare $correctedL `
        -OpeningOperatingCapital $correctedInvestedCapital -EquityExcessAssets $modeledExcessAssets
    $fadeCorrectedBeforeDividend[$item.Key] = Value-Case -Case $item.Value -DiscountRate $r -DebtShare $correctedL `
        -OpeningOperatingCapital $correctedInvestedCapital -EquityExcessAssets $modeledExcessAssets -AlignFadeToTerminalReinvestment
    $corrected[$item.Key] = Value-Case -Case $item.Value -DiscountRate $r -DebtShare $correctedL `
        -OpeningOperatingCapital $correctedInvestedCapital -EquityExcessAssets $correctedExcessAssets -AlignFadeToTerminalReinvestment
    $sensitivities[$item.Key] = [pscustomobject]@{
        Minus100=(Value-Case -Case $item.Value -DiscountRate ($r-[decimal]0.01) -DebtShare $correctedL -OpeningOperatingCapital $correctedInvestedCapital -EquityExcessAssets $correctedExcessAssets -AlignFadeToTerminalReinvestment -MoveTerminalRWithDiscountRate).PerShare
        Plus100=(Value-Case -Case $item.Value -DiscountRate ($r+[decimal]0.01) -DebtShare $correctedL -OpeningOperatingCapital $correctedInvestedCapital -EquityExcessAssets $correctedExcessAssets -AlignFadeToTerminalReinvestment -MoveTerminalRWithDiscountRate).PerShare
        NoBorrowing=(Value-Case -Case $item.Value -DiscountRate $r -DebtShare $correctedL -OpeningOperatingCapital $correctedInvestedCapital -EquityExcessAssets $correctedExcessAssets -NoNewBorrowing -AlignFadeToTerminalReinvestment).PerShare
        HoldRatios=(Value-Case -Case $item.Value -DiscountRate $r -DebtShare $correctedL -OpeningOperatingCapital $correctedInvestedCapital -EquityExcessAssets $correctedExcessAssets -HoldPreFadeRatios).PerShare
    }
    $fixedRTerminalSensitivityAudit[$item.Key] = [pscustomobject]@{
        Minus100=(Value-Case -Case $item.Value -DiscountRate ($r-[decimal]0.01) -DebtShare $correctedL -OpeningOperatingCapital $correctedInvestedCapital -EquityExcessAssets $correctedExcessAssets -AlignFadeToTerminalReinvestment).PerShare
        Plus100=(Value-Case -Case $item.Value -DiscountRate ($r+[decimal]0.01) -DebtShare $correctedL -OpeningOperatingCapital $correctedInvestedCapital -EquityExcessAssets $correctedExcessAssets -AlignFadeToTerminalReinvestment).PerShare
    }
}

[decimal]$splitHaircut = 0.15
[decimal]$modeledO7 = (([decimal]$modeled.O1.PVForecast + [decimal]$modeled.O1.PVTerminal) *
    ([decimal]1-$splitHaircut) + $modeledExcessAssets) / $shares
[decimal]$capitalCorrectedOnlyO7 = (([decimal]$capitalCorrectedOnly.O1.PVForecast + [decimal]$capitalCorrectedOnly.O1.PVTerminal) *
    ([decimal]1-$splitHaircut) + $modeledExcessAssets) / $shares
[decimal]$fadeCorrectedBeforeDividendO7 = (([decimal]$fadeCorrectedBeforeDividend.O1.PVForecast + [decimal]$fadeCorrectedBeforeDividend.O1.PVTerminal) *
    ([decimal]1-$splitHaircut) + $modeledExcessAssets) / $shares
[decimal]$correctedO7 = (([decimal]$corrected.O1.PVForecast + [decimal]$corrected.O1.PVTerminal) *
    ([decimal]1-$splitHaircut) + $correctedExcessAssets) / $shares
$o7Sensitivities = [pscustomobject]@{
    Minus100=((([decimal]$sensitivities.O1.Minus100*$shares)-$correctedExcessAssets)*([decimal]1-$splitHaircut)+$correctedExcessAssets)/$shares
    Plus100=((([decimal]$sensitivities.O1.Plus100*$shares)-$correctedExcessAssets)*([decimal]1-$splitHaircut)+$correctedExcessAssets)/$shares
    NoBorrowing=((([decimal]$sensitivities.O1.NoBorrowing*$shares)-$correctedExcessAssets)*([decimal]1-$splitHaircut)+$correctedExcessAssets)/$shares
    HoldRatios=((([decimal]$sensitivities.O1.HoldRatios*$shares)-$correctedExcessAssets)*([decimal]1-$splitHaircut)+$correctedExcessAssets)/$shares
}

[decimal]$probabilityTotal = 0
[decimal]$modeledWeightedValue = 0
[decimal]$capitalCorrectedOnlyWeightedValue = 0
[decimal]$fadeCorrectedBeforeDividendWeightedValue = 0
[decimal]$correctedWeightedValue = 0
foreach ($item in $cases.GetEnumerator()) {
    $probabilityTotal += [decimal]$item.Value.Probability
    $modeledWeightedValue += [decimal]$item.Value.Probability * [decimal]$modeled[$item.Key].PerShare
    $capitalCorrectedOnlyWeightedValue += [decimal]$item.Value.Probability * [decimal]$capitalCorrectedOnly[$item.Key].PerShare
    $fadeCorrectedBeforeDividendWeightedValue += [decimal]$item.Value.Probability * [decimal]$fadeCorrectedBeforeDividend[$item.Key].PerShare
    $correctedWeightedValue += [decimal]$item.Value.Probability * [decimal]$corrected[$item.Key].PerShare
}
$probabilityTotal += [decimal]0.02
$modeledWeightedValue += [decimal]0.02 * $modeledO7
$capitalCorrectedOnlyWeightedValue += [decimal]0.02 * $capitalCorrectedOnlyO7
$fadeCorrectedBeforeDividendWeightedValue += [decimal]0.02 * $fadeCorrectedBeforeDividendO7
$correctedWeightedValue += [decimal]0.02 * $correctedO7

Write-Output 'Known calculation PASS: 1/(1+10%)^2 = 0.826446 by repeated multiplication.'
Write-Output ("Baseline: revenue={0:N0}; OI={1:N0}; normalized OI={2:N0}; normalized NI common={3:N0}; minimum D&A={4:N0}; capex={5:N0}; WC={6:N0}; other reinvestment={7:N0}; net investment floor={8:N0}; owner CF no borrowing floor={9:N0}; owner CF at corrected L floor={10:N0}" -f $ttmRevenue,$ttmOperatingIncome,$ttmNormalizedOperatingIncome,$ttmNormalizedNetIncomeCommon,$ttmMinimumDandA,$ttmCapex,$ttmWorkingCapitalInvestment,$ttmOtherReinvestment,$ttmNetInvestmentFloor,$ttmOwnerCashFlowNoBorrowingFloor,$ttmOwnerCashFlowCorrectedPolicyFloor)
Write-Output ("Capital: model IC={0:N3}; model L={1:P6}; corrected IC={2:N3}; corrected L={3:P6}; corrected historical ROIC={4:P6}; model excess assets={5:N3}; post-balance preferred dividend={6:N3}; corrected excess assets={7:N3}; probability sum={8:N2}" -f $modeledInvestedCapital,$modeledL,$correctedInvestedCapital,$correctedL,$correctedHistoricalRoic,$modeledExcessAssets,$postBalancePreferredDividend,$correctedExcessAssets,$probabilityTotal)

Write-Output "`nRECOMPUTATION"
foreach ($item in $cases.GetEnumerator()) {
    $id=$item.Key; $m=$modeled[$id]; $lOnly=$capitalCorrectedOnly[$id]; $fadeBeforeDividend=$fadeCorrectedBeforeDividend[$id]; $c=$corrected[$id]
    [decimal]$maxBalanceError=0
    foreach($row in $c.Rows) {
        [decimal]$error=[decimal]$row.OperatingCapital-[decimal]$row.Debt-[decimal]$row.EquityFunding
        [decimal]$absoluteError=if($error -lt 0){-$error}else{$error}
        if($absoluteError-gt $maxBalanceError){$maxBalanceError=$absoluteError}
    }
    Write-Output ("{0}|modeled={1:N6}|L-only={2:N6}|fade-corrected before dividend={3:N6}|corrected={4:N6}|P10 original net investment={5:N3}|P10 required/aligned net investment={6:N3}|required capex ratio={7:P4}|P10 margin={8:P4}|P11 NOPAT={9:N3}|P11 NI={10:N3}|P11 net investment={11:N3}|P11 borrowing={12:N3}|P11 OCF={13:N3}|TV={14:N3}|PV forecast={15:N3}|PV terminal={16:N3}|equity={17:N3}|max balance error={18:N8}" -f $id,$m.PerShare,$lOnly.PerShare,$fadeBeforeDividend.PerShare,$c.PerShare,$c.P10OriginalNetInvestment,$c.P10RequiredNetInvestment,$c.P10RequiredCapexRatio,$c.P10Margin,$c.P11Nopat,$c.P11NetIncome,$c.P11NetInvestment,$c.P11Borrowing,$c.P11OwnerCashFlow,$c.TerminalValue,$c.PVForecast,$c.PVTerminal,$c.Equity,$maxBalanceError)
}
Write-Output ("O7|modeled={0:N6}|L-only={1:N6}|fade-corrected before dividend={2:N6}|corrected={3:N6}" -f $modeledO7,$capitalCorrectedOnlyO7,$fadeCorrectedBeforeDividendO7,$correctedO7)
Write-Output ("Weighted|modeled={0:N6}|L-only={1:N6}|fade-corrected before dividend={2:N6}|corrected={3:N6}|L effect={4:N6}|fade effect={5:N6}|dividend effect={6:N6}|total effect={7:N6}" -f $modeledWeightedValue,$capitalCorrectedOnlyWeightedValue,$fadeCorrectedBeforeDividendWeightedValue,$correctedWeightedValue,($capitalCorrectedOnlyWeightedValue-$modeledWeightedValue),($fadeCorrectedBeforeDividendWeightedValue-$capitalCorrectedOnlyWeightedValue),($correctedWeightedValue-$fadeCorrectedBeforeDividendWeightedValue),($correctedWeightedValue-$modeledWeightedValue))

Write-Output "`nCORRECTED SENSITIVITIES (R-r spread preserved; R remains equal to r where no moat exists)"
foreach($item in $cases.GetEnumerator()) {
    $id=$item.Key; $s=$sensitivities[$id]
    $fixed=$fixedRTerminalSensitivityAudit[$id]
    Write-Output ("{0}|minus100={1:N6}|plus100={2:N6}|no borrowing={3:N6}|hold ratios={4:N6}|fixed-R audit minus100={5:N6}|fixed-R audit plus100={6:N6}" -f $id,$s.Minus100,$s.Plus100,$s.NoBorrowing,$s.HoldRatios,$fixed.Minus100,$fixed.Plus100)
}
Write-Output ("O7|minus100={0:N6}|plus100={1:N6}|no borrowing={2:N6}|hold ratios={3:N6}" -f $o7Sensitivities.Minus100,$o7Sensitivities.Plus100,$o7Sensitivities.NoBorrowing,$o7Sensitivities.HoldRatios)

Write-Output "`nPER-PERIOD OWNER CASH FLOW CHECK"
foreach($item in $cases.GetEnumerator()) {
    $id=$item.Key
    $flows=($corrected[$id].Rows | ForEach-Object { ([decimal]$_.OwnerCashFlow).ToString('0.000') }) -join ','
    Write-Output ("{0}|{1}" -f $id,$flows)
}
