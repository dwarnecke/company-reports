Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------- Inputs (USD millions except rates and per-share data) --------------------
[decimal]$TreasuryYield = 0.0492
[decimal]$EquityRiskPremium = 0.0441
[decimal]$DiscountRate = $TreasuryYield + $EquityRiskPremium
[decimal]$TaxRate = 0.2300
[decimal]$DilutedShares = 170.746
[decimal]$Debt = 0.000
[decimal]$LiquidAssets = 7242.947
[decimal]$PotentiallyTrappedCash = 102.000
[decimal]$FY27RevenueGuidanceMidpoint = 3684.500
[decimal]$MinimumCashPercent = 0.0500
[decimal]$MinimumOperatingCash = $FY27RevenueGuidanceMidpoint * $MinimumCashPercent
[decimal]$ExcessAssets = $LiquidAssets - $PotentiallyTrappedCash - $MinimumOperatingCash
[decimal]$DebtShare = 0.0000

# FY2027 midpoint product-area bridge. Services are allocated using the H1 FY2027 mix.
[decimal]$FY27CommercialSubscription = 1405.000
[decimal]$FY27RDQSubscription = 1675.000
[decimal]$FY27Services = 604.500
[decimal]$H1CommercialServices = 117.315
[decimal]$H1RDQServices = 196.657
[decimal]$CommercialServiceShare = $H1CommercialServices / ($H1CommercialServices + $H1RDQServices)
[decimal]$FY27Commercial = $FY27CommercialSubscription + ($FY27Services * $CommercialServiceShare)
[decimal]$FY27RDQ = $FY27RevenueGuidanceMidpoint - $FY27Commercial

# Period 1 is 68/365 of the remainder of FY2027 plus 297/365 of FY2028.
[decimal]$FY27StubWeight = [decimal]68 / [decimal]365
[decimal]$FY28StubWeight = [decimal]297 / [decimal]365

# Normalized opening working capital and operating-balance-sheet ratios.
[decimal]$OpeningNWCRatio = -0.0496
[decimal]$OpeningNWC = $OpeningNWCRatio * $FY27RevenueGuidanceMidpoint
[decimal]$OperatingCashRatio = 0.0500
[decimal]$CurrentOperatingAssetRatio = 0.4590
[decimal]$LongTermOperatingAssetRatio = 0.2979
[decimal]$LongTermOperatingLiabilityRatio = 0.0400

# Return benchmarks.
[decimal]$SoftwareSectorReturnOnCapital = 0.2295
[decimal]$FY26NormalizedOperatingIncome = 946.996
[decimal]$FY26NormalizedNOPAT = $FY26NormalizedOperatingIncome * (1.0000 - $TaxRate)
[decimal]$FY26OperatingInvestedCapital = 813.704
[decimal]$FY26BookROIC = $FY26NormalizedNOPAT / $FY26OperatingInvestedCapital

$Outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Integrated Standard'; Probability=[decimal]0.25
        FY28CommercialGrowth=[decimal]0.15; FY28RDQGrowth=[decimal]0.18; FY28AspenRevenue=[decimal]0
        CommercialGrowth=@([decimal]0.14,0.13,0.12,0.105,0.09,0.075,0.06,0.05,0.04)
        RDQGrowth=@([decimal]0.17,0.16,0.15,0.13,0.11,0.09,0.07,0.055,0.04)
        AspenGrowth=@([decimal]0,0,0,0,0,0,0,0,0)
        Margin=@([decimal]0.31,0.37,0.36); Capex=@([decimal]0.012,0.015,0.013)
        DA=@([decimal]0.012,0.013,0.013); NWC=@([decimal]-0.052,-0.055,-0.055)
        SBC=@([decimal]0.135,0.100,0.070)
        OtherReinvestment=@([decimal]0.020,0.025,0.010)
        TerminalGrowth=[decimal]0.030; ReturnOnNewCapital=$SoftwareSectorReturnOnCapital; HasTerminalMoat=$true
    },
    [pscustomobject]@{
        ID='O2'; Name='Durable Specialist'; Probability=[decimal]0.50
        FY28CommercialGrowth=[decimal]0.10; FY28RDQGrowth=[decimal]0.15; FY28AspenRevenue=[decimal]0
        CommercialGrowth=@([decimal]0.095,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035)
        RDQGrowth=@([decimal]0.14,0.13,0.115,0.10,0.085,0.07,0.055,0.045,0.035)
        AspenGrowth=@([decimal]0,0,0,0,0,0,0,0,0)
        Margin=@([decimal]0.305,0.335,0.320); Capex=@([decimal]0.010,0.012,0.012)
        DA=@([decimal]0.012,0.012,0.012); NWC=@([decimal]-0.050,-0.050,-0.050)
        SBC=@([decimal]0.135,0.110,0.080)
        OtherReinvestment=@([decimal]0.012,0.012,0.008)
        TerminalGrowth=[decimal]0.025; ReturnOnNewCapital=$SoftwareSectorReturnOnCapital; HasTerminalMoat=$true
    },
    [pscustomobject]@{
        ID='O3'; Name='Commercial Fracture'; Probability=[decimal]0.15
        FY28CommercialGrowth=[decimal]-0.05; FY28RDQGrowth=[decimal]0.14; FY28AspenRevenue=[decimal]0
        CommercialGrowth=@([decimal]-0.08,-0.05,-0.02,0.00,0.01,0.02,0.025,0.03,0.03)
        RDQGrowth=@([decimal]0.13,0.12,0.10,0.08,0.07,0.06,0.05,0.04,0.03)
        AspenGrowth=@([decimal]0,0,0,0,0,0,0,0,0)
        Margin=@([decimal]0.28,0.24,0.28); Capex=@([decimal]0.010,0.010,0.012)
        DA=@([decimal]0.012,0.012,0.012); NWC=@([decimal]-0.035,-0.025,-0.020)
        SBC=@([decimal]0.140,0.120,0.090)
        OtherReinvestment=@([decimal]0.015,0.015,0.008)
        TerminalGrowth=[decimal]0.020; ReturnOnNewCapital=$SoftwareSectorReturnOnCapital; HasTerminalMoat=$true
    },
    [pscustomobject]@{
        ID='O4'; Name='Horizontal Breakout'; Probability=[decimal]0.05
        FY28CommercialGrowth=[decimal]0.10; FY28RDQGrowth=[decimal]0.15; FY28AspenRevenue=[decimal]20.000
        CommercialGrowth=@([decimal]0.095,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035)
        RDQGrowth=@([decimal]0.14,0.13,0.115,0.10,0.085,0.07,0.055,0.045,0.035)
        AspenGrowth=@([decimal]1.50,1.00,0.75,0.55,0.40,0.30,0.22,0.16,0.12)
        Margin=@([decimal]0.30,0.30,0.34); Capex=@([decimal]0.013,0.020,0.015)
        DA=@([decimal]0.012,0.014,0.015); NWC=@([decimal]-0.045,-0.045,-0.050)
        SBC=@([decimal]0.135,0.115,0.080)
        OtherReinvestment=@([decimal]0.025,0.030,0.012)
        TerminalGrowth=[decimal]0.030; ReturnOnNewCapital=$SoftwareSectorReturnOnCapital; HasTerminalMoat=$true
    },
    [pscustomobject]@{
        ID='O5'; Name='Suite Commoditized'; Probability=[decimal]0.05
        FY28CommercialGrowth=[decimal]-0.12; FY28RDQGrowth=[decimal]-0.08; FY28AspenRevenue=[decimal]0
        CommercialGrowth=@([decimal]-0.15,-0.12,-0.08,-0.04,0.00,0.01,0.01,0.01,0.01)
        RDQGrowth=@([decimal]-0.10,-0.08,-0.05,-0.02,0.00,0.01,0.01,0.01,0.01)
        AspenGrowth=@([decimal]0,0,0,0,0,0,0,0,0)
        Margin=@([decimal]0.22,0.08,0.15); Capex=@([decimal]0.008,0.006,0.010)
        DA=@([decimal]0.012,0.011,0.010); NWC=@([decimal]-0.020,0.000,0.000)
        SBC=@([decimal]0.145,0.130,0.100)
        OtherReinvestment=@([decimal]0.020,0.015,0.006)
        TerminalGrowth=[decimal]0.010; ReturnOnNewCapital=$DiscountRate; HasTerminalMoat=$false
    }
)

# -------------------- Calculation functions --------------------
function Get-FadedRate {
    param([decimal[]]$Points, [int]$Period)
    if ($Period -le 3) {
        return $Points[0] + (($Points[1] - $Points[0]) * ([decimal]($Period - 1) / [decimal]2))
    }
    return $Points[1] + (($Points[2] - $Points[1]) * ([decimal]($Period - 3) / [decimal]7))
}

function Get-Valuation {
    param(
        [pscustomobject]$Outcome,
        [decimal]$Rate,
        [decimal]$BorrowingShare,
        [bool]$HoldPreFadeRatios
    )

    [decimal]$fy28Commercial = $FY27Commercial * (1.0000 + $Outcome.FY28CommercialGrowth)
    [decimal]$fy28RDQ = $FY27RDQ * (1.0000 + $Outcome.FY28RDQGrowth)
    [decimal]$commercial = ($FY27Commercial * $FY27StubWeight) + ($fy28Commercial * $FY28StubWeight)
    [decimal]$rdq = ($FY27RDQ * $FY27StubWeight) + ($fy28RDQ * $FY28StubWeight)
    [decimal]$aspen = $Outcome.FY28AspenRevenue * $FY28StubWeight
    [decimal]$priorNWC = $OpeningNWC
    [decimal]$pvCashFlow = 0
    [decimal]$discountFactor = 1
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        if ($period -gt 1) {
            $growthIndex = $period - 2
            $commercial *= (1.0000 + $Outcome.CommercialGrowth[$growthIndex])
            $rdq *= (1.0000 + $Outcome.RDQGrowth[$growthIndex])
            $aspen *= (1.0000 + $Outcome.AspenGrowth[$growthIndex])
        }

        [decimal]$revenue = $commercial + $rdq + $aspen
        [decimal]$margin = Get-FadedRate -Points $Outcome.Margin -Period $period
        [decimal]$capexRatio = Get-FadedRate -Points $Outcome.Capex -Period $period
        [decimal]$daRatio = Get-FadedRate -Points $Outcome.DA -Period $period
        [decimal]$nwcRatio = Get-FadedRate -Points $Outcome.NWC -Period $period
        if ($HoldPreFadeRatios -and $period -gt 3) {
            $margin = $Outcome.Margin[1]
            $capexRatio = $Outcome.Capex[1]
            $daRatio = $Outcome.DA[1]
            $nwcRatio = $Outcome.NWC[1]
        }
        [decimal]$otherRatio = Get-FadedRate -Points $Outcome.OtherReinvestment -Period $period
        [decimal]$sbcRatio = Get-FadedRate -Points $Outcome.SBC -Period $period

        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$sbc = $revenue * $sbcRatio
        [decimal]$tax = $operatingIncome * $TaxRate
        [decimal]$netIncome = $operatingIncome - $tax
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$endingNWC = $revenue * $nwcRatio
        [decimal]$workingCapitalInvestment = $endingNWC - $priorNWC
        [decimal]$otherReinvestment = $revenue * $otherRatio
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = $BorrowingShare * $netInvestment
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        # Ratio-based operating balance sheet; operating equity is the balancing account.
        [decimal]$operatingCash = $revenue * $OperatingCashRatio
        [decimal]$currentOperatingAssets = $revenue * $CurrentOperatingAssetRatio
        [decimal]$longTermOperatingAssets = $revenue * $LongTermOperatingAssetRatio
        [decimal]$totalOperatingAssets = $operatingCash + $currentOperatingAssets + $longTermOperatingAssets
        [decimal]$currentOperatingLiabilities = $currentOperatingAssets - $endingNWC
        [decimal]$longTermOperatingLiabilities = $revenue * $LongTermOperatingLiabilityRatio
        [decimal]$totalOperatingLiabilities = $currentOperatingLiabilities + $longTermOperatingLiabilities
        [decimal]$endingDebt = $Debt + ($BorrowingShare * (($capex - $da) + $workingCapitalInvestment + $otherReinvestment))
        [decimal]$operatingEquity = $totalOperatingAssets - $totalOperatingLiabilities - $endingDebt
        [decimal]$balanceCheck = $totalOperatingAssets - $totalOperatingLiabilities - $endingDebt - $operatingEquity

        $discountFactor /= (1.0000 + $Rate)
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvCashFlow += $presentValue

        $rows += [pscustomobject]@{
            Period=$period; Commercial=$commercial; RDQ=$rdq; Aspen=$aspen; Revenue=$revenue
            Margin=$margin; OperatingIncome=$operatingIncome; SBC=$sbc; Tax=$tax; NetIncome=$netIncome
            DA=$da; Capex=$capex; WCInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow
            OperatingAssets=$totalOperatingAssets; OperatingLiabilities=$totalOperatingLiabilities
            Debt=$endingDebt; OperatingEquity=$operatingEquity; BalanceCheck=$balanceCheck
            DiscountFactor=$discountFactor; PresentValue=$presentValue
        }
        $priorNWC = $endingNWC
    }

    [decimal]$terminalMargin = if ($HoldPreFadeRatios) { $Outcome.Margin[1] } else { $Outcome.Margin[2] }
    [decimal]$terminalRevenue = $rows[-1].Revenue * (1.0000 + $Outcome.TerminalGrowth)
    [decimal]$terminalOperatingIncome = $terminalRevenue * $terminalMargin
    [decimal]$terminalNOPAT = $terminalOperatingIncome * (1.0000 - $TaxRate)
    [decimal]$returnOnCapital = if ($Outcome.HasTerminalMoat) { $Outcome.ReturnOnNewCapital } else { $Rate }
    [decimal]$terminalNetInvestment = ($Outcome.TerminalGrowth / $returnOnCapital) * $terminalNOPAT
    [decimal]$terminalOwnerCashFlow = $terminalNOPAT - $terminalNetInvestment + ($BorrowingShare * $terminalNetInvestment)
    [decimal]$terminalValue = $terminalOwnerCashFlow / ($Rate - $Outcome.TerminalGrowth)
    [decimal]$presentValueTerminal = $terminalValue * $rows[-1].DiscountFactor
    [decimal]$enterpriseValue = $pvCashFlow + $presentValueTerminal
    [decimal]$unflooredEquityValue = $enterpriseValue + $ExcessAssets
    [decimal]$equityValue = if ($unflooredEquityValue -lt 0) { 0 } else { $unflooredEquityValue }
    [decimal]$perShare = $equityValue / $DilutedShares

    return [pscustomobject]@{
        ID=$Outcome.ID; Name=$Outcome.Name; Probability=$Outcome.Probability; Rows=$rows
        Rate=$Rate; TerminalGrowth=$Outcome.TerminalGrowth; ReturnOnCapital=$returnOnCapital
        TerminalReinvestmentShare=($Outcome.TerminalGrowth / $returnOnCapital)
        TerminalNOPAT=$terminalNOPAT; TerminalNetInvestment=$terminalNetInvestment
        TerminalOwnerCashFlow=$terminalOwnerCashFlow; TerminalValue=$terminalValue
        PVCashFlow=$pvCashFlow; PVTerminal=$presentValueTerminal; EnterpriseValue=$enterpriseValue
        UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue; PerShare=$perShare
    }
}

# -------------------- Required arithmetic check --------------------
[decimal]$KnownDiscount = [decimal]100 / (1.0000 + [decimal]0.10)
[decimal]$KnownExpected = [decimal]'90.90909090909090909090909091'
[decimal]$KnownTolerance = [decimal]'0.00000000000000000000000001'
if (($KnownDiscount - $KnownExpected) -gt $KnownTolerance) {
    throw 'Known discount-factor check failed.'
}

# -------------------- Run base and sensitivities --------------------
$Results = @()
foreach ($outcome in $Outcomes) {
    $base = Get-Valuation -Outcome $outcome -Rate $DiscountRate -BorrowingShare $DebtShare -HoldPreFadeRatios $false
    $minus100 = Get-Valuation -Outcome $outcome -Rate ($DiscountRate - [decimal]0.0100) -BorrowingShare $DebtShare -HoldPreFadeRatios $false
    $plus100 = Get-Valuation -Outcome $outcome -Rate ($DiscountRate + [decimal]0.0100) -BorrowingShare $DebtShare -HoldPreFadeRatios $false
    $noBorrowing = Get-Valuation -Outcome $outcome -Rate $DiscountRate -BorrowingShare ([decimal]0) -HoldPreFadeRatios $false
    $preFade = Get-Valuation -Outcome $outcome -Rate $DiscountRate -BorrowingShare $DebtShare -HoldPreFadeRatios $true
    $Results += [pscustomobject]@{ Base=$base; Minus100=$minus100; Plus100=$plus100; NoBorrowing=$noBorrowing; PreFade=$preFade }
}

[decimal]$ProbabilityCheck = ($Outcomes | Measure-Object -Property Probability -Sum).Sum
if ($ProbabilityCheck -ne [decimal]1.00) { throw "Probabilities sum to $ProbabilityCheck, not 1.00." }
foreach ($result in $Results) {
    foreach ($row in $result.Base.Rows) {
        if ($row.BalanceCheck -ne [decimal]0) { throw "$($result.Base.ID) period $($row.Period) does not balance." }
    }
}

[decimal]$WeightedPerShare = 0
foreach ($result in $Results) { $WeightedPerShare += $result.Base.Probability * $result.Base.PerShare }

"Known calculation: PV of 100 in one year at 10% = {0:N12}" -f $KnownDiscount
"r={0:P4}; minimum cash={1:N3}; excess assets={2:N3}; shares={3:N3}; L={4:P2}" -f $DiscountRate,$MinimumOperatingCash,$ExcessAssets,$DilutedShares,$DebtShare
"FY27 bridge: Commercial={0:N3}; R&D+Quality={1:N3}; Commercial services share={2:P4}" -f $FY27Commercial,$FY27RDQ,$CommercialServiceShare
"FY26 normalized book ROIC={0:P4}; software benchmark R={1:P4}" -f $FY26BookROIC,$SoftwareSectorReturnOnCapital

foreach ($result in $Results) {
    "`n{0} {1}" -f $result.Base.ID,$result.Base.Name
    'Operating: P | Commercial | R&D+Quality | Aspen | Revenue | Op margin | Op income | SBC included | Tax | Net income'
    foreach ($row in $result.Base.Rows) {
        "{0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:P1} | {6:N1} | {7:N1} | {8:N1} | {9:N1}" -f $row.Period,$row.Commercial,$row.RDQ,$row.Aspen,$row.Revenue,$row.Margin,$row.OperatingIncome,$row.SBC,$row.Tax,$row.NetIncome
    }
    'Cash flow: P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | DF | PV'
    foreach ($row in $result.Base.Rows) {
        "{0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N6} | {8:N1}" -f $row.Period,$row.DA,$row.Capex,$row.WCInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.DiscountFactor,$row.PresentValue
    }
    'Balance sheet: P | Operating assets | Operating liabilities | Debt | Operating equity | Check'
    foreach ($row in $result.Base.Rows) {
        "{0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1}" -f $row.Period,$row.OperatingAssets,$row.OperatingLiabilities,$row.Debt,$row.OperatingEquity,$row.BalanceCheck
    }
    "PV cash flows={0:N3}; PV terminal={1:N3}; EV={2:N3}; excess={3:N3}; unfloored equity={4:N3}; per share={5:N2}; TV/EV={6:P2}" -f $result.Base.PVCashFlow,$result.Base.PVTerminal,$result.Base.EnterpriseValue,$ExcessAssets,$result.Base.UnflooredEquityValue,$result.Base.PerShare,($result.Base.PVTerminal/$result.Base.EnterpriseValue)
    "Terminal: g={0:P2}; R={1:P2}; reinvestment/NOPAT={2:P2}; P11 NOPAT={3:N3}; net investment={4:N3}; owner cash flow={5:N3}; TV={6:N3}" -f $result.Base.TerminalGrowth,$result.Base.ReturnOnCapital,$result.Base.TerminalReinvestmentShare,$result.Base.TerminalNOPAT,$result.Base.TerminalNetInvestment,$result.Base.TerminalOwnerCashFlow,$result.Base.TerminalValue
    "Sensitivity/share: r-100bp={0:N2}; r+100bp={1:N2}; no borrowing={2:N2}; hold P3 ratios={3:N2}" -f $result.Minus100.PerShare,$result.Plus100.PerShare,$result.NoBorrowing.PerShare,$result.PreFade.PerShare
}

"`nProbability-weighted value/share={0:N2}" -f $WeightedPerShare
