$ErrorActionPreference = 'Stop'

# Alphabet model as of 2026-11-24. USD millions except rates and per-share values.
# Inputs are at the top so later stages can change and rerun them.

# Market and terminal inputs.
[decimal]$treasury10Year = 0.0492       # U.S. Treasury daily par yield curve, 2026-11-23
[decimal]$equityRiskPremium = 0.0441    # Damodaran monthly implied US ERP, 2026-11-01
[decimal]$discountRate = $treasury10Year + $equityRiskPremium
[decimal]$terminalGrowth = 0.0400
[decimal]$taxRate = 0.1900
[decimal]$cashInterestRate = 0.0450
[decimal]$shares = 12368

# TTM segment base through 2026-09-30 (FY2025 + 9M26 - 9M25).
[decimal]$servicesRevenue0 = 376341
[decimal]$cloudRevenue0 = 93169
[decimal]$otherBetsRevenue0 = 1535
[decimal]$hedgingRevenue0 = 53

# Balance-sheet and financing inputs at 2026-09-30.
[decimal]$cashAndMarketable = 265098
[decimal]$nonMarketableSecurities = 135230
[decimal]$deferredTaxOnInvestments = 27833
[decimal]$noncurrentIncomeTaxPayable = 12219
[decimal]$accruedLegalClaims = 13800
[decimal]$preferredLiquidationClaim = 19250
[decimal]$minimumOperatingCash = 11777.45  # 2.5% of TTM revenue; judgment
[decimal]$debtAtSeptember = 126118
[decimal]$reportedEquity = 677549
[decimal]$operatingInvestedCapital0 = 403339
[decimal]$debtShare = $debtAtSeptember / $operatingInvestedCapital0

# Cash and debt raised after the balance-sheet date.
[decimal]$euroDebt = 6000
[decimal]$eurUsd = 1.0981
[decimal]$waymoDebt = 5000
[decimal]$postQuarterDebtAndCash = ($euroDebt * $eurUsd) + $waymoDebt
[decimal]$openingDebt = $debtAtSeptember + $postQuarterDebtAndCash
[decimal]$excessAssets = $cashAndMarketable + $nonMarketableSecurities + $postQuarterDebtAndCash -
    $minimumOperatingCash - $deferredTaxOnInvestments - $accruedLegalClaims - $preferredLiquidationClaim -
    $noncurrentIncomeTaxPayable

# Normalized historical return on invested capital.
[decimal]$normalizedTtmOperatingIncome = 159476
[decimal]$normalizedTtmNopat = $normalizedTtmOperatingIncome * ([decimal]1 - $taxRate)
[decimal]$historicalRoic = $normalizedTtmNopat / $operatingInvestedCapital0

# Period 1 is 38 days of the Q4-2026 run rate and 327 days of the 2027 run rate.
# The common Q4 run rate reflects Q3 actuals, management's Q4 Services pressure,
# TPU scaling and near-term Cloud margin pressure. Outcome-specific 2027 annual
# rates below supply the rest of period 1; growth arrays then cover P2-P10 only.
[decimal]$remaining2026Weight = [decimal]38 / [decimal]365
[decimal]$year2027Weight = [decimal]327 / [decimal]365
[decimal]$q4ServicesAnnualRate = 393200
[decimal]$q4CloudAnnualRate = 144000
[decimal]$q4OtherAnnualRate = 1600

function PctSeries([string]$csv) {
    return @($csv.Split(',') | ForEach-Object { [decimal]$_.Trim() / [decimal]100 })
}

# Growth is by segment. Margins are segment operating margins; CorpCost is an
# Alphabet-level cost ratio. SBC is already expensed in those margins and is
# printed only to make the no-addback treatment visible. Reinvestment ratios
# are consolidated revenue ratios. Other reinvestment includes acquisitions,
# bought intangibles, and capitalized software/R&D (the latter is not material).
$scenarios = [ordered]@{
    O1 = [ordered]@{
        Name='Embedded AI'; Probability=[decimal]0.35; R=[decimal]0.1400
        FY2027Services=[decimal]420590.627; FY2027Cloud=[decimal]134060.168; FY2027Other=[decimal]2042.018
        ServicesGrowth=(PctSeries '10,9,8,7,6,5.5,5,4.5,4')
        CloudGrowth=(PctSeries '30,24,20,16,13,10,8,6,4.5')
        OtherGrowth=(PctSeries '25,20,15,12,10,8,6,5,4')
        ServicesMargin=(PctSeries '40.5,40.5,40.4,40.3,40.2,40.1,40,40,40,40')
        CloudMargin=(PctSeries '30,32,33,33,32,31,30,29,28,28')
        OtherMargin=(PctSeries '-500,-350,-250,-180,-120,-70,-30,0,5,10')
        CorpCost=(PctSeries '5.5,5.2,5,4.8,4.6,4.4,4.2,4,4,4')
        Capex=(PctSeries '38,33,28,23,19,16,14,12,11,10')
        DandA=(PctSeries '7.5,9,10.5,11,10.5,10,9.5,9,8.5,8')
        WorkingCapital=(PctSeries '5,3,2.5,2,1.5,1.2,1,0.8,0.7,0.7')
        OtherReinvestment=(PctSeries '1,1,1,1,0.8,0.8,0.7,0.7,0.7,0.7')
        Sbc=(PctSeries '7,6.5,6,5.8,5.6,5.4,5.2,5,5,5')
    }
    O2 = [ordered]@{
        Name='Agent Displacement'; Probability=[decimal]0.20; R=$discountRate
        FY2027Services=[decimal]395385.535; FY2027Cloud=[decimal]123660.459; FY2027Other=[decimal]1870.122
        ServicesGrowth=(PctSeries '0,-5,-7,-7,-5,-3,-1,2,4')
        CloudGrowth=(PctSeries '25,18,14,10,8,6,5,4.5,4')
        OtherGrowth=(PctSeries '15,10,8,6,5,5,4,4,4')
        ServicesMargin=(PctSeries '36,32,27,23,20,19,19,20,21,22')
        CloudMargin=(PctSeries '26,27,27,26,25,24,23,22,22,22')
        OtherMargin=(PctSeries '-600,-500,-400,-300,-220,-160,-110,-80,-60,-40')
        CorpCost=(PctSeries '7,7,6.8,6.5,6,5.5,5,4.8,4.6,4.5')
        Capex=(PctSeries '34,26,18,12,9,8,8,8,8,8')
        DandA=(PctSeries '7.5,9,10,10,9,8,7.5,7,7,7')
        WorkingCapital=(PctSeries '3,1,-1,-1,-0.5,0,0.3,0.5,0.7,0.7')
        OtherReinvestment=(PctSeries '0.8,0.8,0.8,0.7,0.7,0.7,0.7,0.7,0.7,0.7')
        Sbc=(PctSeries '7,7,7,6.5,6.2,6,5.8,5.6,5.5,5.5')
    }
    O3 = [ordered]@{
        Name='Compute Platform'; Probability=[decimal]0.15; R=[decimal]0.1400
        FY2027Services=[decimal]407987.523; FY2027Cloud=[decimal]160058.884; FY2027Other=[decimal]1956.070
        ServicesGrowth=(PctSeries '6,4,2,1,2,3,3.5,4,4')
        CloudGrowth=(PctSeries '50,35,25,20,16,13,10,7,5')
        OtherGrowth=(PctSeries '20,15,12,10,8,6,5,4.5,4')
        ServicesMargin=(PctSeries '39,37,35,33,32,32,32,32,32,32')
        CloudMargin=(PctSeries '28,30,32,33,34,34,34,34,34,34')
        OtherMargin=(PctSeries '-550,-400,-300,-220,-150,-100,-60,-30,0,5')
        CorpCost=(PctSeries '6.5,6.2,6,5.8,5.5,5.2,5,4.8,4.6,4.5')
        Capex=(PctSeries '42,38,33,28,24,21,18,16,14,12')
        DandA=(PctSeries '7.5,9,11,12,12,12,11.5,11,10,9')
        WorkingCapital=(PctSeries '8,6,4,3,2.5,2,1.5,1.2,1,1')
        OtherReinvestment=(PctSeries '1.5,1.5,1.5,1.3,1.2,1.1,1,1,1,1')
        Sbc=(PctSeries '7.5,7,6.5,6.2,6,5.8,5.5,5.3,5,5')
    }
    O4 = [ordered]@{
        Name='Capacity Trap'; Probability=[decimal]0.15; R=[decimal]0.1200
        FY2027Services=[decimal]416389.220; FY2027Cloud=[decimal]144459.878; FY2027Other=[decimal]1870.122
        ServicesGrowth=(PctSeries '9,8,7,6,5.5,5,4.5,4,4')
        CloudGrowth=(PctSeries '35,20,10,4,2,3,4,4,4')
        OtherGrowth=(PctSeries '15,10,8,6,5,5,4,4,4')
        ServicesMargin=(PctSeries '40,40,39.5,39,39,39,39,39,39,39')
        CloudMargin=(PctSeries '18,10,4,-2,-5,0,8,14,18,20')
        OtherMargin=(PctSeries '-650,-550,-450,-350,-250,-180,-120,-80,-40,0')
        CorpCost=(PctSeries '6.5,7,7,6.5,6,5.5,5,4.8,4.5,4.5')
        Capex=(PctSeries '42,40,34,25,15,10,8,8,8,8')
        DandA=(PctSeries '7.5,9,11,13,14,13,11,9,8,7.5')
        WorkingCapital=(PctSeries '7,5,3,1,-2,-1,0,0.5,0.7,0.7')
        OtherReinvestment=(PctSeries '1,1,1,1,0.5,0.3,0.3,0.3,0.3,0.3')
        Sbc=(PctSeries '7.5,8,8,7.5,7,6.5,6,5.8,5.5,5.5')
    }
    O5 = [ordered]@{
        Name='Court Unbundling'; Probability=[decimal]0.08; R=[decimal]0.1100
        FY2027Services=[decimal]403787.232; FY2027Cloud=[decimal]128860.872; FY2027Other=[decimal]1870.122
        ServicesGrowth=(PctSeries '3,-2,-3,-2,0,2,3,4,4')
        CloudGrowth=(PctSeries '28,20,15,12,9,7,6,5,4')
        OtherGrowth=(PctSeries '15,10,8,6,5,5,4,4,4')
        ServicesMargin=(PctSeries '37,34,31,29,28,28,29,30,30,30')
        CloudMargin=(PctSeries '28,29,29,28,27,26,25,24,24,24')
        OtherMargin=(PctSeries '-600,-500,-400,-300,-220,-160,-110,-80,-50,-30')
        CorpCost=(PctSeries '6,6,5.8,5.7,5.6,5.5,5.3,5.2,5,5')
        Capex=(PctSeries '36,31,26,21,17,14,12,10,9,8')
        DandA=(PctSeries '7.5,9,10.5,11,10.5,10,9,8.5,8,7.5')
        WorkingCapital=(PctSeries '4,2,1,0,0.3,0.5,0.7,0.7,0.7,0.7')
        OtherReinvestment=(PctSeries '1,1,1,1,0.9,0.8,0.8,0.7,0.7,0.7')
        Sbc=(PctSeries '7,7,6.5,6.2,6,5.8,5.5,5.3,5,5')
    }
    O6 = [ordered]@{
        Name='Autonomy Network'; Probability=[decimal]0.05; R=[decimal]0.1400
        FY2027Services=[decimal]416389.220; FY2027Cloud=[decimal]128860.872; FY2027Other=[decimal]2898.150
        ServicesGrowth=(PctSeries '9,8,7,6,5.5,5,4.5,4,4')
        CloudGrowth=(PctSeries '28,22,18,15,12,10,8,6,4.5')
        OtherGrowth=(PctSeries '70,60,50,40,30,22,16,10,5')
        ServicesMargin=(PctSeries '40,40,39.8,39.5,39.2,39,39,39,39,39')
        CloudMargin=(PctSeries '30,31,31,30,30,29,28,27,27,27')
        OtherMargin=(PctSeries '-300,-150,-70,-25,-5,5,10,15,18,20')
        CorpCost=(PctSeries '6,5.8,5.6,5.4,5.2,5,4.8,4.6,4.5,4.5')
        Capex=(PctSeries '39,35,31,27,23,20,17,15,13,11')
        DandA=(PctSeries '7.5,9,10,11,11,10.5,10,9.5,9,8.5')
        WorkingCapital=(PctSeries '5,4,3,2.5,2,1.8,1.5,1.2,1,1')
        OtherReinvestment=(PctSeries '2,2,1.8,1.6,1.5,1.4,1.3,1.2,1.1,1')
        Sbc=(PctSeries '7.5,7,6.5,6.2,6,5.8,5.5,5.3,5,5')
    }
}

# Known-value check before valuation, then all discount factors use repeated multiplication.
[decimal]$knownFactor = [decimal]1 / ([decimal]1 + [decimal]0.10)
[decimal]$knownTwoYear = $knownFactor * $knownFactor
if ([decimal]::Round($knownTwoYear, 6) -ne [decimal]0.826446) {
    throw "Decimal repeated-multiplication check failed: $knownTwoYear"
}

function Get-PreferredDividend([int]$period) {
    if ($period -le 2) { return [decimal]1203.125 }
    if ($period -eq 3) { return [decimal]601.5625 }
    return [decimal]0
}

function Get-Valuation {
    param(
        [hashtable]$Scenario,
        [decimal]$Rate,
        [switch]$NoBorrowing,
        [switch]$HoldRatios
    )

    [decimal]$servicesRevenue = $servicesRevenue0
    [decimal]$cloudRevenue = $cloudRevenue0
    [decimal]$otherRevenue = $otherBetsRevenue0
    [decimal]$debt = $openingDebt
    [decimal]$investedCapital = $operatingInvestedCapital0
    [decimal]$pvForecast = 0
    [decimal]$discountFactor = [decimal]1 / ([decimal]1 + $Rate)
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $ratioIndex = if ($HoldRatios -and $i -gt 2) { 2 } else { $i }

        if ($i -eq 0) {
            $servicesRevenue = ($remaining2026Weight * $q4ServicesAnnualRate) + ($year2027Weight * [decimal]$Scenario.FY2027Services)
            $cloudRevenue = ($remaining2026Weight * $q4CloudAnnualRate) + ($year2027Weight * [decimal]$Scenario.FY2027Cloud)
            $otherRevenue = ($remaining2026Weight * $q4OtherAnnualRate) + ($year2027Weight * [decimal]$Scenario.FY2027Other)
        } else {
            $servicesRevenue *= ([decimal]1 + [decimal]$Scenario.ServicesGrowth[$i - 1])
            $cloudRevenue *= ([decimal]1 + [decimal]$Scenario.CloudGrowth[$i - 1])
            $otherRevenue *= ([decimal]1 + [decimal]$Scenario.OtherGrowth[$i - 1])
        }
        [decimal]$revenue = $servicesRevenue + $cloudRevenue + $otherRevenue

        [decimal]$servicesIncome = $servicesRevenue * [decimal]$Scenario.ServicesMargin[$ratioIndex]
        [decimal]$cloudIncome = $cloudRevenue * [decimal]$Scenario.CloudMargin[$ratioIndex]
        [decimal]$otherIncome = $otherRevenue * [decimal]$Scenario.OtherMargin[$ratioIndex]
        [decimal]$corporateCost = $revenue * [decimal]$Scenario.CorpCost[$ratioIndex]
        [decimal]$operatingIncome = $servicesIncome + $cloudIncome + $otherIncome - $corporateCost
        [decimal]$operatingMargin = $operatingIncome / $revenue

        [decimal]$openingPeriodDebt = $debt
        [decimal]$interest = $openingPeriodDebt * $cashInterestRate
        [decimal]$pretaxIncome = $operatingIncome - $interest
        [decimal]$tax = if ($pretaxIncome -gt 0) { $pretaxIncome * $taxRate } else { [decimal]0 }
        [decimal]$preferredDividend = Get-PreferredDividend ($i + 1)
        [decimal]$netIncomeCommon = $pretaxIncome - $tax - $preferredDividend

        [decimal]$capex = $revenue * [decimal]$Scenario.Capex[$ratioIndex]
        [decimal]$danda = $revenue * [decimal]$Scenario.DandA[$ratioIndex]
        [decimal]$workingCapitalInvestment = $revenue * [decimal]$Scenario.WorkingCapital[$ratioIndex]
        [decimal]$otherReinvestment = $revenue * [decimal]$Scenario.OtherReinvestment[$i]
        [decimal]$netInvestment = $capex - $danda + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($NoBorrowing) { [decimal]0 } else { $debtShare * $netInvestment }
        [decimal]$ownerCashFlow = $netIncomeCommon + $danda - $capex -
            $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        [decimal]$sbcExpense = $revenue * [decimal]$Scenario.Sbc[$ratioIndex]

        $debt += $netBorrowing
        $investedCapital += $netInvestment
        [decimal]$equityFunding = $investedCapital - $debt
        [decimal]$pvOwnerCashFlow = $ownerCashFlow * $discountFactor
        $pvForecast += $pvOwnerCashFlow

        $rows += [pscustomobject]@{
            P=($i + 1); EndDate=(Get-Date '2026-11-24').AddYears($i + 1).ToString('yyyy-MM-dd')
            Services=$servicesRevenue; Cloud=$cloudRevenue; Other=$otherRevenue; Revenue=$revenue
            OpIncome=$operatingIncome; OpMargin=$operatingMargin; SBC=$sbcExpense
            Interest=$interest; Tax=$tax; NetIncomeCommon=$netIncomeCommon
            DandA=$danda; Capex=$capex; WCInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; InvestedCapital=$investedCapital
            Debt=$debt; EquityFunding=$equityFunding; DiscountFactor=$discountFactor; PVCashFlow=$pvOwnerCashFlow
        }

        $discountFactor *= ([decimal]1 / ([decimal]1 + $Rate))
    }

    $p10 = $rows[-1]
    [decimal]$rSpread = [decimal]$Scenario.R - $discountRate
    [decimal]$terminalR = $Rate + $rSpread
    if ($terminalR -le $terminalGrowth) { throw 'Terminal R must exceed terminal growth.' }
    [decimal]$p11Revenue = [decimal]$p10.Revenue * ([decimal]1 + $terminalGrowth)
    [decimal]$p11OperatingIncome = $p11Revenue * [decimal]$p10.OpMargin
    [decimal]$p11Nopat = $p11OperatingIncome * ([decimal]1 - $taxRate)
    [decimal]$p11Interest = [decimal]$p10.Debt * $cashInterestRate
    [decimal]$p11PretaxIncome = $p11OperatingIncome - $p11Interest
    [decimal]$p11Tax = if ($p11PretaxIncome -gt 0) { $p11PretaxIncome * $taxRate } else { [decimal]0 }
    [decimal]$p11NetIncome = $p11PretaxIncome - $p11Tax
    [decimal]$p11NetInvestment = ($terminalGrowth / $terminalR) * $p11Nopat
    [decimal]$p11NetBorrowing = if ($NoBorrowing) { [decimal]0 } else { $debtShare * $p11NetInvestment }
    [decimal]$p11OwnerCashFlow = $p11NetIncome - $p11NetInvestment + $p11NetBorrowing
    [decimal]$terminalValue = $p11OwnerCashFlow / ($Rate - $terminalGrowth)
    [decimal]$pvTerminal = $terminalValue * [decimal]$p10.DiscountFactor
    [decimal]$unflooredEquity = $pvForecast + $pvTerminal + $excessAssets
    [decimal]$flooredEquity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }

    return [pscustomobject]@{
        Rows=$rows; Rate=$Rate; TerminalR=$terminalR; ReinvestmentShare=($terminalGrowth / $terminalR)
        P11Nopat=$p11Nopat; P11NetIncome=$p11NetIncome; P11NetInvestment=$p11NetInvestment
        P11NetBorrowing=$p11NetBorrowing; P11OwnerCashFlow=$p11OwnerCashFlow
        TerminalValue=$terminalValue; PVForecast=$pvForecast; PVTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity; Equity=$flooredEquity; PerShare=($flooredEquity / $shares)
        UnflooredPerShare=($unflooredEquity / $shares)
    }
}

$results = [ordered]@{}
$sensitivities = [ordered]@{}
foreach ($entry in $scenarios.GetEnumerator()) {
    $id = $entry.Key
    $scenario = $entry.Value
    $base = Get-Valuation -Scenario $scenario -Rate $discountRate
    $results[$id] = $base
    $sensitivities[$id] = [pscustomobject]@{
        Minus100=(Get-Valuation -Scenario $scenario -Rate ($discountRate - [decimal]0.01)).PerShare
        Plus100=(Get-Valuation -Scenario $scenario -Rate ($discountRate + [decimal]0.01)).PerShare
        NoBorrowing=(Get-Valuation -Scenario $scenario -Rate $discountRate -NoBorrowing).PerShare
        HoldRatios=(Get-Valuation -Scenario $scenario -Rate $discountRate -HoldRatios).PerShare
    }
}

# O7 is a common-share recovery: O1's realizable going-concern operating value
# is reduced 15% for separation taxes, duplicated costs and execution leakage;
# excess assets are distributed at their already-netted value. It is not a new DCF.
[decimal]$structuralSplitHaircut = 0.15
[decimal]$o7OperatingRecovery = ([decimal]$results.O1.PVForecast + [decimal]$results.O1.PVTerminal) *
    ([decimal]1 - $structuralSplitHaircut)
[decimal]$o7UnflooredEquity = $o7OperatingRecovery + $excessAssets
[decimal]$o7Equity = if ($o7UnflooredEquity -gt 0) { $o7UnflooredEquity } else { [decimal]0 }
[decimal]$o7PerShare = $o7Equity / $shares

Write-Output 'Known calculation: PASS; 1/(1+10%)^2 = 0.826446 by repeated multiplication.'
Write-Output ("r={0:P2}; Treasury={1:P2}; ERP={2:P2}; g={3:P2}; shares={4:N0}m; excess assets={5:N2}m; L={6:P4}; past ROIC={7:P2}" -f $discountRate,$treasury10Year,$equityRiskPremium,$terminalGrowth,$shares,$excessAssets,$debtShare,$historicalRoic)

foreach ($entry in $scenarios.GetEnumerator()) {
    $id = $entry.Key
    $scenario = $entry.Value
    $value = $results[$id]
    Write-Output "`n$id $($scenario.Name)"
    Write-Output 'Operating and income schedule:'
    $value.Rows | Select-Object P,EndDate,
        @{n='Services';e={[decimal]::Round($_.Services,0)}},
        @{n='Cloud';e={[decimal]::Round($_.Cloud,0)}},
        @{n='Other';e={[decimal]::Round($_.Other,0)}},
        @{n='Revenue';e={[decimal]::Round($_.Revenue,0)}},
        @{n='OpInc';e={[decimal]::Round($_.OpIncome,0)}},
        @{n='OpMgn%';e={[decimal]::Round($_.OpMargin*100,1)}},
        @{n='SBC';e={[decimal]::Round($_.SBC,0)}},
        @{n='Interest';e={[decimal]::Round($_.Interest,0)}},
        @{n='Tax';e={[decimal]::Round($_.Tax,0)}},
        @{n='NICommon';e={[decimal]::Round($_.NetIncomeCommon,0)}} |
        Format-Table -AutoSize | Out-String -Width 240 | Write-Output
    Write-Output 'Cash flow and balancing operating-capital schedule:'
    $value.Rows | Select-Object P,
        @{n='D&A';e={[decimal]::Round($_.DandA,0)}},
        @{n='Capex';e={[decimal]::Round($_.Capex,0)}},
        @{n='WC';e={[decimal]::Round($_.WCInvestment,0)}},
        @{n='OtherReinv';e={[decimal]::Round($_.OtherReinvestment,0)}},
        @{n='Borrow';e={[decimal]::Round($_.NetBorrowing,0)}},
        @{n='OwnerCF';e={[decimal]::Round($_.OwnerCashFlow,0)}},
        @{n='IC';e={[decimal]::Round($_.InvestedCapital,0)}},
        @{n='Debt';e={[decimal]::Round($_.Debt,0)}},
        @{n='EquityFund';e={[decimal]::Round($_.EquityFunding,0)}},
        @{n='DF';e={[decimal]::Round($_.DiscountFactor,4)}},
        @{n='PV';e={[decimal]::Round($_.PVCashFlow,0)}} |
        Format-Table -AutoSize | Out-String -Width 240 | Write-Output
    Write-Output ("Terminal: R={0:P2}; g/R={1:P2}; P11 NOPAT={2:N0}; net investment={3:N0}; net borrowing={4:N0}; owner CF={5:N0}; TV={6:N0}; PV10CF={7:N0}; PVTV={8:N0}; equity={9:N0}; unfloored/share={10:N2}; floored/share={11:N2}" -f
        $value.TerminalR,$value.ReinvestmentShare,$value.P11Nopat,$value.P11NetInvestment,$value.P11NetBorrowing,$value.P11OwnerCashFlow,$value.TerminalValue,$value.PVForecast,$value.PVTerminal,$value.Equity,$value.UnflooredPerShare,$value.PerShare)
}

Write-Output "`nSENSITIVITIES"
foreach ($entry in $sensitivities.GetEnumerator()) {
    Write-Output ("{0}: -100bp={1:N2}; +100bp={2:N2}; no borrowing={3:N2}; hold P3 ratios={4:N2}" -f $entry.Key,$entry.Value.Minus100,$entry.Value.Plus100,$entry.Value.NoBorrowing,$entry.Value.HoldRatios)
}

Write-Output "`nO7 Structural Split"
Write-Output ("O1 operating PV={0:N0}; recovery haircut={1:P0}; operating recovery={2:N0}; excess assets={3:N0}; unfloored equity={4:N0}; unfloored/share={5:N2}; floored/share={6:N2}" -f
    ([decimal]$results.O1.PVForecast+[decimal]$results.O1.PVTerminal),$structuralSplitHaircut,$o7OperatingRecovery,$excessAssets,$o7UnflooredEquity,($o7UnflooredEquity/$shares),$o7PerShare)

Write-Output "`nOUTCOMES"
foreach ($entry in $scenarios.GetEnumerator()) {
    Write-Output ("{0}|{1}|{2:N2}|{3:N2}" -f $entry.Key,$entry.Value.Name,$entry.Value.Probability,$results[$entry.Key].PerShare)
}
Write-Output ("O7|Structural Split|0.02|{0:N2}" -f $o7PerShare)

[decimal]$probabilityWeightedValue = 0
foreach ($entry in $scenarios.GetEnumerator()) {
    $probabilityWeightedValue += [decimal]$entry.Value.Probability * [decimal]$results[$entry.Key].PerShare
}
$probabilityWeightedValue += [decimal]0.02 * $o7PerShare
Write-Output ("Probability-weighted value={0:N2}" -f $probabilityWeightedValue)
