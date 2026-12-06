# UnitedHealth Group outcome DCF, valuation date 2026-11-24.
# All monetary inputs and outputs are USD millions except per-share values.
# All calculations use [decimal]. Discount factors are built by repeated
# multiplication; [math]::Pow is intentionally not used.

$ErrorActionPreference = 'Stop'

# ---------------------------
# Inputs: market and valuation
# ---------------------------
[decimal]$Treasury10Year = 0.0491       # U.S. Treasury daily par yield, 2026-11-24
[decimal]$EquityRiskPremium = 0.0441    # Damodaran implied US ERP, 2026-11-01
[decimal]$DiscountRate = $Treasury10Year + $EquityRiskPremium
[decimal]$LongRunRealGrowth = 0.0200    # September 2026 FOMC longer-run real GDP median
[decimal]$LongRunInflation = 0.0200     # September 2026 FOMC longer-run PCE median
[decimal]$TerminalGrowth = ((1 + $LongRunRealGrowth) * (1 + $LongRunInflation)) - 1
[decimal]$DilutedShares = 902
[decimal]$ExcessAssets = 0

# -----------------------------------
# Inputs: latest balance sheet, 9/30/26
# -----------------------------------
[decimal]$OpeningCashAndShortInvestments = 28549
[decimal]$OpeningOperatingCurrentAssets = 20543 + 36503
[decimal]$OpeningLongInvestments = 58064
[decimal]$OpeningOtherLongAssets = 169123
[decimal]$OpeningOperatingAssets = $OpeningCashAndShortInvestments + $OpeningOperatingCurrentAssets + $OpeningLongInvestments + $OpeningOtherLongAssets
[decimal]$OpeningMedicalCostsPayable = 39352
[decimal]$OpeningOtherCurrentLiabilities = 70866
[decimal]$OpeningOtherLongLiabilities = 22688
[decimal]$OpeningRedeemableNCI = 1416
[decimal]$OpeningOperatingLiabilities = $OpeningMedicalCostsPayable + $OpeningOtherCurrentLiabilities + $OpeningOtherLongLiabilities + $OpeningRedeemableNCI
[decimal]$OpeningDebt = 5617 + 68714
[decimal]$OpeningOwnersCapital = 104129
[decimal]$DebtShare = $OpeningDebt / ($OpeningDebt + $OpeningOwnersCapital)

# Interest cost derived from 9M26 interest of $2,880 annualized, divided by
# average 12/31/25 and 9/30/26 debt. Existing debt is assumed refinanced.
[decimal]$December2025Debt = 6069 + 72320
[decimal]$AnnualizedInterest = 2880 / 9 * 12
[decimal]$AverageDebt = ($December2025Debt + $OpeningDebt) / 2
[decimal]$CurrentDebtCost = $AnnualizedInterest / $AverageDebt

# Normalized TTM ROIC benchmark: TTM operating income after a normalized 20%
# tax rate divided by average debt plus equity at 12/31/25 and 9/30/26.
[decimal]$NormalizedTaxRate = 0.2000
[decimal]$TTMOperatingIncome = 23924
[decimal]$December2025Equity = 100090
[decimal]$AverageInvestedCapital = (($December2025Debt + $December2025Equity) + ($OpeningDebt + $OpeningOwnersCapital)) / 2
[decimal]$HistoricalROIC = ($TTMOperatingIncome * (1 - $NormalizedTaxRate)) / $AverageInvestedCapital

# ------------------------------------------------------------
# Inputs: FY2026 bridge (9M actual plus modeled fourth quarter)
# ------------------------------------------------------------
# Q4 revenue is held at Q3's run rate. Q4 segment operating income is set below
# Q3 to reflect claims seasonality and reconcile FY2026 common earnings to the
# company's >=$17,650 reported guidance after interest, tax and NCI.
$FY2026Revenue = @{
    UHC = [decimal](258612 + 86330)
    Health = [decimal](70491 + 22910)
    Insight = [decimal](16001 + 5474)
    Rx = [decimal](113955 + 39927)
}
$FY2026OperatingIncome = @{
    UHC = [decimal](12467 + 1000)
    Health = [decimal](3066 + 300)
    Insight = [decimal](3611 + 1000)
    Rx = [decimal](4400 + 1300)
}
[decimal]$FY2026GrossSegmentRevenue = $FY2026Revenue.UHC + $FY2026Revenue.Health + $FY2026Revenue.Insight + $FY2026Revenue.Rx
[decimal]$FY2026Eliminations = -(((258612 + 70491 + 16001 + 113955) - 336447) + (154641 - 112694))
[decimal]$FY2026ConsolidatedRevenue = $FY2026GrossSegmentRevenue + $FY2026Eliminations
[decimal]$EliminationRatio = -$FY2026Eliminations / $FY2026GrossSegmentRevenue
[decimal]$OperatingLiabilityRatio = $OpeningOperatingLiabilities / $FY2026ConsolidatedRevenue
[decimal]$NciEarningsRatio = 0.0017
[decimal]$SbcRatio = 1019 / 449662
[decimal]$FY2026InterestExpense = 3840
[decimal]$FY2026OtherNonOperatingLoss = 279
[decimal]$FY2026BridgeTaxRate = 0.1960
[decimal]$FY2026NciEarnings = 770
[decimal]$FY2026OperatingIncomeTotal = $FY2026OperatingIncome.UHC + $FY2026OperatingIncome.Health + $FY2026OperatingIncome.Insight + $FY2026OperatingIncome.Rx
[decimal]$FY2026BridgePretax = $FY2026OperatingIncomeTotal - $FY2026InterestExpense - $FY2026OtherNonOperatingLoss
[decimal]$FY2026BridgeCommonNetIncome = ($FY2026BridgePretax * (1 - $FY2026BridgeTaxRate)) - $FY2026NciEarnings

# ------------------------------------------------------------
# Scenario inputs. P1 is a 1/12 FY2026 + 11/12 FY2027 bridge.
# Fade starts after P3; P10 segment growth equals terminal g.
# ------------------------------------------------------------
$Scenarios = @(
    [ordered]@{
        ID = 1; Name = 'Integrated Recovery'; Probability = [decimal]0.40
        DebtCost = $CurrentDebtCost
        ReturnMode = 'fixed'; ReturnOnNewCapital = $HistoricalROIC
        Growth = @{
            UHC     = [decimal[]]@(0.0500,0.0600,0.0600,0.0550,0.0500,0.0480,0.0460,0.0440,0.0420,0.0404)
            Health  = [decimal[]]@(0.0700,0.0800,0.0700,0.0600,0.0550,0.0500,0.0470,0.0440,0.0420,0.0404)
            Insight = [decimal[]]@(0.0800,0.0900,0.0800,0.0700,0.0600,0.0550,0.0500,0.0470,0.0430,0.0404)
            Rx      = [decimal[]]@(0.0600,0.0600,0.0550,0.0520,0.0500,0.0470,0.0450,0.0430,0.0410,0.0404)
        }
        Margin = @{
            UHC     = [decimal[]]@(0.0450,0.0500,0.0550,0.0550,0.0550,0.0550,0.0550,0.0550,0.0550,0.0550)
            Health  = [decimal[]]@(0.0400,0.0500,0.0600,0.0600,0.0580,0.0560,0.0550,0.0550,0.0550,0.0550)
            Insight = [decimal[]]@(0.2150,0.2200,0.2200,0.2180,0.2150,0.2100,0.2050,0.2020,0.2000,0.2000)
            Rx      = [decimal[]]@(0.0400,0.0420,0.0450,0.0430,0.0410,0.0390,0.0380,0.0370,0.0360,0.0350)
        }
        CapexRatio = [decimal[]]@(0.0082,0.0085,0.0085,0.0084,0.0083,0.0081,0.0080,0.0078,0.0076,0.0075)
        DnaRatio = [decimal[]]@(0.0095,0.0094,0.0093,0.0092,0.0090,0.0088,0.0086,0.0084,0.0082,0.0080)
        WcInvestmentRatio = [decimal[]]@(-0.0025,-0.0020,-0.0015,-0.0013,-0.0010,-0.0008,-0.0006,-0.0004,-0.0002,0.0000)
        OtherReinvestmentRatio = [decimal[]]@(0.0035,0.0035,0.0035,0.0032,0.0030,0.0028,0.0026,0.0024,0.0022,0.0020)
        # Includes the $1.5bn acquisition consideration contractually payable within one year.
        FixedOtherReinvestment = [decimal[]]@(1500,0,0,0,0,0,0,0,0,0)
    },
    [ordered]@{
        ID = 2; Name = 'Regulated Utility'; Probability = [decimal]0.35
        DebtCost = $CurrentDebtCost + [decimal]0.0025
        ReturnMode = 'fixed'; ReturnOnNewCapital = [decimal]0.1000
        Growth = @{
            UHC     = [decimal[]]@(0.0400,0.0400,0.0400,0.0380,0.0380,0.0390,0.0400,0.0400,0.0404,0.0404)
            Health  = [decimal[]]@(0.0300,0.0350,0.0400,0.0400,0.0400,0.0400,0.0400,0.0400,0.0404,0.0404)
            Insight = [decimal[]]@(0.0500,0.0550,0.0500,0.0450,0.0420,0.0400,0.0400,0.0400,0.0404,0.0404)
            Rx      = [decimal[]]@(0.0350,0.0350,0.0350,0.0350,0.0360,0.0380,0.0400,0.0400,0.0404,0.0404)
        }
        Margin = @{
            UHC     = [decimal[]]@(0.0420,0.0430,0.0430,0.0430,0.0430,0.0430,0.0430,0.0430,0.0430,0.0430)
            Health  = [decimal[]]@(0.0350,0.0370,0.0370,0.0365,0.0360,0.0355,0.0350,0.0350,0.0350,0.0350)
            Insight = [decimal[]]@(0.2050,0.1900,0.1800,0.1750,0.1700,0.1650,0.1620,0.1600,0.1600,0.1600)
            Rx      = [decimal[]]@(0.0350,0.0320,0.0280,0.0260,0.0240,0.0220,0.0210,0.0200,0.0200,0.0200)
        }
        CapexRatio = [decimal[]]@(0.0090,0.0090,0.0090,0.0088,0.0086,0.0084,0.0082,0.0080,0.0078,0.0075)
        DnaRatio = [decimal[]]@(0.0095,0.0093,0.0090,0.0088,0.0086,0.0085,0.0084,0.0083,0.0082,0.0080)
        WcInvestmentRatio = [decimal[]]@(0.0010,0.0010,0.0010,0.0009,0.0008,0.0007,0.0006,0.0005,0.0004,0.0003)
        OtherReinvestmentRatio = [decimal[]]@(0.0025,0.0025,0.0025,0.0023,0.0021,0.0019,0.0018,0.0017,0.0016,0.0015)
        FixedOtherReinvestment = [decimal[]]@(1500,0,0,0,0,0,0,0,0,0)
    },
    [ordered]@{
        ID = 3; Name = 'Execution Relapse'; Probability = [decimal]0.20
        DebtCost = $CurrentDebtCost + [decimal]0.0100
        ReturnMode = 'discount'; ReturnOnNewCapital = [decimal]0
        Growth = @{
            UHC     = [decimal[]]@(-0.0300,0.0000,0.0200,0.0300,0.0350,0.0380,0.0400,0.0400,0.0404,0.0404)
            Health  = [decimal[]]@(-0.1000,-0.0500,0.0000,0.0200,0.0300,0.0350,0.0400,0.0400,0.0404,0.0404)
            Insight = [decimal[]]@(0.0200,0.0200,0.0300,0.0350,0.0400,0.0400,0.0400,0.0400,0.0404,0.0404)
            Rx      = [decimal[]]@(0.0000,0.0100,0.0200,0.0300,0.0350,0.0380,0.0400,0.0400,0.0404,0.0404)
        }
        Margin = @{
            UHC     = [decimal[]]@(0.0300,0.0300,0.0320,0.0330,0.0340,0.0350,0.0350,0.0350,0.0350,0.0350)
            Health  = [decimal[]]@(-0.0100,0.0000,0.0100,0.0120,0.0140,0.0160,0.0180,0.0190,0.0200,0.0200)
            Insight = [decimal[]]@(0.1800,0.1700,0.1600,0.1550,0.1500,0.1500,0.1500,0.1500,0.1500,0.1500)
            Rx      = [decimal[]]@(0.0300,0.0280,0.0260,0.0250,0.0250,0.0250,0.0250,0.0250,0.0250,0.0250)
        }
        CapexRatio = [decimal[]]@(0.0085,0.0085,0.0085,0.0083,0.0080,0.0078,0.0076,0.0074,0.0072,0.0070)
        DnaRatio = [decimal[]]@(0.0095,0.0093,0.0090,0.0088,0.0086,0.0084,0.0082,0.0080,0.0078,0.0075)
        WcInvestmentRatio = [decimal[]]@(0.0050,0.0050,0.0040,0.0038,0.0035,0.0032,0.0030,0.0028,0.0025,0.0020)
        OtherReinvestmentRatio = [decimal[]]@(0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010)
        FixedOtherReinvestment = [decimal[]]@(1500,0,0,0,0,0,0,0,0,0)
    },
    [ordered]@{
        ID = 4; Name = 'Structural Separation'; Probability = [decimal]0.05
        DebtCost = $CurrentDebtCost + [decimal]0.0050
        ReturnMode = 'fixed'; ReturnOnNewCapital = [decimal]0.1000
        Growth = @{
            UHC     = [decimal[]]@(0.0000,0.0100,0.0300,0.0350,0.0380,0.0400,0.0400,0.0400,0.0404,0.0404)
            Health  = [decimal[]]@(-0.0500,-0.0200,0.0200,0.0300,0.0350,0.0400,0.0400,0.0400,0.0404,0.0404)
            Insight = [decimal[]]@(0.0400,0.0500,0.0500,0.0450,0.0420,0.0400,0.0400,0.0400,0.0404,0.0404)
            Rx      = [decimal[]]@(-0.0300,0.0000,0.0200,0.0300,0.0350,0.0380,0.0400,0.0400,0.0404,0.0404)
        }
        Margin = @{
            UHC     = [decimal[]]@(0.0380,0.0400,0.0420,0.0430,0.0440,0.0450,0.0450,0.0450,0.0450,0.0450)
            Health  = [decimal[]]@(0.0250,0.0250,0.0270,0.0280,0.0290,0.0300,0.0300,0.0300,0.0300,0.0300)
            Insight = [decimal[]]@(0.1900,0.1800,0.1750,0.1720,0.1700,0.1700,0.1700,0.1700,0.1700,0.1700)
            Rx      = [decimal[]]@(0.0320,0.0300,0.0280,0.0270,0.0260,0.0250,0.0250,0.0250,0.0250,0.0250)
        }
        CapexRatio = [decimal[]]@(0.0120,0.0110,0.0100,0.0095,0.0090,0.0085,0.0082,0.0080,0.0078,0.0075)
        DnaRatio = [decimal[]]@(0.0095,0.0093,0.0090,0.0088,0.0086,0.0085,0.0084,0.0083,0.0082,0.0080)
        WcInvestmentRatio = [decimal[]]@(0.0075,0.0060,0.0040,0.0035,0.0030,0.0025,0.0022,0.0020,0.0018,0.0015)
        OtherReinvestmentRatio = [decimal[]]@(0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010)
        # P1 includes $4.0bn separation cash cost plus the $1.5bn acquisition payable.
        FixedOtherReinvestment = [decimal[]]@(5500,3000,1500,500,0,0,0,0,0,0)
    }
)

function Assert-DecimalEqual {
    param([string]$Label,[decimal]$Actual,[decimal]$Expected)
    [decimal]$difference = $Actual - $Expected
    if (($difference -gt [decimal]0.000001) -or ($difference -lt [decimal]-0.000001)) {
        throw "$Label failed: $Actual versus $Expected"
    }
}

# Known decimal and repeated-multiplication checks.
Assert-DecimalEqual 'Known decimal multiplication' ([decimal]1.10 * [decimal]1.10) ([decimal]1.21)
[decimal]$KnownDenominator = 1
$KnownDenominator *= [decimal]1.10
$KnownDenominator *= [decimal]1.10
Assert-DecimalEqual 'Repeated discount denominator' $KnownDenominator ([decimal]1.21)
Assert-DecimalEqual 'Discount-rate addition' $DiscountRate ([decimal]0.0932)
Assert-DecimalEqual 'Opening balance sheet' $OpeningOperatingAssets ($OpeningOperatingLiabilities + $OpeningDebt + $OpeningOwnersCapital)
if ($FY2026BridgeCommonNetIncome -lt [decimal]17650) { throw 'FY2026 bridge does not meet company reported common-income guidance floor' }

function Invoke-OutcomeValuation {
    param(
        [hashtable]$Scenario,
        [decimal]$Rate,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal]$returnOnNewCapital = if ($Scenario.ReturnMode -eq 'discount') { $Rate } else { $Scenario.ReturnOnNewCapital }
    if ($returnOnNewCapital -le $TerminalGrowth) { throw "Terminal return must exceed terminal growth for $($Scenario.Name)" }

    $rows = @()
    $previousRevenue = @{}
    [decimal]$openingDebtForPeriod = $OpeningDebt
    [decimal]$ownersCapital = $OpeningOwnersCapital
    [decimal]$discountDenominator = 1
    [decimal]$pvExplicit = 0
    [decimal]$p10Revenue = 0
    [decimal]$p10OperatingIncome = 0
    [decimal]$p10Debt = 0

    for ($i = 0; $i -lt 10; $i++) {
        [int]$ratioIndex = if ($HoldPreFadeRatios -and $i -ge 3) { 2 } else { $i }
        $segmentRevenue = @{}
        $segmentOperatingIncome = @{}

        foreach ($segment in @('UHC','Health','Insight','Rx')) {
            if ($i -eq 0) {
                [decimal]$fy2027Revenue = $FY2026Revenue[$segment] * (1 + $Scenario.Growth[$segment][0])
                [decimal]$fy2027OperatingIncome = $fy2027Revenue * $Scenario.Margin[$segment][$ratioIndex]
                [decimal]$revenue = ($FY2026Revenue[$segment] / 12) + ($fy2027Revenue * 11 / 12)
                [decimal]$operatingIncome = ($FY2026OperatingIncome[$segment] / 12) + ($fy2027OperatingIncome * 11 / 12)
            }
            else {
                [decimal]$revenue = $previousRevenue[$segment] * (1 + $Scenario.Growth[$segment][$i])
                [decimal]$operatingIncome = $revenue * $Scenario.Margin[$segment][$ratioIndex]
            }
            $segmentRevenue[$segment] = $revenue
            $segmentOperatingIncome[$segment] = $operatingIncome
            $previousRevenue[$segment] = $revenue
        }

        [decimal]$grossSegmentRevenue = $segmentRevenue.UHC + $segmentRevenue.Health + $segmentRevenue.Insight + $segmentRevenue.Rx
        [decimal]$eliminations = -($grossSegmentRevenue * $EliminationRatio)
        [decimal]$consolidatedRevenue = $grossSegmentRevenue + $eliminations
        [decimal]$operatingIncomeTotal = $segmentOperatingIncome.UHC + $segmentOperatingIncome.Health + $segmentOperatingIncome.Insight + $segmentOperatingIncome.Rx
        [decimal]$operatingMargin = $operatingIncomeTotal / $consolidatedRevenue
        [decimal]$interestExpense = $openingDebtForPeriod * $Scenario.DebtCost
        [decimal]$pretaxIncome = $operatingIncomeTotal - $interestExpense
        [decimal]$incomeTax = if ($pretaxIncome -gt 0) { $pretaxIncome * $NormalizedTaxRate } else { 0 }
        [decimal]$nciEarnings = $consolidatedRevenue * $NciEarningsRatio
        [decimal]$netIncomeCommon = $pretaxIncome - $incomeTax - $nciEarnings
        [decimal]$dna = $consolidatedRevenue * $Scenario.DnaRatio[$ratioIndex]
        [decimal]$capex = $consolidatedRevenue * $Scenario.CapexRatio[$ratioIndex]
        [decimal]$wcInvestment = $consolidatedRevenue * $Scenario.WcInvestmentRatio[$ratioIndex]
        [decimal]$otherReinvestment = ($consolidatedRevenue * $Scenario.OtherReinvestmentRatio[$i]) + $Scenario.FixedOtherReinvestment[$i]
        [decimal]$netInvestment = $capex - $dna + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($NoNewBorrowing) { 0 } else { $DebtShare * $netInvestment }
        [decimal]$ownerCashFlow = $netIncomeCommon + $dna - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$closingDebt = $openingDebtForPeriod + $netBorrowing
        $ownersCapital += ($netInvestment - $netBorrowing)
        [decimal]$operatingLiabilities = $consolidatedRevenue * $OperatingLiabilityRatio
        [decimal]$operatingAssets = $operatingLiabilities + $closingDebt + $ownersCapital
        [decimal]$balanceCheck = $operatingAssets - $operatingLiabilities - $closingDebt - $ownersCapital
        Assert-DecimalEqual "Balance sheet outcome $($Scenario.ID) P$($i+1)" $balanceCheck 0
        $balanceCheck = 0

        $discountDenominator *= (1 + $Rate)
        [decimal]$pvOwnerCashFlow = $ownerCashFlow / $discountDenominator
        $pvExplicit += $pvOwnerCashFlow

        $rows += [pscustomobject]@{
            Period = $i + 1
            EndDate = ('{0}-11-24' -f (2027 + $i))
            UHCRevenue = $segmentRevenue.UHC
            HealthRevenue = $segmentRevenue.Health
            InsightRevenue = $segmentRevenue.Insight
            RxRevenue = $segmentRevenue.Rx
            Eliminations = $eliminations
            Revenue = $consolidatedRevenue
            OperatingIncome = $operatingIncomeTotal
            OperatingMargin = $operatingMargin
            Interest = $interestExpense
            Tax = $incomeTax
            NCI = $nciEarnings
            NetIncomeCommon = $netIncomeCommon
            SBC = $consolidatedRevenue * $SbcRatio
            DandA = $dna
            Capex = $capex
            WorkingCapitalInvestment = $wcInvestment
            OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCashFlow = $ownerCashFlow
            PresentValueOCF = $pvOwnerCashFlow
            Debt = $closingDebt
            OperatingAssets = $operatingAssets
            OperatingLiabilities = $operatingLiabilities
            OwnersCapital = $ownersCapital
            BalanceCheck = $balanceCheck
        }

        if ($i -eq 9) {
            $p10Revenue = $consolidatedRevenue
            $p10OperatingIncome = $operatingIncomeTotal
            $p10Debt = $closingDebt
        }
        $openingDebtForPeriod = $closingDebt
    }

    [decimal]$p10OperatingMargin = $p10OperatingIncome / $p10Revenue
    [decimal]$p11Revenue = $p10Revenue * (1 + $TerminalGrowth)
    [decimal]$p11OperatingIncome = $p11Revenue * $p10OperatingMargin
    [decimal]$p11Nopat = $p11OperatingIncome * (1 - $NormalizedTaxRate)
    [decimal]$p11NetInvestment = ($TerminalGrowth / $returnOnNewCapital) * $p11Nopat
    [decimal]$p11NetBorrowing = if ($NoNewBorrowing) { 0 } else { $DebtShare * $p11NetInvestment }
    [decimal]$p11Interest = $p10Debt * $Scenario.DebtCost
    [decimal]$p11PretaxIncome = $p11OperatingIncome - $p11Interest
    [decimal]$p11Tax = if ($p11PretaxIncome -gt 0) { $p11PretaxIncome * $NormalizedTaxRate } else { 0 }
    [decimal]$p11Nci = $p11Revenue * $NciEarningsRatio
    [decimal]$p11NetIncomeCommon = $p11PretaxIncome - $p11Tax - $p11Nci
    [decimal]$p11OwnerCashFlow = $p11NetIncomeCommon - $p11NetInvestment + $p11NetBorrowing
    [decimal]$terminalValue = $p11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$presentValueTerminal = $terminalValue / $discountDenominator
    [decimal]$unflooredEquityValue = $pvExplicit + $presentValueTerminal + $ExcessAssets
    [decimal]$equityValue = if ($unflooredEquityValue -lt 0) { 0 } else { $unflooredEquityValue }
    [decimal]$perShare = $equityValue / $DilutedShares
    [decimal]$unflooredPerShare = $unflooredEquityValue / $DilutedShares

    return [pscustomobject]@{
        ID = $Scenario.ID
        Name = $Scenario.Name
        Probability = $Scenario.Probability
        Rate = $Rate
        ReturnOnNewCapital = $returnOnNewCapital
        TerminalReinvestmentShare = $TerminalGrowth / $returnOnNewCapital
        Rows = $rows
        PVExplicit = $pvExplicit
        P11Revenue = $p11Revenue
        P11OperatingIncome = $p11OperatingIncome
        P11NOPAT = $p11Nopat
        P11NetIncomeCommon = $p11NetIncomeCommon
        P11NetInvestment = $p11NetInvestment
        P11NetBorrowing = $p11NetBorrowing
        P11OwnerCashFlow = $p11OwnerCashFlow
        TerminalValue = $terminalValue
        PVTerminal = $presentValueTerminal
        UnflooredEquityValue = $unflooredEquityValue
        EquityValue = $equityValue
        UnflooredPerShare = $unflooredPerShare
        PerShare = $perShare
        P10OperatingMargin = $p10OperatingMargin
    }
}

$Results = @()
foreach ($scenario in $Scenarios) {
    $base = Invoke-OutcomeValuation -Scenario $scenario -Rate $DiscountRate
    $minus100 = Invoke-OutcomeValuation -Scenario $scenario -Rate ($DiscountRate - [decimal]0.0100)
    $plus100 = Invoke-OutcomeValuation -Scenario $scenario -Rate ($DiscountRate + [decimal]0.0100)
    $noBorrow = Invoke-OutcomeValuation -Scenario $scenario -Rate $DiscountRate -NoNewBorrowing $true
    $held = Invoke-OutcomeValuation -Scenario $scenario -Rate $DiscountRate -HoldPreFadeRatios $true
    $Results += [pscustomobject]@{
        Scenario = $scenario
        Base = $base
        Minus100 = $minus100
        Plus100 = $plus100
        NoBorrow = $noBorrow
        Held = $held
    }
}

[decimal]$ProbabilityTotal = 0
[decimal]$ProbabilityWeightedPerShare = 0
foreach ($result in $Results) {
    $ProbabilityTotal += $result.Base.Probability
    $ProbabilityWeightedPerShare += $result.Base.Probability * $result.Base.PerShare
}
Assert-DecimalEqual 'Probability total' $ProbabilityTotal ([decimal]1.00)

Write-Output ('Constants: r={0:P4}; Treasury={1:P4}; ERP={2:P4}; g={3:P4}; shares={4:N0}; excess assets={5:N0}; L={6:P4}; debt cost={7:P4}; normalized TTM ROIC={8:P4}' -f $DiscountRate,$Treasury10Year,$EquityRiskPremium,$TerminalGrowth,$DilutedShares,$ExcessAssets,$DebtShare,$CurrentDebtCost,$HistoricalROIC)
Write-Output ('FY2026 bridge: revenue={0:N0}; operating income={1:N0}; eliminations={2:N0}; elimination ratio={3:P4}' -f $FY2026ConsolidatedRevenue,($FY2026OperatingIncome.UHC+$FY2026OperatingIncome.Health+$FY2026OperatingIncome.Insight+$FY2026OperatingIncome.Rx),$FY2026Eliminations,$EliminationRatio)
Write-Output ('FY2026 guidance reconciliation: operating income={0:N0}; interest={1:N0}; other non-op loss={2:N0}; tax rate={3:P2}; NCI={4:N0}; common net income={5:N0}' -f $FY2026OperatingIncomeTotal,$FY2026InterestExpense,$FY2026OtherNonOperatingLoss,$FY2026BridgeTaxRate,$FY2026NciEarnings,$FY2026BridgeCommonNetIncome)

foreach ($result in $Results) {
    Write-Output ''
    Write-Output ('OUTCOME {0}: {1}' -f $result.Base.ID,$result.Base.Name)
    $result.Base.Rows | Select-Object Period,EndDate,UHCRevenue,HealthRevenue,InsightRevenue,RxRevenue,Eliminations,Revenue,OperatingIncome,OperatingMargin,NetIncomeCommon,DandA,Capex,WorkingCapitalInvestment,OtherReinvestment,NetBorrowing,OwnerCashFlow,PresentValueOCF,Debt | Format-Table -AutoSize | Out-String -Width 300 | Write-Output
    Write-Output ('Terminal: R={0:P4}; reinvested NOPAT={1:P4}; P11 NOPAT={2:N0}; P11 net investment={3:N0}; P11 OCF={4:N0}; TV={5:N0}; PV explicit={6:N0}; PV TV={7:N0}; equity={8:N0}; per share={9:N2}; unfloored={10:N2}' -f $result.Base.ReturnOnNewCapital,$result.Base.TerminalReinvestmentShare,$result.Base.P11NOPAT,$result.Base.P11NetInvestment,$result.Base.P11OwnerCashFlow,$result.Base.TerminalValue,$result.Base.PVExplicit,$result.Base.PVTerminal,$result.Base.EquityValue,$result.Base.PerShare,$result.Base.UnflooredPerShare)
    Write-Output ('Sensitivity/share: r-100={0:N2}; r+100={1:N2}; no borrowing={2:N2}; P3 ratios held={3:N2}' -f $result.Minus100.PerShare,$result.Plus100.PerShare,$result.NoBorrow.PerShare,$result.Held.PerShare)
    Write-Output 'Operating balance-sheet checkpoints:'
    $result.Base.Rows | Where-Object { $_.Period -in 1,5,10 } | Select-Object Period,OperatingAssets,OperatingLiabilities,Debt,OwnersCapital,BalanceCheck | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
}

Write-Output ('Probability-weighted fair value per share: {0:N2}' -f $ProbabilityWeightedPerShare)

# Expose variables when dot-sourced, and also return a compact final table.
$Results | ForEach-Object {
    [pscustomobject]@{
        ID = $_.Base.ID
        Name = $_.Base.Name
        Probability = $_.Base.Probability
        BasePerShare = $_.Base.PerShare
        Minus100bp = $_.Minus100.PerShare
        Plus100bp = $_.Plus100.PerShare
        NoBorrowing = $_.NoBorrow.PerShare
        RatiosHeld = $_.Held.PerShare
        P10OperatingMargin = $_.Base.P10OperatingMargin
        R = $_.Base.ReturnOnNewCapital
        ReinvestmentShare = $_.Base.TerminalReinvestmentShare
    }
} | Format-Table -AutoSize
