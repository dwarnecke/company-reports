# Costco model-stage valuation.
# Units: USD millions except per-share values and explicit percentages.
# Valuation date: 2026-11-26. Forecast periods end each November 26, 2027-2036.
# All arithmetic is [decimal]. Discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------- Valuation and audited baseline inputs ----------
[decimal]$treasury10Year = 0.0485
[decimal]$equityRiskPremium = 0.0441
[decimal]$discountRate = $treasury10Year + $equityRiskPremium
[decimal]$shares = 443.603349
[decimal]$taxRate = 0.25
[decimal]$cashYield = 0.0400
[decimal]$minimumOperatingCash = 8000
[decimal]$cashAndShortTermInvestments = 21301
[decimal]$specialDividend = 13300
[decimal]$excessAssetsAtValuation = $cashAndShortTermInvestments - $specialDividend - $minimumOperatingCash

[decimal]$notesDebt2026 = 6162
[decimal]$financeLeaseDebt2026 = 1413
[decimal]$openingDebt = $notesDebt2026 + $financeLeaseDebt2026
[decimal]$equity2026 = 35803
[decimal]$excessCashAt2026BalanceSheet = $cashAndShortTermInvestments - $minimumOperatingCash
[decimal]$investedCapital2026 = $openingDebt + $equity2026 - $excessCashAt2026BalanceSheet
[decimal]$debtShare = $openingDebt / $investedCapital2026

[decimal]$notesDebt2025 = 5788
[decimal]$financeLeaseDebt2025 = 1479
[decimal]$cashAndShortTermInvestments2025 = 15284
[decimal]$equity2025 = 29164
[decimal]$investedCapital2025 = ($notesDebt2025 + $financeLeaseDebt2025) + $equity2025 - ($cashAndShortTermInvestments2025 - $minimumOperatingCash)
[decimal]$reportedOperatingIncome2026 = 11685
[decimal]$tariffRefundOperatingBenefit = 89.1741
[decimal]$normalizedOperatingIncome2026 = $reportedOperatingIncome2026 - $tariffRefundOperatingBenefit
[decimal]$effectiveTaxRate2026 = [decimal]3025 / [decimal]12251
[decimal]$historicalROIC = ($normalizedOperatingIncome2026 * ([decimal]1 - $effectiveTaxRate2026)) / (($investedCapital2025 + $investedCapital2026) / [decimal]2)

[decimal]$baseRevenue = 303154
[decimal]$baseUSRevenue = 219823
[decimal]$baseCanadaRevenue = 40561
[decimal]$baseInternationalRevenue = 42770
[decimal]$basePPE = 35633
[decimal]$baseNWC = [decimal](3959 + 19324 + 1998 - 22591 - 5641 - 3037 - 3006 - 7143)

# Operating balance-sheet ratios. Finance-lease liabilities are in debt; operating leases are operating.
[decimal]$receivablesRatio = [decimal]3959 / $baseRevenue
[decimal]$otherCurrentAssetsRatio = [decimal]1998 / $baseRevenue
[decimal]$salaryRatio = [decimal]5641 / $baseRevenue
[decimal]$rewardsRatio = [decimal]3037 / $baseRevenue
[decimal]$deferredFeesRatio = [decimal]3006 / $baseRevenue
[decimal]$otherCurrentOperatingLiabilityRatio = [decimal]7143 / $baseRevenue
[decimal]$operatingLeaseAssetRatio = [decimal]2697 / $baseRevenue
[decimal]$operatingLeaseLiabilityRatio = [decimal]2606 / $baseRevenue
[decimal]$otherLongTermAssetRatio = [decimal]4133 / $baseRevenue
[decimal]$otherLongTermOperatingLiabilityRatio = [decimal]1643 / $baseRevenue

# ---------- Scenario inputs ----------
# P1 is explicitly bridged: 75% of FY2027 plus 25% of FY2028, so
# P1 revenue = FY2026 revenue * (1 + FY2027 growth) * (1 + 0.25 * FY2028 growth).
function Get-BridgeGrowth([decimal]$FY2027Growth, [decimal]$FY2028Growth) {
    return (([decimal]1 + $FY2027Growth) * ([decimal]1 + ([decimal]0.25 * $FY2028Growth))) - [decimal]1
}

$scenarios = @(
    [pscustomobject]@{
        Id = 'O1'; Name = 'Flywheel Extension'; Probability = [decimal]0.30
        USFY27 = [decimal]0.085; USFY28 = [decimal]0.080
        CanadaFY27 = [decimal]0.085; CanadaFY28 = [decimal]0.080
        IntlFY27 = [decimal]0.100; IntlFY28 = [decimal]0.095
        USGrowth = [decimal[]]@((Get-BridgeGrowth 0.085 0.080),0.080,0.075,0.070,0.065,0.060,0.055,0.050,0.045,0.040)
        CanadaGrowth = [decimal[]]@((Get-BridgeGrowth 0.085 0.080),0.085,0.080,0.075,0.070,0.065,0.060,0.055,0.050,0.0425)
        IntlGrowth = [decimal[]]@((Get-BridgeGrowth 0.100 0.095),0.100,0.095,0.090,0.085,0.075,0.065,0.060,0.0525,0.045)
        FootprintGrowth = [decimal[]]@(0.0350,0.0350,0.0325,0.0300,0.0275,0.0250,0.0225,0.0200,0.0175,0.0150)
        OpMargin = [decimal[]]@(0.0386,0.0390,0.0394,0.0398,0.0402,0.0405,0.0408,0.0410,0.0410,0.0410)
        MerchGrossProfitRatio = [decimal[]]@(0.1088,0.1089,0.1090,0.1091,0.1092,0.1093,0.1094,0.1095,0.1095,0.1095)
        FeeRatio = [decimal[]]@(0.0196,0.0197,0.0198,0.0199,0.0200,0.0201,0.0202,0.0203,0.0203,0.0203)
        SBCRatio = [decimal[]]@(0.00305,0.00305,0.00305,0.00305,0.00305,0.00305,0.00305,0.00305,0.00305,0.00305)
        CapexRatio = [decimal[]]@(0.0228,0.0230,0.0228,0.0225,0.0220,0.0212,0.0203,0.0194,0.0185,0.0178)
        DARatio = [decimal[]]@(0.0090,0.0093,0.0096,0.0099,0.0102,0.0105,0.0108,0.0110,0.0112,0.0114)
        InventoryRatio = [decimal[]]@(0.0635,0.0630,0.0625,0.0620,0.0615,0.0610,0.0605,0.0600,0.0595,0.0590)
        AccountsPayableRatio = [decimal[]]@(0.0750,0.0752,0.0754,0.0756,0.0758,0.0760,0.0762,0.0764,0.0766,0.0770)
        DebtRate = [decimal[]]@(0.0350,0.0475,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525)
        TerminalGrowth = [decimal]0.0350; TerminalReturn = [decimal]0.1800; HasTerminalMoat = $true
    },
    [pscustomobject]@{
        Id = 'O2'; Name = 'Durable Maturity'; Probability = [decimal]0.50
        USFY27 = [decimal]0.075; USFY28 = [decimal]0.062
        CanadaFY27 = [decimal]0.075; CanadaFY28 = [decimal]0.065
        IntlFY27 = [decimal]0.085; IntlFY28 = [decimal]0.075
        USGrowth = [decimal[]]@((Get-BridgeGrowth 0.075 0.062),0.062,0.058,0.054,0.050,0.047,0.044,0.041,0.038,0.035)
        CanadaGrowth = [decimal[]]@((Get-BridgeGrowth 0.075 0.065),0.065,0.061,0.057,0.053,0.050,0.047,0.044,0.040,0.035)
        IntlGrowth = [decimal[]]@((Get-BridgeGrowth 0.085 0.075),0.075,0.071,0.067,0.063,0.059,0.055,0.050,0.044,0.037)
        FootprintGrowth = [decimal[]]@(0.0325,0.0300,0.0275,0.0250,0.0225,0.0200,0.0180,0.0160,0.0150,0.0150)
        OpMargin = [decimal[]]@(0.0383,0.0384,0.0384,0.0383,0.0382,0.0381,0.0380,0.0379,0.0378,0.0378)
        MerchGrossProfitRatio = [decimal[]]@(0.1087,0.1087,0.1087,0.1087,0.1087,0.1087,0.1087,0.1087,0.1087,0.1087)
        FeeRatio = [decimal[]]@(0.0195,0.0195,0.0195,0.0195,0.0195,0.0194,0.0194,0.0194,0.0193,0.0193)
        SBCRatio = [decimal[]]@(0.00305,0.00305,0.00305,0.00305,0.00305,0.00305,0.00305,0.00305,0.00305,0.00305)
        CapexRatio = [decimal[]]@(0.0228,0.0225,0.0218,0.0210,0.0202,0.0194,0.0186,0.0178,0.0170,0.0164)
        DARatio = [decimal[]]@(0.0090,0.0093,0.0096,0.0099,0.0102,0.0104,0.0106,0.0108,0.0110,0.0111)
        InventoryRatio = [decimal[]]@(0.0637,0.0635,0.0633,0.0631,0.0629,0.0627,0.0625,0.0623,0.0621,0.0620)
        AccountsPayableRatio = [decimal[]]@(0.0745,0.0746,0.0747,0.0748,0.0749,0.0750,0.0751,0.0752,0.0753,0.0755)
        DebtRate = [decimal[]]@(0.0350,0.0475,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525)
        TerminalGrowth = [decimal]0.0325; TerminalReturn = [decimal]0.1400; HasTerminalMoat = $true
    },
    [pscustomobject]@{
        Id = 'O3'; Name = 'Moat Erosion'; Probability = [decimal]0.15
        USFY27 = [decimal]0.055; USFY28 = [decimal]0.030
        CanadaFY27 = [decimal]0.055; CanadaFY28 = [decimal]0.035
        IntlFY27 = [decimal]0.060; IntlFY28 = [decimal]0.040
        USGrowth = [decimal[]]@((Get-BridgeGrowth 0.055 0.030),0.030,0.010,-0.010,-0.020,-0.010,0.000,0.010,0.015,0.020)
        CanadaGrowth = [decimal[]]@((Get-BridgeGrowth 0.055 0.035),0.035,0.015,-0.005,-0.015,-0.005,0.005,0.012,0.018,0.022)
        IntlGrowth = [decimal[]]@((Get-BridgeGrowth 0.060 0.040),0.040,0.020,0.000,-0.010,-0.005,0.005,0.015,0.020,0.025)
        FootprintGrowth = [decimal[]]@(0.0300,0.0200,0.0100,0.0000,-0.0050,-0.0050,0.0000,0.0050,0.0075,0.0100)
        OpMargin = [decimal[]]@(0.0370,0.0350,0.0310,0.0270,0.0250,0.0245,0.0245,0.0250,0.0255,0.0260)
        MerchGrossProfitRatio = [decimal[]]@(0.1080,0.1070,0.1055,0.1035,0.1020,0.1015,0.1015,0.1020,0.1025,0.1030)
        FeeRatio = [decimal[]]@(0.0194,0.0190,0.0185,0.0180,0.0175,0.0170,0.0167,0.0166,0.0165,0.0165)
        SBCRatio = [decimal[]]@(0.00305,0.00305,0.00305,0.00305,0.00305,0.00305,0.00305,0.00305,0.00305,0.00305)
        CapexRatio = [decimal[]]@(0.02325,0.0225,0.0215,0.0210,0.0205,0.0195,0.0185,0.0170,0.0155,0.0145)
        DARatio = [decimal[]]@(0.0090,0.0093,0.0097,0.0102,0.0107,0.0111,0.0114,0.0116,0.0117,0.0118)
        InventoryRatio = [decimal[]]@(0.0650,0.0670,0.0690,0.0710,0.0720,0.0725,0.0725,0.0720,0.0710,0.0700)
        AccountsPayableRatio = [decimal[]]@(0.0735,0.0725,0.0715,0.0695,0.0680,0.0675,0.0675,0.0678,0.0682,0.0685)
        DebtRate = [decimal[]]@(0.0400,0.0550,0.0625,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675)
        TerminalGrowth = [decimal]0.0250; TerminalReturn = $discountRate; HasTerminalMoat = $false
    }
)

function Invoke-CostcoModel {
    param(
        [Parameter(Mandatory)]$Scenario,
        [decimal]$Rate = $discountRate,
        [decimal]$ReturnOnNewCapital = [decimal]0,
        [decimal]$BorrowShare = $debtShare,
        [bool]$HoldPreFadeRatios = $false
    )
    if ($ReturnOnNewCapital -eq [decimal]0) { $ReturnOnNewCapital = [decimal]$Scenario.TerminalReturn }
    if ($Rate -le [decimal]$Scenario.TerminalGrowth) { throw 'Discount rate must exceed terminal growth.' }

        [decimal]$usRevenue = $baseUSRevenue
    [decimal]$canadaRevenue = $baseCanadaRevenue
    [decimal]$intlRevenue = $baseInternationalRevenue
    [decimal]$openingNWC = $baseNWC
    [decimal]$ppe = $basePPE
    [decimal]$debt = $openingDebt
    [decimal]$discountFactor = [decimal]1
    [decimal]$onePeriodFactor = [decimal]1 / ([decimal]1 + $Rate)
    [decimal]$pvForecast = [decimal]0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $ratioIndex = if ($HoldPreFadeRatios -and $i -ge 5) { 4 } else { $i }
        [decimal]$footprintGrowth = [decimal]$Scenario.FootprintGrowth[$i]
        [decimal]$usExistingUnitGrowth = (([decimal]1 + [decimal]$Scenario.USGrowth[$i]) / ([decimal]1 + $footprintGrowth)) - [decimal]1
        [decimal]$canadaExistingUnitGrowth = (([decimal]1 + [decimal]$Scenario.CanadaGrowth[$i]) / ([decimal]1 + $footprintGrowth)) - [decimal]1
        [decimal]$intlExistingUnitGrowth = (([decimal]1 + [decimal]$Scenario.IntlGrowth[$i]) / ([decimal]1 + $footprintGrowth)) - [decimal]1
        $usRevenue *= ([decimal]1 + [decimal]$Scenario.USGrowth[$i])
        $canadaRevenue *= ([decimal]1 + [decimal]$Scenario.CanadaGrowth[$i])
        $intlRevenue *= ([decimal]1 + [decimal]$Scenario.IntlGrowth[$i])
        [decimal]$revenue = $usRevenue + $canadaRevenue + $intlRevenue

        [decimal]$opMargin = [decimal]$Scenario.OpMargin[$ratioIndex]
        [decimal]$merchGPRatio = [decimal]$Scenario.MerchGrossProfitRatio[$ratioIndex]
        [decimal]$feeRatio = [decimal]$Scenario.FeeRatio[$ratioIndex]
        [decimal]$sgaRatio = $merchGPRatio + $feeRatio - $opMargin
        [decimal]$operatingIncome = $revenue * $opMargin
        [decimal]$sbc = $revenue * [decimal]$Scenario.SBCRatio[$ratioIndex]
        [decimal]$interestExpense = $debt * [decimal]$Scenario.DebtRate[$i]
        [decimal]$operatingCashIncome = $minimumOperatingCash * $cashYield
        [decimal]$preTaxIncome = $operatingIncome + $operatingCashIncome - $interestExpense
        [decimal]$tax = if ($preTaxIncome -gt [decimal]0) { $preTaxIncome * $taxRate } else { [decimal]0 }
        [decimal]$netIncome = $preTaxIncome - $tax

        [decimal]$capex = $revenue * [decimal]$Scenario.CapexRatio[$ratioIndex]
        [decimal]$da = $revenue * [decimal]$Scenario.DARatio[$ratioIndex]
        [decimal]$receivables = $revenue * $receivablesRatio
        [decimal]$inventory = $revenue * [decimal]$Scenario.InventoryRatio[$ratioIndex]
        [decimal]$otherCurrentAssets = $revenue * $otherCurrentAssetsRatio
        [decimal]$accountsPayable = $revenue * [decimal]$Scenario.AccountsPayableRatio[$ratioIndex]
        [decimal]$salaries = $revenue * $salaryRatio
        [decimal]$rewards = $revenue * $rewardsRatio
        [decimal]$deferredFees = $revenue * $deferredFeesRatio
        [decimal]$otherCurrentOperatingLiabilities = $revenue * $otherCurrentOperatingLiabilityRatio
        [decimal]$nwc = $receivables + $inventory + $otherCurrentAssets - $accountsPayable - $salaries - $rewards - $deferredFees - $otherCurrentOperatingLiabilities
        [decimal]$workingCapitalInvestment = $nwc - $openingNWC
        [decimal]$otherReinvestment = [decimal]0
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = $BorrowShare * $netInvestment
        [decimal]$endingDebt = $debt + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $ppe += ($capex - $da)
        [decimal]$operatingLeaseAsset = $revenue * $operatingLeaseAssetRatio
        [decimal]$otherLongTermAssets = $revenue * $otherLongTermAssetRatio
        [decimal]$operatingAssets = $minimumOperatingCash + $receivables + $inventory + $otherCurrentAssets + $ppe + $operatingLeaseAsset + $otherLongTermAssets
        [decimal]$operatingLeaseLiability = $revenue * $operatingLeaseLiabilityRatio
        [decimal]$otherLongTermOperatingLiabilities = $revenue * $otherLongTermOperatingLiabilityRatio
        [decimal]$operatingLiabilities = $accountsPayable + $salaries + $rewards + $deferredFees + $otherCurrentOperatingLiabilities + $operatingLeaseLiability + $otherLongTermOperatingLiabilities
        [decimal]$equity = $operatingAssets - $operatingLiabilities - $endingDebt
        [decimal]$balanceCheck = $operatingAssets - $operatingLiabilities - $endingDebt - $equity

        $discountFactor *= $onePeriodFactor
        [decimal]$pvOwnerCashFlow = $ownerCashFlow * $discountFactor
        $pvForecast += $pvOwnerCashFlow

        $rows += [pscustomobject]@{
            Period = $i + 1; USRevenue = $usRevenue; CanadaRevenue = $canadaRevenue; InternationalRevenue = $intlRevenue; Revenue = $revenue
            FootprintGrowth = $footprintGrowth; USExistingUnitGrowth = $usExistingUnitGrowth; CanadaExistingUnitGrowth = $canadaExistingUnitGrowth; IntlExistingUnitGrowth = $intlExistingUnitGrowth
            MerchGPRatio = $merchGPRatio; FeeRatio = $feeRatio; SGARatio = $sgaRatio; OpMargin = $opMargin; OperatingIncome = $operatingIncome; SBC = $sbc
            InterestExpense = $interestExpense; OperatingCashIncome = $operatingCashIncome; Tax = $tax; NetIncome = $netIncome
            DA = $da; Capex = $capex; WorkingCapitalInvestment = $workingCapitalInvestment; OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment; NetBorrowing = $netBorrowing; OwnerCashFlow = $ownerCashFlow; DiscountFactor = $discountFactor; PVOwnerCashFlow = $pvOwnerCashFlow
            NWC = $nwc; PPE = $ppe; OperatingAssets = $operatingAssets; OperatingLiabilities = $operatingLiabilities; Debt = $endingDebt; Equity = $equity; BalanceCheck = $balanceCheck
        }
        $openingNWC = $nwc
        $debt = $endingDebt
    }

    $last = $rows[-1]
    [decimal]$revenue11 = [decimal]$last.Revenue * ([decimal]1 + [decimal]$Scenario.TerminalGrowth)
    [decimal]$operatingIncome11 = $revenue11 * [decimal]$last.OpMargin
    [decimal]$nopat11 = $operatingIncome11 * ([decimal]1 - $taxRate)
    [decimal]$interest11 = [decimal]$last.Debt * [decimal]$Scenario.DebtRate[9]
    [decimal]$netIncome11 = ($operatingIncome11 + ($minimumOperatingCash * $cashYield) - $interest11) * ([decimal]1 - $taxRate)
    [decimal]$netInvestment11 = ([decimal]$Scenario.TerminalGrowth / $ReturnOnNewCapital) * $nopat11
    [decimal]$netBorrowing11 = $BorrowShare * $netInvestment11
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($Rate - [decimal]$Scenario.TerminalGrowth)
    [decimal]$pvTerminalValue = $terminalValue * [decimal]$last.DiscountFactor
    [decimal]$unflooredEquityValue = $pvForecast + $pvTerminalValue + $excessAssetsAtValuation
    [decimal]$equityValue = if ($unflooredEquityValue -gt [decimal]0) { $unflooredEquityValue } else { [decimal]0 }
    [decimal]$perShare = $equityValue / $shares

    return [pscustomobject]@{
        Scenario = $Scenario; Rows = $rows; Rate = $Rate; ReturnOnNewCapital = $ReturnOnNewCapital; BorrowShare = $BorrowShare
        PVForecast = $pvForecast; Revenue11 = $revenue11; NOPAT11 = $nopat11; NetIncome11 = $netIncome11
        NetInvestment11 = $netInvestment11; NetBorrowing11 = $netBorrowing11; OwnerCashFlow11 = $ownerCashFlow11
        TerminalValue = $terminalValue; PVTerminalValue = $pvTerminalValue; UnflooredEquityValue = $unflooredEquityValue
        EquityValue = $equityValue; PerShare = $perShare; TerminalReinvestmentRate = ([decimal]$Scenario.TerminalGrowth / $ReturnOnNewCapital)
    }
}

# ---------- Small known check ----------
[decimal]$knownFactor = [decimal]1 / ([decimal]1 + [decimal]0.10)
[decimal]$knownTwoPeriodFactor = [decimal]1
$knownTwoPeriodFactor *= $knownFactor
$knownTwoPeriodFactor *= $knownFactor
[decimal]$knownExpected = [decimal]100 / [decimal]121
[decimal]$knownDifference = $knownTwoPeriodFactor - $knownExpected
if ($knownDifference -lt [decimal]0) { $knownDifference = -$knownDifference }
if ($knownDifference -gt [decimal]0.000000000000000000000000001) {
    throw "Repeated-multiplication check failed: $knownTwoPeriodFactor"
}
Write-Output ("Known decimal check: two-year factor at 10%={0:N12}; expected 100/121={1:N12}" -f $knownTwoPeriodFactor,$knownExpected)

$results = @{}
foreach ($scenario in $scenarios) {
    $base = Invoke-CostcoModel -Scenario $scenario
    $minusRate = $discountRate - [decimal]0.01
    $plusRate = $discountRate + [decimal]0.01
    # Rate sensitivity changes r only. A moated outcome keeps its independently benchmarked R;
    # the no-moat outcome must keep R equal to the sensitized r by construction.
    $minusR = if ($scenario.HasTerminalMoat) { [decimal]$scenario.TerminalReturn } else { $minusRate }
    $plusR = if ($scenario.HasTerminalMoat) { [decimal]$scenario.TerminalReturn } else { $plusRate }
    $results[$scenario.Id] = [pscustomobject]@{
        Base = $base
        Minus100bp = Invoke-CostcoModel -Scenario $scenario -Rate $minusRate -ReturnOnNewCapital $minusR
        Plus100bp = Invoke-CostcoModel -Scenario $scenario -Rate $plusRate -ReturnOnNewCapital $plusR
        NoBorrowing = Invoke-CostcoModel -Scenario $scenario -BorrowShare ([decimal]0)
        PreFadeRatios = Invoke-CostcoModel -Scenario $scenario -HoldPreFadeRatios $true
    }
}

# O4 recovery waterfall: pro-forma balance sheet after the declared dividend.
[decimal]$shockCashRecovery = ($cashAndShortTermInvestments - $specialDividend)
[decimal]$shockReceivablesRecovery = [decimal]3959 * [decimal]0.90
[decimal]$shockInventoryRecovery = [decimal]19324 * [decimal]0.65
[decimal]$shockOtherCurrentRecovery = [decimal]1998 * [decimal]0.25
[decimal]$shockPPERecovery = [decimal]35633 * [decimal]0.60
[decimal]$shockROURecovery = [decimal]2697 * [decimal]0.00
[decimal]$shockOtherLongTermRecovery = [decimal]4133 * [decimal]0.20
[decimal]$shockGrossRecovery = $shockCashRecovery + $shockReceivablesRecovery + $shockInventoryRecovery + $shockOtherCurrentRecovery + $shockPPERecovery + $shockROURecovery + $shockOtherLongTermRecovery
[decimal]$shockAdminCost = $shockGrossRecovery * [decimal]0.10
[decimal]$shockClaims = [decimal]53242
[decimal]$shockUnflooredEquity = $shockGrossRecovery - $shockAdminCost - $shockClaims
[decimal]$shockUnflooredPerShare = $shockUnflooredEquity / $shares
[decimal]$shockPerShare = if ($shockUnflooredPerShare -gt [decimal]0) { $shockUnflooredPerShare } else { [decimal]0 }

Write-Output ("Constants: r={0:P4}; L={1:P4}; shares={2:N6}m; excess assets={3:N1}m; historical ROIC={4:P2}" -f $discountRate,$debtShare,$shares,$excessAssetsAtValuation,$historicalROIC)
foreach ($scenario in $scenarios) {
    $bundle = $results[$scenario.Id]
    Write-Output ''
    Write-Output ("{0} {1}: base value/share={2:N2}; PV forecast={3:N1}m; PV terminal={4:N1}m; R={5:P2}; g={6:P2}; terminal reinvestment/NOPAT={7:P2}" -f $scenario.Id,$scenario.Name,$bundle.Base.PerShare,$bundle.Base.PVForecast,$bundle.Base.PVTerminalValue,$bundle.Base.ReturnOnNewCapital,$scenario.TerminalGrowth,$bundle.Base.TerminalReinvestmentRate)
    Write-Output ("Sensitivities: r-100bp={0:N2}; r+100bp={1:N2}; no borrowing={2:N2}; P5 ratios held={3:N2}" -f $bundle.Minus100bp.PerShare,$bundle.Plus100bp.PerShare,$bundle.NoBorrowing.PerShare,$bundle.PreFadeRatios.PerShare)
    $bundle.Base.Rows | ForEach-Object {
        Write-Output (("P{0}: footprint={1:P2}; existing-unit/member-price US={2:P2}; CA={3:P2}; Intl={4:P2}; US={5:N1}; CA={6:N1}; Intl={7:N1}; Rev={8:N1}; merchGP={9:P2}; fees={10:P2}; SG&A={11:P2}; opm={12:P2}; EBIT={13:N1}; SBC={14:N1}; interest={15:N1}; tax={16:N1}; NI={17:N1}; D&A={18:N1}; capex={19:N1}; WCI={20:N1}; borrow={21:N1}; OCF={22:N1}; PV={23:N1}; assets={24:N1}; opLiab={25:N1}; debt={26:N1}; equity={27:N1}; check={28:N1}") -f $_.Period,$_.FootprintGrowth,$_.USExistingUnitGrowth,$_.CanadaExistingUnitGrowth,$_.IntlExistingUnitGrowth,$_.USRevenue,$_.CanadaRevenue,$_.InternationalRevenue,$_.Revenue,$_.MerchGPRatio,$_.FeeRatio,$_.SGARatio,$_.OpMargin,$_.OperatingIncome,$_.SBC,$_.InterestExpense,$_.Tax,$_.NetIncome,$_.DA,$_.Capex,$_.WorkingCapitalInvestment,$_.NetBorrowing,$_.OwnerCashFlow,$_.PVOwnerCashFlow,$_.OperatingAssets,$_.OperatingLiabilities,$_.Debt,$_.Equity,$_.BalanceCheck)
    }
    Write-Output (("P11: revenue={0:N1}; NOPAT={1:N1}; NI={2:N1}; net investment={3:N1}; borrowing={4:N1}; OCF={5:N1}; TV={6:N1}") -f $bundle.Base.Revenue11,$bundle.Base.NOPAT11,$bundle.Base.NetIncome11,$bundle.Base.NetInvestment11,$bundle.Base.NetBorrowing11,$bundle.Base.OwnerCashFlow11,$bundle.Base.TerminalValue)
}

Write-Output ''
Write-Output ("O4 Franchise Shock: gross recovery={0:N1}; administration={1:N1}; claims={2:N1}; unfloored equity={3:N1}; unfloored/share={4:N2}; floored/share={5:N2}" -f $shockGrossRecovery,$shockAdminCost,$shockClaims,$shockUnflooredEquity,$shockUnflooredPerShare,$shockPerShare)

[decimal]$probabilityWeightedValue = ([decimal]$results['O1'].Base.PerShare * [decimal]0.30) + ([decimal]$results['O2'].Base.PerShare * [decimal]0.50) + ([decimal]$results['O3'].Base.PerShare * [decimal]0.15) + ($shockPerShare * [decimal]0.05)
Write-Output ("Probability-weighted value/share={0:N2}" -f $probabilityWeightedValue)
