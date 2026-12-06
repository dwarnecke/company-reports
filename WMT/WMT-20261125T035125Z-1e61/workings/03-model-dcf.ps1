Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Walmart Inc. outcome DCF. Currency is USD millions except per-share values.
# All arithmetic that enters the valuation is [decimal]. Discount factors are
# built by repeated division; [math]::Pow is not used.

# ---------- Constants and latest reported inputs ----------
[decimal]$Treasury10Year = 0.0491       # U.S. Treasury, 2026-11-24
[decimal]$EquityRiskPremium = 0.0441    # Damodaran, 2026-11-01
[decimal]$DiscountRate = $Treasury10Year + $EquityRiskPremium
[decimal]$Shares = 7952                 # Q3 FY2027 diluted weighted average, millions

[decimal]$OpeningDebt = 64292           # Debt plus finance leases, 2026-10-31
[decimal]$OpeningCommonEquity = 100223
[decimal]$OpeningNonredeemableNCI = 6245
[decimal]$OpeningRedeemableNCI = 293
[decimal]$InvestedCapital = $OpeningDebt + $OpeningCommonEquity + $OpeningNonredeemableNCI + $OpeningRedeemableNCI
[decimal]$DebtShare = $OpeningDebt / $InvestedCapital

[decimal]$OpeningCash = 13432
[decimal]$OpeningReceivables = 12769
[decimal]$OpeningInventory = 70630
[decimal]$OpeningAccountsPayable = 71410
[decimal]$OpeningAccruedLiabilities = 32550
[decimal]$OpeningAccruedTax = 487
[decimal]$OpeningNetWorkingCapital = $OpeningReceivables + $OpeningInventory - $OpeningAccountsPayable - $OpeningAccruedLiabilities - $OpeningAccruedTax
[decimal]$OpeningPPENet = 146694
[decimal]$OpeningGoodwill = 29027

# Latest detailed fair-value disclosure was 2026-07-31. The 2026-10-31 proxy
# subtracts the subsequent quarter's investment loss and strategic-sale proceeds:
# 4,867 - (1,296 - 947) - (115 - 42) = 4,445.
[decimal]$LatestDetailedInvestments = 4867
[decimal]$Q3InvestmentLoss = 1296 - 947
[decimal]$Q3StrategicSaleProceeds = 115 - 42
[decimal]$ExcessInvestments = $LatestDetailedInvestments - $Q3InvestmentLoss - $Q3StrategicSaleProceeds
[decimal]$ExcessCash = 0                # Cash is below the operating/trapped requirement.
[decimal]$ExcessAssets = $ExcessInvestments + $ExcessCash

[decimal]$PastReportedROI = 0.154       # Walmart TTM ROI, 2026-10-31 (non-GAAP)
[decimal]$TaxRate = 0.24                # Normalized book and cash rate
[decimal]$NCIIncomeShare = 0.03
[decimal]$MinimumCashRatio = 0.018
[decimal]$SBCRatio = 0.005

# Balance-sheet ratios, based principally on 2026-10-31 balances and TTM revenue.
[decimal]$ReceivablesRatio = 0.01713
[decimal]$AccountsPayableRatio = 0.09583
[decimal]$AccruedLiabilitiesRatio = 0.04368
[decimal]$AccruedTaxRatio = 0.00065
[decimal]$PrepaidRatio = 0.00619
[decimal]$OperatingLeaseROURatio = 0.02147
[decimal]$FinanceLeaseROURatio = 0.00829
[decimal]$DividendPayableRatio = 0.00266
[decimal]$OperatingLeaseLiabilityRatio = 0.02263
[decimal]$DeferredAndOtherLiabilityRatio = 0.02318
[decimal]$OtherOperatingLongTermAssetRatio = 0.01050
[decimal]$NCICapitalRatio = 0.00877

# FY2026 and nine-month segment data used to construct common FY2027 Q4.
[decimal]$USFY26Revenue = 485599
[decimal]$InternationalFY26Revenue = 131988
[decimal]$SamsFY26Revenue = 95540
[decimal]$CorporateFY26Revenue = 36
[decimal]$USNineMonthFY26 = 355702
[decimal]$InternationalNineMonthFY26 = 95647
[decimal]$SamsNineMonthFY26 = 71141
[decimal]$CorporateNineMonthFY26 = 17
[decimal]$USNineMonthFY27 = 369954
[decimal]$InternationalNineMonthFY27 = 107490
[decimal]$SamsNineMonthFY27 = 77016
[decimal]$CorporateNineMonthFY27 = 63

# Common Q4 FY2027 bridge. Segment growth reflects latest reported trends and
# produces consolidated Q4 growth close to management's constant-currency range.
[decimal]$USQ4FY26 = $USFY26Revenue - $USNineMonthFY26
[decimal]$InternationalQ4FY26 = $InternationalFY26Revenue - $InternationalNineMonthFY26
[decimal]$SamsQ4FY26 = $SamsFY26Revenue - $SamsNineMonthFY26
[decimal]$CorporateQ4FY26 = $CorporateFY26Revenue - $CorporateNineMonthFY26
[decimal]$USQ4FY27 = $USQ4FY26 * [decimal]1.040
[decimal]$InternationalQ4FY27 = $InternationalQ4FY26 * [decimal]1.080
[decimal]$SamsQ4FY27 = $SamsQ4FY26 * [decimal]1.063
[decimal]$CorporateQ4FY27 = $CorporateQ4FY26
[decimal]$USFY27 = $USNineMonthFY27 + $USQ4FY27
[decimal]$InternationalFY27 = $InternationalNineMonthFY27 + $InternationalQ4FY27
[decimal]$SamsFY27 = $SamsNineMonthFY27 + $SamsQ4FY27
[decimal]$CorporateFY27 = $CorporateNineMonthFY27 + $CorporateQ4FY27

[decimal]$DaysOfFY27InPeriod1 = 68
[decimal]$DaysOfFY28InPeriod1Q4 = 24
[decimal]$DaysInQ4 = 92

function D([string]$Text) { return [decimal]::Parse($Text, [Globalization.CultureInfo]::InvariantCulture) }
function DA([string[]]$Text) {
    [decimal[]]$result = @()
    foreach ($item in $Text) { $result += (D $item) }
    return $result
}

# Small known calculation required by the common policy.
[decimal]$KnownCalculation = [decimal]2 + [decimal]2
if ($KnownCalculation -ne [decimal]4) { throw 'Decimal arithmetic check failed.' }
if ($DiscountRate -ne [decimal]0.0932) { throw "Discount-rate addition failed: $DiscountRate" }

$Outcomes = @(
    [pscustomobject]@{
        ID = 'O1'; Name = 'Flywheel compounds'; Probability = (D '0.30'); G = (D '0.035'); R = (D '0.154'); RIsDiscount = $false; InterestRate = (D '0.045')
        USGrowth = DA @('0.055','0.058','0.058','0.055','0.050','0.046','0.042','0.038','0.036','0.035')
        InternationalGrowth = DA @('0.070','0.075','0.070','0.065','0.058','0.050','0.045','0.040','0.038','0.035')
        SamsGrowth = DA @('0.065','0.070','0.068','0.065','0.058','0.050','0.045','0.040','0.037','0.035')
        USMargin = DA @('0.0550','0.0560','0.0570','0.0580','0.0590','0.0600','0.0605','0.0610','0.0610','0.0610')
        InternationalMargin = DA @('0.0450','0.0460','0.0470','0.0480','0.0490','0.0500','0.0500','0.0500','0.0500','0.0500')
        SamsMargin = DA @('0.0260','0.0270','0.0280','0.0290','0.0300','0.0305','0.0310','0.0310','0.0310','0.0310')
        CorporateCost = DA @('0.0040','0.0040','0.0039','0.0038','0.0037','0.0036','0.0035','0.0035','0.0035','0.0035')
        GrossMargin = DA @('0.2470','0.2480','0.2490','0.2500','0.2510','0.2520','0.2530','0.2540','0.2540','0.2540')
        MembershipShare = DA @('0.0120','0.0128','0.0135','0.0142','0.0150','0.0158','0.0164','0.0170','0.0175','0.0180')
        CapexRatio = DA @('0.0395','0.0410','0.0410','0.0400','0.0380','0.0360','0.0340','0.0330','0.0320','0.0320')
        DARatio = DA @('0.0210','0.0220','0.0230','0.0240','0.0250','0.0255','0.0255','0.0250','0.0245','0.0240')
        NWCRatio = DA @('-0.0290','-0.0300','-0.0310','-0.0315','-0.0320','-0.0320','-0.0320','-0.0320','-0.0320','-0.0320')
        OtherRate = DA @('0.0015','0.0015','0.0012','0.0010','0.0008','0.0007','0.0006','0.0005','0.0005','0.0005')
    },
    [pscustomobject]@{
        ID = 'O2'; Name = 'Scale endures'; Probability = (D '0.45'); G = (D '0.030'); R = (D '0.120'); RIsDiscount = $false; InterestRate = (D '0.045')
        USGrowth = DA @('0.040','0.042','0.040','0.038','0.036','0.034','0.032','0.031','0.030','0.030')
        InternationalGrowth = DA @('0.050','0.053','0.050','0.045','0.040','0.036','0.033','0.031','0.030','0.030')
        SamsGrowth = DA @('0.050','0.055','0.052','0.048','0.043','0.038','0.034','0.032','0.030','0.030')
        USMargin = DA @('0.0545','0.0540','0.0540','0.0538','0.0535','0.0535','0.0533','0.0532','0.0530','0.0530')
        InternationalMargin = DA @('0.0440','0.0430','0.0430','0.0420','0.0420','0.0420','0.0420','0.0420','0.0420','0.0420')
        SamsMargin = DA @('0.0250','0.0250','0.0255','0.0255','0.0260','0.0260','0.0260','0.0260','0.0260','0.0260')
        CorporateCost = DA @('0.0040','0.0040','0.0040','0.0040','0.0040','0.0040','0.0040','0.0040','0.0040','0.0040')
        GrossMargin = DA @('0.2460','0.2460','0.2470','0.2470','0.2470','0.2470','0.2470','0.2470','0.2470','0.2470')
        MembershipShare = DA @('0.0115','0.0120','0.0125','0.0128','0.0130','0.0132','0.0133','0.0134','0.0135','0.0135')
        CapexRatio = DA @('0.0395','0.0400','0.0390','0.0380','0.0370','0.0360','0.0350','0.0340','0.0330','0.0330')
        DARatio = DA @('0.0210','0.0220','0.0230','0.0240','0.0245','0.0245','0.0245','0.0240','0.0235','0.0230')
        NWCRatio = DA @('-0.0282','-0.0284','-0.0286','-0.0288','-0.0290','-0.0290','-0.0290','-0.0290','-0.0290','-0.0290')
        OtherRate = DA @('0.0010','0.0010','0.0008','0.0007','0.0006','0.0005','0.0005','0.0005','0.0005','0.0005')
    },
    [pscustomobject]@{
        ID = 'O3'; Name = 'Ecosystem stalls'; Probability = (D '0.20'); G = (D '0.020'); R = $DiscountRate; RIsDiscount = $true; InterestRate = (D '0.055')
        USGrowth = DA @('0.020','0.010','0.000','-0.005','0.005','0.010','0.015','0.018','0.020','0.020')
        InternationalGrowth = DA @('0.025','0.015','0.005','0.000','0.008','0.012','0.015','0.018','0.020','0.020')
        SamsGrowth = DA @('0.030','0.020','0.015','0.010','0.015','0.018','0.020','0.020','0.020','0.020')
        USMargin = DA @('0.0520','0.0480','0.0430','0.0400','0.0410','0.0420','0.0430','0.0435','0.0440','0.0440')
        InternationalMargin = DA @('0.0400','0.0350','0.0300','0.0280','0.0300','0.0320','0.0330','0.0340','0.0350','0.0350')
        SamsMargin = DA @('0.0240','0.0220','0.0200','0.0200','0.0210','0.0220','0.0230','0.0240','0.0240','0.0240')
        CorporateCost = DA @('0.0045','0.0050','0.0055','0.0060','0.0058','0.0056','0.0054','0.0052','0.0050','0.0050')
        GrossMargin = DA @('0.2430','0.2400','0.2370','0.2350','0.2360','0.2370','0.2380','0.2390','0.2400','0.2400')
        MembershipShare = DA @('0.0110','0.0108','0.0105','0.0100','0.0098','0.0095','0.0093','0.0092','0.0090','0.0090')
        CapexRatio = DA @('0.0395','0.0420','0.0430','0.0400','0.0370','0.0350','0.0330','0.0320','0.0310','0.0310')
        DARatio = DA @('0.0210','0.0230','0.0250','0.0270','0.0280','0.0280','0.0270','0.0260','0.0250','0.0250')
        NWCRatio = DA @('-0.0250','-0.0200','-0.0150','-0.0120','-0.0130','-0.0140','-0.0150','-0.0160','-0.0170','-0.0180')
        OtherRate = DA @('0.0005','0.0010','0.0010','0.0005','0.0003','0.0002','0.0001','0.0000','0.0000','0.0000')
    },
    [pscustomobject]@{
        ID = 'O4'; Name = 'Regulatory fracture'; Probability = (D '0.04'); G = (D '0.020'); R = (D '0.105'); RIsDiscount = $false; InterestRate = (D '0.050')
        USGrowth = DA @('0.015','-0.030','0.005','0.015','0.020','0.020','0.020','0.020','0.020','0.020')
        InternationalGrowth = DA @('0.010','-0.080','-0.010','0.010','0.015','0.020','0.020','0.020','0.020','0.020')
        SamsGrowth = DA @('0.030','0.020','0.025','0.025','0.020','0.020','0.020','0.020','0.020','0.020')
        USMargin = DA @('0.0520','0.0420','0.0400','0.0420','0.0430','0.0440','0.0445','0.0450','0.0450','0.0450')
        InternationalMargin = DA @('0.0400','0.0300','0.0280','0.0300','0.0320','0.0330','0.0340','0.0350','0.0350','0.0350')
        SamsMargin = DA @('0.0250','0.0230','0.0230','0.0240','0.0245','0.0250','0.0250','0.0250','0.0250','0.0250')
        CorporateCost = DA @('0.0060','0.0100','0.0080','0.0070','0.0060','0.0055','0.0050','0.0050','0.0050','0.0050')
        GrossMargin = DA @('0.2400','0.2350','0.2340','0.2350','0.2360','0.2370','0.2380','0.2380','0.2380','0.2380')
        MembershipShare = DA @('0.0105','0.0090','0.0085','0.0085','0.0085','0.0085','0.0085','0.0085','0.0085','0.0085')
        CapexRatio = DA @('0.0395','0.0450','0.0420','0.0380','0.0350','0.0330','0.0320','0.0310','0.0300','0.0300')
        DARatio = DA @('0.0210','0.0240','0.0260','0.0260','0.0250','0.0240','0.0230','0.0230','0.0220','0.0220')
        NWCRatio = DA @('-0.0260','-0.0200','-0.0180','-0.0190','-0.0200','-0.0210','-0.0220','-0.0220','-0.0220','-0.0220')
        OtherRate = DA @('0.0005','0.0050','0.0020','0.0010','0.0005','0.0005','0.0005','0.0005','0.0005','0.0005')
    }
)

function Get-Period1Revenue([decimal]$FY27, [decimal]$Q4FY27, [decimal]$Growth) {
    [decimal]$FY28 = $FY27 * ([decimal]1 + $Growth)
    [decimal]$Q4FY28 = $Q4FY27 * ([decimal]1 + $Growth)
    [decimal]$NineMonthFY28 = $FY28 - $Q4FY28
    return ($Q4FY27 * $DaysOfFY27InPeriod1 / $DaysInQ4) + $NineMonthFY28 + ($Q4FY28 * $DaysOfFY28InPeriod1Q4 / $DaysInQ4)
}

function Invoke-OutcomeModel {
    param(
        [Parameter(Mandatory)]$Outcome,
        [decimal]$Rate,
        [bool]$NoBorrowing = $false,
        [bool]$HoldRatios = $false
    )

    $Rows = @()
    [decimal]$USRevenue = Get-Period1Revenue $USFY27 $USQ4FY27 $Outcome.USGrowth[0]
    [decimal]$InternationalRevenue = Get-Period1Revenue $InternationalFY27 $InternationalQ4FY27 $Outcome.InternationalGrowth[0]
    [decimal]$SamsRevenue = Get-Period1Revenue $SamsFY27 $SamsQ4FY27 $Outcome.SamsGrowth[0]
    [decimal]$CorporateRevenue = Get-Period1Revenue $CorporateFY27 $CorporateQ4FY27 (D '0.02')

    [decimal]$OpeningPeriodDebt = $OpeningDebt
    [decimal]$PriorNWC = $OpeningNetWorkingCapital
    [decimal]$PriorOperatingCash = $OpeningCash
    [decimal]$PriorPPENet = $OpeningPPENet
    [decimal]$PriorGoodwill = $OpeningGoodwill
    [decimal]$DiscountFactor = 1
    [decimal]$PVForecast = 0
    [decimal]$Period4OperatingMargin = 0

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $USRevenue *= ([decimal]1 + $Outcome.USGrowth[$i])
            $InternationalRevenue *= ([decimal]1 + $Outcome.InternationalGrowth[$i])
            $SamsRevenue *= ([decimal]1 + $Outcome.SamsGrowth[$i])
            $CorporateRevenue *= [decimal]1.02
        }

        [int]$RatioIndex = $i
        if ($HoldRatios -and $i -ge 4) { $RatioIndex = 3 }

        [decimal]$Revenue = $USRevenue + $InternationalRevenue + $SamsRevenue + $CorporateRevenue
        [decimal]$USOperatingIncome = $USRevenue * $Outcome.USMargin[$RatioIndex]
        [decimal]$InternationalOperatingIncome = $InternationalRevenue * $Outcome.InternationalMargin[$RatioIndex]
        [decimal]$SamsOperatingIncome = $SamsRevenue * $Outcome.SamsMargin[$RatioIndex]
        [decimal]$CorporateCost = $Revenue * $Outcome.CorporateCost[$RatioIndex]
        [decimal]$OperatingIncome = $USOperatingIncome + $InternationalOperatingIncome + $SamsOperatingIncome - $CorporateCost
        if ($i -eq 3) { $Period4OperatingMargin = $OperatingIncome / $Revenue }
        if ($HoldRatios -and $i -ge 4) { $OperatingIncome = $Revenue * $Period4OperatingMargin }
        [decimal]$OperatingMargin = $OperatingIncome / $Revenue

        # Gross-margin and membership-mix paths remain unchanged in the
        # pre-fade-ratios sensitivity; only the requested operating margin,
        # capex, D&A and working-capital ratios are held at period 4.
        [decimal]$MembershipIncome = $Revenue * $Outcome.MembershipShare[$i]
        [decimal]$NetSales = $Revenue - $MembershipIncome
        [decimal]$GrossProfit = $NetSales * $Outcome.GrossMargin[$i]
        [decimal]$CostOfSales = $NetSales - $GrossProfit
        [decimal]$SGA = $GrossProfit + $MembershipIncome - $OperatingIncome
        [decimal]$SBC = $Revenue * $SBCRatio

        [decimal]$InterestExpense = $OpeningPeriodDebt * $Outcome.InterestRate
        [decimal]$PretaxIncome = $OperatingIncome - $InterestExpense
        [decimal]$TaxExpense = 0
        if ($PretaxIncome -gt 0) { $TaxExpense = $PretaxIncome * $TaxRate }
        [decimal]$ConsolidatedNetIncome = $PretaxIncome - $TaxExpense
        [decimal]$NCIIncome = 0
        if ($ConsolidatedNetIncome -gt 0) { $NCIIncome = $ConsolidatedNetIncome * $NCIIncomeShare }
        [decimal]$NetIncomeCommon = $ConsolidatedNetIncome - $NCIIncome
        [decimal]$NOPAT = $OperatingIncome * ([decimal]1 - $TaxRate)

        [decimal]$Capex = $Revenue * $Outcome.CapexRatio[$RatioIndex]
        [decimal]$DA = $Revenue * $Outcome.DARatio[$RatioIndex]
        [decimal]$CurrentNWC = $Revenue * $Outcome.NWCRatio[$RatioIndex]
        [decimal]$WorkingCapitalInvestment = $CurrentNWC - $PriorNWC
        [decimal]$OperatingCash = $Revenue * $MinimumCashRatio
        [decimal]$CashInvestment = $OperatingCash - $PriorOperatingCash
        [decimal]$OtherAssetInvestment = $Revenue * $Outcome.OtherRate[$i]
        [decimal]$OtherReinvestment = $CashInvestment + $OtherAssetInvestment
        [decimal]$NetInvestment = $Capex - $DA + $WorkingCapitalInvestment + $OtherReinvestment
        [decimal]$NetBorrowing = 0
        if (-not $NoBorrowing) { $NetBorrowing = $DebtShare * $NetInvestment }
        [decimal]$OwnerCashFlow = $NetIncomeCommon + $DA - $Capex - $WorkingCapitalInvestment - $OtherReinvestment + $NetBorrowing
        [decimal]$ClosingDebt = $OpeningPeriodDebt + $NetBorrowing

        $DiscountFactor = $DiscountFactor / ([decimal]1 + $Rate)
        [decimal]$PVCashFlow = $OwnerCashFlow * $DiscountFactor
        $PVForecast += $PVCashFlow

        # Operating balance sheet. Excess investments are excluded and valued separately.
        [decimal]$Receivables = $Revenue * $ReceivablesRatio
        [decimal]$AccountsPayable = $Revenue * $AccountsPayableRatio
        [decimal]$AccruedLiabilities = $Revenue * $AccruedLiabilitiesRatio
        [decimal]$AccruedTax = $Revenue * $AccruedTaxRatio
        [decimal]$InventoryRatio = $Outcome.NWCRatio[$RatioIndex] - $ReceivablesRatio + $AccountsPayableRatio + $AccruedLiabilitiesRatio + $AccruedTaxRatio
        [decimal]$Inventory = $Revenue * $InventoryRatio
        [decimal]$Prepaids = $Revenue * $PrepaidRatio
        [decimal]$PPENet = $PriorPPENet + $Capex - $DA
        [decimal]$OperatingLeaseROU = $Revenue * $OperatingLeaseROURatio
        [decimal]$FinanceLeaseROU = $Revenue * $FinanceLeaseROURatio
        [decimal]$Goodwill = $PriorGoodwill + ($OtherAssetInvestment * [decimal]0.50)
        [decimal]$OtherOperatingLongTermAssets = $Revenue * $OtherOperatingLongTermAssetRatio
        [decimal]$TotalOperatingAssets = $OperatingCash + $Receivables + $Inventory + $Prepaids + $PPENet + $OperatingLeaseROU + $FinanceLeaseROU + $Goodwill + $OtherOperatingLongTermAssets

        [decimal]$DividendPayable = $Revenue * $DividendPayableRatio
        [decimal]$OperatingLeaseLiability = $Revenue * $OperatingLeaseLiabilityRatio
        [decimal]$DeferredAndOtherLiability = $Revenue * $DeferredAndOtherLiabilityRatio
        [decimal]$OperatingLiabilities = $AccountsPayable + $AccruedLiabilities + $AccruedTax + $DividendPayable + $OperatingLeaseLiability + $DeferredAndOtherLiability
        [decimal]$NCICapital = $Revenue * $NCICapitalRatio
        [decimal]$CommonEquity = $TotalOperatingAssets - $OperatingLiabilities - $ClosingDebt - $NCICapital
        [decimal]$BalanceCheck = $TotalOperatingAssets - $OperatingLiabilities - $ClosingDebt - $NCICapital - $CommonEquity

        $Rows += [pscustomobject]@{
            Period = $i + 1; Date = ('{0}-11-24' -f (2027 + $i)); USRevenue = $USRevenue; InternationalRevenue = $InternationalRevenue; SamsRevenue = $SamsRevenue; CorporateRevenue = $CorporateRevenue
            Revenue = $Revenue; NetSales = $NetSales; MembershipIncome = $MembershipIncome; GrossProfit = $GrossProfit; CostOfSales = $CostOfSales; GrossMargin = $Outcome.GrossMargin[$i]
            SGA = $SGA; SBC = $SBC; OperatingIncome = $OperatingIncome; OperatingMargin = $OperatingMargin; Interest = $InterestExpense; PretaxIncome = $PretaxIncome; Tax = $TaxExpense
            ConsolidatedNetIncome = $ConsolidatedNetIncome; NCIIncome = $NCIIncome
            NetIncomeCommon = $NetIncomeCommon; NOPAT = $NOPAT; DA = $DA; Capex = $Capex; WorkingCapitalInvestment = $WorkingCapitalInvestment
            CashInvestment = $CashInvestment; OtherAssetInvestment = $OtherAssetInvestment; OtherReinvestment = $OtherReinvestment; NetInvestment = $NetInvestment; NetBorrowing = $NetBorrowing; OwnerCashFlow = $OwnerCashFlow
            DiscountFactor = $DiscountFactor; PVCashFlow = $PVCashFlow; Debt = $ClosingDebt; OperatingAssets = $TotalOperatingAssets
            OperatingCash = $OperatingCash; Receivables = $Receivables; Inventory = $Inventory; Prepaids = $Prepaids; PPENet = $PPENet; OperatingLeaseROU = $OperatingLeaseROU
            FinanceLeaseROU = $FinanceLeaseROU; Goodwill = $Goodwill; OtherOperatingLongTermAssets = $OtherOperatingLongTermAssets
            OperatingLiabilities = $OperatingLiabilities; AccountsPayable = $AccountsPayable; AccruedLiabilities = $AccruedLiabilities; AccruedTax = $AccruedTax
            DividendPayable = $DividendPayable; OperatingLeaseLiability = $OperatingLeaseLiability; DeferredAndOtherLiability = $DeferredAndOtherLiability
            NCICapital = $NCICapital; CommonEquity = $CommonEquity; BalanceCheck = $BalanceCheck
        }

        $OpeningPeriodDebt = $ClosingDebt
        $PriorNWC = $CurrentNWC
        $PriorOperatingCash = $OperatingCash
        $PriorPPENet = $PPENet
        $PriorGoodwill = $Goodwill
    }

    $Last = $Rows[-1]
    [decimal]$TerminalR = $Outcome.R
    if ($Outcome.RIsDiscount) { $TerminalR = $Rate }
    [decimal]$Period11Revenue = $Last.Revenue * ([decimal]1 + $Outcome.G)
    [decimal]$Period11OperatingIncome = $Period11Revenue * $Last.OperatingMargin
    [decimal]$Period11NOPAT = $Period11OperatingIncome * ([decimal]1 - $TaxRate)
    [decimal]$Period11Interest = $Last.Debt * $Outcome.InterestRate
    [decimal]$Period11Pretax = $Period11OperatingIncome - $Period11Interest
    [decimal]$Period11Tax = 0
    if ($Period11Pretax -gt 0) { $Period11Tax = $Period11Pretax * $TaxRate }
    [decimal]$Period11ConsolidatedNI = $Period11Pretax - $Period11Tax
    [decimal]$Period11NCI = 0
    if ($Period11ConsolidatedNI -gt 0) { $Period11NCI = $Period11ConsolidatedNI * $NCIIncomeShare }
    [decimal]$Period11NetIncomeCommon = $Period11ConsolidatedNI - $Period11NCI
    [decimal]$Period11NetInvestment = ($Outcome.G / $TerminalR) * $Period11NOPAT
    [decimal]$Period11NetBorrowing = 0
    if (-not $NoBorrowing) { $Period11NetBorrowing = $DebtShare * $Period11NetInvestment }
    [decimal]$Period11OwnerCashFlow = $Period11NetIncomeCommon - $Period11NetInvestment + $Period11NetBorrowing
    [decimal]$TerminalValue = $Period11OwnerCashFlow / ($Rate - $Outcome.G)
    [decimal]$PVTerminal = $TerminalValue * $Last.DiscountFactor
    [decimal]$UnflooredEquityValue = $PVForecast + $PVTerminal + $ExcessAssets
    [decimal]$EquityValue = $UnflooredEquityValue
    if ($EquityValue -lt 0) { $EquityValue = 0 }
    [decimal]$UnflooredPerShare = $UnflooredEquityValue / $Shares
    [decimal]$PerShare = $EquityValue / $Shares

    return [pscustomobject]@{
        Outcome = $Outcome; Rows = $Rows; Rate = $Rate; TerminalR = $TerminalR; PVForecast = $PVForecast; Period11NOPAT = $Period11NOPAT
        Period11NetInvestment = $Period11NetInvestment; Period11OwnerCashFlow = $Period11OwnerCashFlow; TerminalValue = $TerminalValue; PVTerminal = $PVTerminal
        UnflooredEquityValue = $UnflooredEquityValue; EquityValue = $EquityValue; UnflooredPerShare = $UnflooredPerShare; PerShare = $PerShare
    }
}

$Models = @()
$SensitivityRows = @()
[decimal]$WeightedPerShare = 0
foreach ($Outcome in $Outcomes) {
    $Base = Invoke-OutcomeModel -Outcome $Outcome -Rate $DiscountRate
    $Minus100 = Invoke-OutcomeModel -Outcome $Outcome -Rate ($DiscountRate - (D '0.01'))
    $Plus100 = Invoke-OutcomeModel -Outcome $Outcome -Rate ($DiscountRate + (D '0.01'))
    $NoBorrow = Invoke-OutcomeModel -Outcome $Outcome -Rate $DiscountRate -NoBorrowing $true
    $HeldRatios = Invoke-OutcomeModel -Outcome $Outcome -Rate $DiscountRate -HoldRatios $true
    $Models += $Base
    $WeightedPerShare += $Base.PerShare * $Outcome.Probability
    $SensitivityRows += [pscustomobject]@{ ID=$Outcome.ID; Minus100=$Minus100.PerShare; Plus100=$Plus100.PerShare; NoBorrow=$NoBorrow.PerShare; HeldRatios=$HeldRatios.PerShare }
}

# O5 is valued as zero recovery to current common equity.
[decimal]$O5Probability = 0.01
[decimal]$O5PerShare = 0
$ProbabilitySum = ($Outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum + $O5Probability
if ([decimal]$ProbabilitySum -ne [decimal]1.00) { throw "Probabilities do not sum to 1.00: $ProbabilitySum" }
foreach ($Model in $Models) {
    foreach ($Row in $Model.Rows) {
        if ($Row.BalanceCheck -ne 0) { throw "Balance sheet failed for $($Model.Outcome.ID) period $($Row.Period)" }
    }
}

'Constants'
'Known decimal check: {0}' -f $KnownCalculation
'r={0:P2}; Treasury={1:P2}; ERP={2:P2}; shares={3:N0}m; excess assets=${4:N0}m; L={5:P4}; invested capital=${6:N0}m' -f $DiscountRate,$Treasury10Year,$EquityRiskPremium,$Shares,$ExcessAssets,$DebtShare,$InvestedCapital
'FY27 common bridge: US=${0:N0}m; International=${1:N0}m; Sam''s=${2:N0}m; total=${3:N0}m' -f $USFY27,$InternationalFY27,$SamsFY27,($USFY27+$InternationalFY27+$SamsFY27+$CorporateFY27)
''

foreach ($Model in $Models) {
    $O = $Model.Outcome
    '=== {0} {1} ===' -f $O.ID,$O.Name
    'P | Date | US rev | Intl rev | Sam''s rev | Corp rev | Total rev | Gross margin | Op income | Op margin'
    foreach ($Row in $Model.Rows) {
        '{0} | {1} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} | {7:P2} | {8:N0} | {9:P2}' -f $Row.Period,$Row.Date,$Row.USRevenue,$Row.InternationalRevenue,$Row.SamsRevenue,$Row.CorporateRevenue,$Row.Revenue,$Row.GrossMargin,$Row.OperatingIncome,$Row.OperatingMargin
    }
    'P | Net sales | Member/other | Cost sales | SGA incl SBC | of which SBC | Interest | Pretax | Tax | Cons NI | NCI | NI common'
    foreach ($Row in $Model.Rows) {
        '{0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} | {7:N0} | {8:N0} | {9:N0} | {10:N0} | {11:N0}' -f $Row.Period,$Row.NetSales,$Row.MembershipIncome,$Row.CostOfSales,$Row.SGA,$Row.SBC,$Row.Interest,$Row.PretaxIncome,$Row.Tax,$Row.ConsolidatedNetIncome,$Row.NCIIncome,$Row.NetIncomeCommon
    }
    'P | D&A | Capex | WC inv | Op-cash inv | Other asset inv | Other reinv | Net borrow | Owner CF | PV CF'
    foreach ($Row in $Model.Rows) {
        '{0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} | {7:N0} | {8:N0} | {9:N0}' -f $Row.Period,$Row.DA,$Row.Capex,$Row.WorkingCapitalInvestment,$Row.CashInvestment,$Row.OtherAssetInvestment,$Row.OtherReinvestment,$Row.NetBorrowing,$Row.OwnerCashFlow,$Row.PVCashFlow
    }
    'P | Operating assets | Operating liabilities | Debt | NCI capital | Common equity | Check'
    foreach ($Row in $Model.Rows) {
        '{0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0}' -f $Row.Period,$Row.OperatingAssets,$Row.OperatingLiabilities,$Row.Debt,$Row.NCICapital,$Row.CommonEquity,$Row.BalanceCheck
    }
    'R={0:P3}; g={1:P2}; P11 NOPAT=${2:N0}m; P11 net investment=${3:N0}m ({4:P3} of NOPAT); P11 owner CF=${5:N0}m; terminal value=${6:N0}m; PV forecast=${7:N0}m; PV terminal=${8:N0}m; excess=${9:N0}m; unfloored/share=${10:N2}; floored/share=${11:N2}' -f $Model.TerminalR,$O.G,$Model.Period11NOPAT,$Model.Period11NetInvestment,($Model.Period11NetInvestment/$Model.Period11NOPAT),$Model.Period11OwnerCashFlow,$Model.TerminalValue,$Model.PVForecast,$Model.PVTerminal,$ExcessAssets,$Model.UnflooredPerShare,$Model.PerShare
    ''
}

'Sensitivities per share'
'ID | r-100bp | r+100bp | no new borrowing | P4 consolidated margin/capex/D&A/NWC held'
foreach ($S in $SensitivityRows) { '{0} | {1:N2} | {2:N2} | {3:N2} | {4:N2}' -f $S.ID,$S.Minus100,$S.Plus100,$S.NoBorrow,$S.HeldRatios }
''
'Outcome values per share'
foreach ($Model in $Models) { '{0} | {1} | {2:P0} | {3:N2}' -f $Model.Outcome.ID,$Model.Outcome.Name,$Model.Outcome.Probability,$Model.PerShare }
'O5 | Balance restructuring | 1% | 0.00'
'Probability-weighted value per share: {0:N2}' -f $WeightedPerShare
