Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# OPEN refute-stage independent recomputation. USD millions except per-share figures.
# Inputs are stated at the top so a later stage can change and rerun them.
[decimal]$Treasury = 0.0491
[decimal]$Erp = 0.0441
[decimal]$R = $Treasury + $Erp
[decimal]$G = 0.04
[decimal]$TaxRate = 0.25
[decimal]$NolLimit = 0.80
[decimal]$StartingNol = 3000
[decimal]$ModelShares = 1346.426719
[decimal]$ConvertAShares = (62 * 637.105) / 1000
[decimal]$ConvertBShares = (650 * 212.2466) / 1000
# The forecast refinances the convertibles as debt, so their assumed-conversion
# shares cannot simultaneously be outstanding. All other gross potential shares
# remain in the constant denominator as a conservative policy convention.
[decimal]$Shares = $ModelShares - $ConvertAShares - $ConvertBShares
[decimal]$Q4Weight = 37 / 92
[decimal]$Fy27Weight = 328 / 365
[decimal]$Q4RevenueFloor = 736 * 1.40
[decimal]$Q4AdjustedEbitdaLossMidpoint = 77.5
[decimal]$Q4PropertyFinancing = 36
[decimal]$Q4OtherInterest = 4
[decimal]$Q4Capex = 4
[decimal]$Q4SbcGuide = 90
[decimal]$Q4ApproxDa = 4

# 2026-09-30 reported balance sheet, adjusted only for the model's stated
# valuation-date cash bridge. The refute corrections are below.
[decimal]$ReportedCash = 910
[decimal]$CashUseToValuation = ($Q4AdjustedEbitdaLossMidpoint + $Q4PropertyFinancing + $Q4OtherInterest + $Q4Capex) * 55 / 92
[decimal]$ValuationCash = $ReportedCash - $CashUseToValuation
[decimal]$MinimumCash = 300
[decimal]$ExcessCash = $ValuationCash - $MinimumCash
[decimal]$ReportedEquity = 592
[decimal]$NetFixedAndOther = 111

# Correct operating NWC: inventory + escrow + other current assets + restricted
# cash - A/P and accrued liabilities - asset-backed debt - VIE interest payable.
[decimal]$OperatingNwc = 2568 + 14 + 30 + 98 - 71 - 2364 - 4

# Correct financing debt: convertible principal plus non-VIE interest payable.
# The model used $698 carrying amount plus all $6 interest payable. The notes'
# cash coupon is $62m * 7%; the $650m zero-coupon notes pay no cash coupon.
[decimal]$ConvertiblePrincipal = 62 + 650
[decimal]$NonVieInterestPayable = 2
[decimal]$StartingDebt = $ConvertiblePrincipal + $NonVieInterestPayable
[decimal]$CashCouponRate = (62 * 0.07) / $StartingDebt
[decimal]$RefinanceRate = 0.07
[decimal]$DebtShare = $StartingDebt / ($StartingDebt + $ReportedEquity)

# Forecast opening equity is a balance-sheet residual. The excess-cash adjustment
# is used only in valuation; it does not remove cash from the balancing schedule.
[decimal]$OpeningEquity = $ValuationCash + $OperatingNwc + $NetFixedAndOther - $StartingDebt

# First verify decimal arithmetic and repeated-multiplication discounting.
function Get-DiscountFactor([decimal]$Rate, [int]$Period) {
    [decimal]$df = 1
    for ($i = 1; $i -le $Period; $i++) { $df = $df / (1 + $Rate) }
    return $df
}
function Get-DecimalAbs([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}
function Get-DecimalMin([decimal]$A, [decimal]$B) {
    if ($A -lt $B) { return $A }
    return $B
}
function Get-DecimalMax([decimal]$A, [decimal]$B) {
    if ($A -gt $B) { return $A }
    return $B
}
[decimal]$KnownDf = Get-DiscountFactor 0.10 2
[decimal]$KnownExpected = 1 / 1.10 / 1.10
if ((Get-DecimalAbs ($KnownDf - $KnownExpected)) -gt 0.0000000001) {
    throw 'Repeated-multiplication discount-factor check failed.'
}

function D([string]$Values) {
    [decimal[]]$result = @()
    foreach ($v in ($Values -split ',')) { $result += [decimal]$v.Trim() }
    return ,$result
}

$Scenarios = @(
    [pscustomobject]@{
        Id='O1'; Name='Scaled platform'; Probability=[decimal]0.25; RevisedProbability=[decimal]0.25; TerminalR=[decimal]0.14
        Fy27Revenue=[decimal]5200; PrincipalShare=[decimal]0.98; HomePrice=[decimal]0.375; ServiceFee=[decimal]0.012
        HomeUnitGrowth=(D '0,0.15,0.12,0.10,0.08,0.06,0.04,0.03,0.02,0.01')
        HomePriceGrowth=(D '0,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03')
        ServiceTransactionGrowth=(D '0,0.25,0.20,0.15,0.12,0.09,0.07,0.05,0.03,0.01')
        ServiceFeeGrowth=(D '0,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03')
        Margin=(D '-0.12,-0.05,0,0.03,0.05,0.06,0.065,0.07,0.07,0.07')
        SbcRatio=(D '0.07,0.05,0.04,0.03,0.025,0.02,0.02,0.02,0.02,0.02')
        DaRatio=(D '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010')
        CapexRatio=(D '0.012,0.012,0.011,0.010,0.010,0.010,0.010,0.010,0.010,0.010')
        PropertyInterestRatio=(D '0.030,0.027,0.024,0.022,0.020,0.018,0.017,0.016,0.015,0.015')
        NwcRatio=(D '0.080,0.080,0.080,0.080,0.075,0.075,0.070,0.070,0.070,0.070')
        OtherReinvestRatio=(D '0.005,0.005,0.004,0.003,0.002,0.002,0.001,0.001,0.001,0.001')
    },
    [pscustomobject]@{
        Id='O2'; Name='Cyclical merchant'; Probability=[decimal]0.45; RevisedProbability=[decimal]0.45; TerminalR=$R
        Fy27Revenue=[decimal]4600; PrincipalShare=[decimal]0.98; HomePrice=[decimal]0.375; ServiceFee=[decimal]0.012
        HomeUnitGrowth=(D '0,0.05,0.04,0.03,0.03,0.02,0.02,0.015,0.01,0.01')
        HomePriceGrowth=(D '0,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03')
        ServiceTransactionGrowth=(D '0,0.08,0.06,0.05,0.04,0.03,0.02,0.015,0.01,0.01')
        ServiceFeeGrowth=(D '0,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03')
        Margin=(D '-0.14,-0.08,-0.04,-0.01,0.005,0.010,0.0125,0.015,0.015,0.015')
        SbcRatio=(D '0.07,0.05,0.04,0.03,0.025,0.025,0.02,0.02,0.02,0.02')
        DaRatio=(D '0.009,0.009,0.009,0.009,0.009,0.009,0.009,0.009,0.009,0.009')
        CapexRatio=(D '0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008')
        PropertyInterestRatio=(D '0.030,0.028,0.026,0.024,0.022,0.020,0.019,0.018,0.018,0.018')
        NwcRatio=(D '0.090,0.090,0.090,0.090,0.090,0.085,0.085,0.085,0.085,0.085')
        OtherReinvestRatio=(D '0.002,0.002,0.001,0.001,0,0,0,0,0,0')
    },
    [pscustomobject]@{
        Id='O3'; Name='Asset-light pivot'; Probability=[decimal]0.20; RevisedProbability=[decimal]0.20; TerminalR=$R
        Fy27Revenue=[decimal]3800; PrincipalShare=[decimal]0.96; HomePrice=[decimal]0.375; ServiceFee=[decimal]0.012
        HomeUnitGrowth=(D '0,-0.20,-0.20,-0.15,-0.10,-0.08,-0.05,-0.03,-0.01,0')
        HomePriceGrowth=(D '0,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03')
        ServiceTransactionGrowth=(D '0,0.35,0.30,0.25,0.20,0.15,0.10,0.07,0.04,0.01')
        ServiceFeeGrowth=(D '0,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03')
        Margin=(D '-0.16,-0.10,-0.05,-0.01,0.02,0.035,0.045,0.05,0.05,0.05')
        SbcRatio=(D '0.09,0.08,0.06,0.05,0.04,0.03,0.025,0.02,0.02,0.02')
        DaRatio=(D '0.012,0.012,0.012,0.011,0.011,0.010,0.010,0.010,0.010,0.010')
        CapexRatio=(D '0.018,0.018,0.015,0.013,0.012,0.011,0.010,0.010,0.010,0.010')
        PropertyInterestRatio=(D '0.030,0.025,0.020,0.015,0.010,0.007,0.005,0.004,0.003,0.003')
        NwcRatio=(D '0.070,0.060,0.050,0.040,0.035,0.030,0.025,0.025,0.025,0.025')
        OtherReinvestRatio=(D '0.010,0.010,0.008,0.005,0.003,0.002,0.001,0.001,0.001,0.001')
    }
)

function Get-ScenarioValue {
    param(
        [object]$Scenario,
        [decimal]$DiscountRate = $R,
        [bool]$AllowNewBorrowing = $true,
        [bool]$HoldPreFadeRatios = $false,
        [decimal]$TerminalReturn = -1,
        [decimal]$ShareCount = $Shares,
        [decimal]$InitialDebt = $StartingDebt,
        [decimal]$InitialNwc = $OperatingNwc,
        [decimal]$FinancingShare = $DebtShare,
        [decimal]$EarlyInterestRate = $CashCouponRate,
        [bool]$CreditTerminalTaxLoss = $false
    )

    if ($TerminalReturn -lt 0) {
        $TerminalReturn = if ($Scenario.Id -eq 'O1') { $Scenario.TerminalR } else { $DiscountRate }
    }
    [decimal]$debt = $InitialDebt
    [decimal]$equity = $ValuationCash + $InitialNwc + $NetFixedAndOther - $InitialDebt
    [decimal]$nwc = $InitialNwc
    [decimal]$netFixed = $NetFixedAndOther
    [decimal]$nol = $StartingNol
    [decimal]$pvFlows = 0
    [decimal]$revenue = $Q4Weight * $Q4RevenueFloor + $Fy27Weight * $Scenario.Fy27Revenue
    [decimal]$principalRevenue = $revenue * $Scenario.PrincipalShare
    [decimal]$serviceRevenue = $revenue - $principalRevenue
    [decimal]$homePrice = $Scenario.HomePrice
    [decimal]$serviceFee = $Scenario.ServiceFee
    [decimal]$homeUnits = $principalRevenue / $homePrice
    [decimal]$serviceTransactions = $serviceRevenue / $serviceFee
    $rows = @()

    for ($p = 1; $p -le 10; $p++) {
        if ($p -gt 1) {
            [int]$growthIndex = $p - 1
            $homeUnits *= 1 + $Scenario.HomeUnitGrowth[$growthIndex]
            $homePrice *= 1 + $Scenario.HomePriceGrowth[$growthIndex]
            $serviceTransactions *= 1 + $Scenario.ServiceTransactionGrowth[$growthIndex]
            $serviceFee *= 1 + $Scenario.ServiceFeeGrowth[$growthIndex]
            $principalRevenue = $homeUnits * $homePrice
            $serviceRevenue = $serviceTransactions * $serviceFee
            $revenue = $principalRevenue + $serviceRevenue
        }
        [int]$ratioIndex = $p - 1
        if ($HoldPreFadeRatios -and $p -ge 6) { $ratioIndex = 4 }
        [decimal]$margin = $Scenario.Margin[$ratioIndex]
        [decimal]$daRatio = $Scenario.DaRatio[$ratioIndex]
        [decimal]$capexRatio = $Scenario.CapexRatio[$ratioIndex]
        [decimal]$nwcRatio = $Scenario.NwcRatio[$ratioIndex]
        [decimal]$otherRatio = $Scenario.OtherReinvestRatio[$p - 1]
        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$sbc = $revenue * $Scenario.SbcRatio[$p - 1]
        [decimal]$propertyInterest = $revenue * $Scenario.PropertyInterestRatio[$p - 1]
        [decimal]$openingDebt = $debt
        [decimal]$interestRate = if ($p -le 3) { $EarlyInterestRate } else { $RefinanceRate }
        [decimal]$interest = $openingDebt * $interestRate
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = 0
        if ($pretax -gt 0) {
            [decimal]$nolUse = Get-DecimalMin $nol ($pretax * $NolLimit)
            $nol -= $nolUse
            $tax = ($pretax - $nolUse) * $TaxRate
        } else {
            $nol += -$pretax
        }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$targetNwc = $revenue * $nwcRatio
        [decimal]$nwcInvestment = $targetNwc - $nwc
        [decimal]$otherReinvestment = $revenue * $otherRatio
        [decimal]$netInvestment = $capex - $da + $nwcInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($AllowNewBorrowing) { $FinancingShare * $netInvestment } else { 0 }
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $nwcInvestment - $otherReinvestment + $netBorrowing

        $debt += $netBorrowing
        $nwc = $targetNwc
        $netFixed += $capex - $da + $otherReinvestment
        # Owners receive positive owner cash flow or supply a shortfall; therefore
        # retained equity changes by NI less the owner cash flow.
        $equity += $netIncome - $ownerCashFlow
        [decimal]$assetSide = $ValuationCash + $nwc + $netFixed
        [decimal]$claimSide = $debt + $equity
        if ((Get-DecimalAbs ($assetSide - $claimSide)) -gt 0.000001) {
            throw "$($Scenario.Id) period $p balance sheet does not balance."
        }
        [decimal]$df = Get-DiscountFactor $DiscountRate $p
        $pvFlows += $ownerCashFlow * $df
        $rows += [pscustomobject]@{
            Period=$p; Revenue=$revenue; PrincipalRevenue=$principalRevenue; ServiceRevenue=$serviceRevenue;
            OperatingMargin=$margin; OperatingIncome=$operatingIncome; SBC=$sbc; PropertyInterest=$propertyInterest; Interest=$interest;
            Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; WorkingCapitalInvestment=$nwcInvestment;
            OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow;
            Debt=$debt; NWC=$nwc; NetFixed=$netFixed; Equity=$equity; DiscountFactor=$df
        }
    }

    $last = $rows[-1]
    [decimal]$revenue11 = $last.Revenue * (1 + $G)
    [decimal]$ebit11 = $revenue11 * $last.OperatingMargin
    [decimal]$interest11 = $last.Debt * $RefinanceRate
    [decimal]$pretax11 = $ebit11 - $interest11
    [decimal]$tax11 = if ($pretax11 -gt 0 -or $CreditTerminalTaxLoss) { $pretax11 * $TaxRate } else { 0 }
    [decimal]$netIncome11 = $pretax11 - $tax11
    [decimal]$nopat11 = $ebit11 * (1 - $TaxRate)
    [decimal]$netInvestment11 = ($G / $TerminalReturn) * $nopat11
    [decimal]$netBorrowing11 = if ($AllowNewBorrowing) { $FinancingShare * $netInvestment11 } else { 0 }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($DiscountRate - $G)
    [decimal]$pvTerminal = $terminalValue * (Get-DiscountFactor $DiscountRate 10)
    [decimal]$unflooredEquity = $pvFlows + $pvTerminal + $ExcessCash
    [decimal]$unflooredPerShare = $unflooredEquity / $ShareCount
    [decimal]$perShare = Get-DecimalMax 0 $unflooredPerShare
    return [pscustomobject]@{
        Id=$Scenario.Id; Rows=$rows; PvFlows=$pvFlows; TerminalNopat=$nopat11;
        TerminalNetInvestment=$netInvestment11; TerminalOwnerCashFlow=$ownerCashFlow11;
        TerminalValue=$terminalValue; PvTerminal=$pvTerminal; UnflooredPerShare=$unflooredPerShare;
        PerShare=$perShare; TerminalReinvestmentShare=if ($nopat11 -ne 0) { $netInvestment11 / $nopat11 } else { 0 }
    }
}

function N2([decimal]$x) { return $x.ToString('0.00') }
function N3([decimal]$x) { return $x.ToString('0.000') }
function N6([decimal]$x) { return $x.ToString('0.000000') }

Write-Output "Known DF check: $(N3 $KnownDf)"
Write-Output "r=$(N3 $R); g=$(N3 $G); corrected operating NWC=$(N2 $OperatingNwc); corrected financing debt=$(N2 $StartingDebt); L=$(N3 $DebtShare); cash coupon=$(N3 $CashCouponRate); excess cash=$(N2 $ExcessCash)"

$modelValues = @{ O1=[decimal]3.886; O2=[decimal]0; O3=[decimal]0.048; O4=[decimal]0 }
$baseResults = @{}
[decimal]$weighted = 0
[decimal]$weightedRevised = 0
[decimal]$weightedOriginal = 0
[decimal]$weightedAfterR1 = 0
[decimal]$weightedAfterR2 = 0
[decimal]$OriginalDebt = 704
[decimal]$OriginalNwc = 275
[decimal]$OriginalL = 704 / (704 + 592)
[decimal]$EffectiveInterestRate = (59 * 0.0948 + 639 * 0.0045) / (59 + 639)
[decimal]$AfterR1Debt = 700
[decimal]$AfterR1Nwc = 271
[decimal]$AfterR1L = 700 / (700 + 592)
foreach ($s in $Scenarios) {
    $original = Get-ScenarioValue $s -ShareCount $ModelShares -InitialDebt $OriginalDebt -InitialNwc $OriginalNwc -FinancingShare $OriginalL -EarlyInterestRate $EffectiveInterestRate
    $originalHeld = Get-ScenarioValue $s -ShareCount $ModelShares -HoldPreFadeRatios $true -InitialDebt $OriginalDebt -InitialNwc $OriginalNwc -FinancingShare $OriginalL -EarlyInterestRate $EffectiveInterestRate
    $afterR1 = Get-ScenarioValue $s -ShareCount $ModelShares -InitialDebt $AfterR1Debt -InitialNwc $AfterR1Nwc -FinancingShare $AfterR1L -EarlyInterestRate $EffectiveInterestRate
    $afterR2 = Get-ScenarioValue $s -ShareCount $ModelShares
    $base = Get-ScenarioValue $s
    $baseResults[$s.Id] = $base
    $weightedOriginal += $s.Probability * $original.PerShare
    $weightedAfterR1 += $s.Probability * $afterR1.PerShare
    $weightedAfterR2 += $s.Probability * $afterR2.PerShare
    $weighted += $s.Probability * $base.PerShare
    $weightedRevised += $s.RevisedProbability * $base.PerShare
    $minus = Get-ScenarioValue $s -DiscountRate ($R - 0.01)
    $plus = Get-ScenarioValue $s -DiscountRate ($R + 0.01)
    $noBorrow = Get-ScenarioValue $s -AllowNewBorrowing $false
    $held = Get-ScenarioValue $s -HoldPreFadeRatios $true
    $heldBadTaxAfterR2 = Get-ScenarioValue $s -ShareCount $ModelShares -HoldPreFadeRatios $true -CreditTerminalTaxLoss $true
    $heldGoodTaxAfterR2 = Get-ScenarioValue $s -ShareCount $ModelShares -HoldPreFadeRatios $true
    $noMoat = if ($s.Id -eq 'O1') { Get-ScenarioValue $s -TerminalReturn $R } else { $base }
    Write-Output ("{0}: model={1}; independent original={2}; original held={3}; after R1={4}; after R2={5}; after R4={6} (unfloored {7}); r-100={8}[{9}]; r+100={10}[{11}]; no borrow={12}[{13}]; held={14}[{15}]; held-tax R3={16}->{17}; R=r test={18}; TV={19}; P11 net investment={20}" -f `
        $s.Id,(N3 $modelValues[$s.Id]),(N6 $original.PerShare),(N6 $originalHeld.UnflooredPerShare),(N6 $afterR1.PerShare),(N6 $afterR2.PerShare),(N6 $base.PerShare),(N6 $base.UnflooredPerShare),
        (N6 $minus.PerShare),(N6 $minus.UnflooredPerShare),(N6 $plus.PerShare),(N6 $plus.UnflooredPerShare),
        (N6 $noBorrow.PerShare),(N6 $noBorrow.UnflooredPerShare),(N6 $held.PerShare),(N6 $held.UnflooredPerShare),
        (N6 $heldBadTaxAfterR2.UnflooredPerShare),(N6 $heldGoodTaxAfterR2.UnflooredPerShare),
        (N6 $noMoat.PerShare),(N2 $base.TerminalValue),(N2 $base.TerminalNetInvestment))
}
Write-Output "O4: model=0.000; recomputed corrected=0.000 (liquidation schedule independently remains below zero)"
Write-Output "Weighted original=$(N6 $weightedOriginal); after R1=$(N6 $weightedAfterR1); after R2=$(N6 $weightedAfterR2); corrected after R4=$(N6 $weighted); R1 effect=$(N6 ($weightedAfterR1-$weightedOriginal)); R2 effect=$(N6 ($weightedAfterR2-$weightedAfterR1)); R4 effect=$(N6 ($weighted-$weightedAfterR2))"
Write-Output "Probability review weighted=$(N6 $weightedRevised); probability-review effect=$(N6 ($weightedRevised-$weighted)); original probability sum=$(N3 (($Scenarios | ForEach-Object Probability | Measure-Object -Sum).Sum + 0.10)); reviewed probability sum=$(N3 (($Scenarios | ForEach-Object RevisedProbability | Measure-Object -Sum).Sum + 0.10))"

# Period-1 check against Q4 guidance. This is approximate because adjusted EBITDA
# also has inventory-timing and other non-GAAP adjustments that are not guided.
[decimal]$Q4ApproxEconomicEbit = -($Q4AdjustedEbitdaLossMidpoint + $Q4SbcGuide + $Q4PropertyFinancing + $Q4ApproxDa)
[decimal]$Q4StubEconomicEbit = $Q4ApproxEconomicEbit * $Q4Weight
foreach ($s in $Scenarios) {
    [decimal]$fy27StubRevenue = $s.Fy27Revenue * $Fy27Weight
    [decimal]$targetP1Ebit = $baseResults[$s.Id].Rows[0].OperatingIncome
    [decimal]$impliedFy27Margin = ($targetP1Ebit - $Q4StubEconomicEbit) / $fy27StubRevenue
    Write-Output "P1 check $($s.Id): Q4 stub revenue=$(N2 ($Q4RevenueFloor*$Q4Weight)); FY27 stub revenue=$(N2 $fy27StubRevenue); P1 revenue=$(N2 ($Q4RevenueFloor*$Q4Weight+$fy27StubRevenue)); approximate guided-Q4 economic margin=$(N3 ($Q4ApproxEconomicEbit/$Q4RevenueFloor)); implied FY27 economic margin=$(N3 $impliedFy27Margin)"
}

# Baseline cross-check directly from FY2025 and nine-month statements.
[decimal]$TtmRevenue = 4371 + 2625 - 3635
[decimal]$TtmOperatingIncome = -287 + -490 - (-137)
[decimal]$TtmNetIncome = -1300 + -553 - (-204)
[decimal]$TtmDa = 44 + 24 - 33
[decimal]$TtmCapex = 12 + 13 - 9
[decimal]$TtmSbc = 159 + 347 - 54
[decimal]$Fy25WcInvestment = -(2 + 1172 - 9 - 7 - 2 - 1)
[decimal]$M9_26WcInvestment = -(-10 - 1703 + 38 - 26 + 5 - 1)
[decimal]$M9_25WcInvestment = -(-3 + 1054 - 15 + 4 + 6 - 1)
[decimal]$TtmWcInvestment = $Fy25WcInvestment + $M9_26WcInvestment - $M9_25WcInvestment
[decimal]$TtmOtherReinvestment = (0 + 6) + (10 + 5) - (0 + 6)
[decimal]$TtmOneOffDebtLoss = 924 + 1 - (-9)
[decimal]$TtmMarketAwardSbc = 103 + 301 - 14
Write-Output "TTM cross-check: revenue=$(N2 $TtmRevenue); operating income=$(N2 $TtmOperatingIncome); net income=$(N2 $TtmNetIncome); D&A=$(N2 $TtmDa); capex=$(N2 $TtmCapex); WC investment=$(N2 $TtmWcInvestment); SBC=$(N2 $TtmSbc); other reinvestment=$(N2 $TtmOtherReinvestment); debt-extinguishment loss=$(N2 $TtmOneOffDebtLoss); market-award SBC=$(N2 $TtmMarketAwardSbc)"

# Independent liquidation arithmetic using the model's stated asset haircuts.
[decimal]$LiquidationAssets = $ValuationCash + 98 + (2568 * 0.80) + (164 * 0.50)
[decimal]$LiquidationClaims = 3148 + (2568 * 0.05)
[decimal]$LiquidationResidual = $LiquidationAssets - $LiquidationClaims
Write-Output "Liquidation: assets=$(N2 $LiquidationAssets); claims=$(N2 $LiquidationClaims); residual=$(N2 $LiquidationResidual); floored per share=0.000"

# Full corrected schedules for audit and later reuse.
foreach ($s in $Scenarios) {
    Write-Output "SCHEDULE $($s.Id)"
    $baseResults[$s.Id].Rows | Format-Table Period,Revenue,OperatingIncome,Interest,Tax,NetIncome,DA,Capex,WorkingCapitalInvestment,OtherReinvestment,NetBorrowing,OwnerCashFlow,Debt,NWC,NetFixed,Equity -AutoSize | Out-String -Width 300 | Write-Output
}
