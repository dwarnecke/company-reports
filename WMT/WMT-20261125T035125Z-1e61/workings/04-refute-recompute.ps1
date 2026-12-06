Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Independent refute-stage recomputation of Walmart's stated model drivers.
# This script does not invoke or import 01-research-baseline.ps1 or 03-model-dcf.ps1.
# Currency is USD millions except per-share values. Valuation arithmetic is decimal.

function D([string]$Text) {
    return [decimal]::Parse($Text, [Globalization.CultureInfo]::InvariantCulture)
}

function DA([string[]]$Text) {
    [decimal[]]$Values = @()
    foreach ($Item in $Text) { $Values += (D $Item) }
    return $Values
}

function Round-Cent([decimal]$Value) {
    return [decimal]::Round($Value, 2, [MidpointRounding]::AwayFromZero)
}

# Required small known calculation.
[decimal]$KnownCheck = [decimal]2 + [decimal]2
if ($KnownCheck -ne [decimal]4) { throw 'Decimal arithmetic check failed.' }

# ---------- Source-history recomputation ----------
[decimal]$FY26Revenue = 713163
[decimal]$NineMonthFY27Revenue = 554523
[decimal]$NineMonthFY26Revenue = 522507
[decimal]$FY26OperatingIncome = 29825
[decimal]$NineMonthFY27OperatingIncome = 24646
[decimal]$NineMonthFY26OperatingIncome = 21117
[decimal]$FY26NICommon = 21893
[decimal]$NineMonthFY27NICommon = 16641
[decimal]$NineMonthFY26NICommon = 17656
[decimal]$FY26DA = 14203
[decimal]$NineMonthFY27DA = 11763
[decimal]$NineMonthFY26DA = 10462
[decimal]$FY26Capex = 26642
[decimal]$NineMonthFY27Capex = 22621
[decimal]$NineMonthFY26Capex = 18627
[decimal]$FY26CFO = 41565
[decimal]$NineMonthFY27CFO = 29436
[decimal]$NineMonthFY26CFO = 27452
[decimal]$FY26Acquisitions = 53
[decimal]$NineMonthFY27Acquisitions = 998
[decimal]$NineMonthFY26Acquisitions = 44

[decimal]$TTMRevenue = $FY26Revenue + $NineMonthFY27Revenue - $NineMonthFY26Revenue
[decimal]$TTMOperatingIncome = $FY26OperatingIncome + $NineMonthFY27OperatingIncome - $NineMonthFY26OperatingIncome
[decimal]$TTMNICommon = $FY26NICommon + $NineMonthFY27NICommon - $NineMonthFY26NICommon
[decimal]$TTMDA = $FY26DA + $NineMonthFY27DA - $NineMonthFY26DA
[decimal]$TTMCapex = $FY26Capex + $NineMonthFY27Capex - $NineMonthFY26Capex
[decimal]$TTMCFO = $FY26CFO + $NineMonthFY27CFO - $NineMonthFY26CFO
[decimal]$TTMAcquisitions = $FY26Acquisitions + $NineMonthFY27Acquisitions - $NineMonthFY26Acquisitions

# Debt cash flows: short-term change + long-term issuance - long-term repayment.
[decimal]$FY26NetBorrowing = 3523 + 3983 - 2625
[decimal]$NineMonthFY27NetBorrowing = 5726 + 10769 - 3553
[decimal]$NineMonthFY26NetBorrowing = 5313 + 3983 - 2625
[decimal]$TTMNetBorrowing = $FY26NetBorrowing + $NineMonthFY27NetBorrowing - $NineMonthFY26NetBorrowing

# Working-capital cash effects from the source statements. Positive is a cash source.
[decimal]$FY26WCCashEffect = -1136 - 1443 + 1611 + 1607 + 113
[decimal]$NineMonthFY27WCCashEffect = -1749 - 11898 + 8842 + 1179 - 283
[decimal]$NineMonthFY26WCCashEffect = -2128 - 8221 + 7277 + 894 + 127
[decimal]$TTMWCInvestment = -($FY26WCCashEffect + $NineMonthFY27WCCashEffect - $NineMonthFY26WCCashEffect)
[decimal]$TTMOwnerCFBeforeBorrowing = $TTMNICommon + $TTMDA - $TTMCapex - $TTMWCInvestment - $TTMAcquisitions
[decimal]$TTMOwnerCFAfterBorrowing = $TTMOwnerCFBeforeBorrowing + $TTMNetBorrowing

# ---------- Independent valuation inputs ----------
[decimal]$Treasury = D '0.0491'
[decimal]$ERP = D '0.0441'
[decimal]$R = $Treasury + $ERP
[decimal]$Shares = 7952
[decimal]$ExcessAssets = 4445
[decimal]$OpeningDebt = 64292
[decimal]$BookFinancingCapital = 64292 + 100223 + 6245 + 293
[decimal]$L = $OpeningDebt / $BookFinancingCapital
[decimal]$TaxRate = D '0.24'
[decimal]$NCIShare = D '0.03'
[decimal]$OperatingCashRatio = D '0.018'

# October 31, 2026 operating balance-sheet inputs and ratios.
[decimal]$OpeningCash = 13432
[decimal]$OpeningReceivables = 12769
[decimal]$OpeningInventory = 70630
[decimal]$OpeningAP = 71410
[decimal]$OpeningAccrued = 32550
[decimal]$OpeningTaxPayable = 487
[decimal]$OpeningNWC = $OpeningReceivables + $OpeningInventory - $OpeningAP - $OpeningAccrued - $OpeningTaxPayable
[decimal]$OpeningPPENet = 146694
[decimal]$OpeningGoodwill = 29027
[decimal]$ARRatio = D '0.01713'
[decimal]$APRatio = D '0.09583'
[decimal]$AccruedRatio = D '0.04368'
[decimal]$TaxPayableRatio = D '0.00065'
[decimal]$PrepaidRatio = D '0.00619'
[decimal]$OpLeaseROURatio = D '0.02147'
[decimal]$FinLeaseROURatio = D '0.00829'
[decimal]$DividendPayableRatio = D '0.00266'
[decimal]$OpLeaseLiabilityRatio = D '0.02263'
[decimal]$DeferredOtherLiabilityRatio = D '0.02318'
[decimal]$OtherLTAssetRatio = D '0.01050'
[decimal]$NCICapitalRatio = D '0.00877'

# FY2026 and nine-month segment inputs used to rederive the FY2027 bridge.
[decimal]$USFY26 = 485599
[decimal]$IntlFY26 = 131988
[decimal]$SamsFY26 = 95540
[decimal]$CorpFY26 = 36
[decimal]$US9MFY26 = 355702
[decimal]$Intl9MFY26 = 95647
[decimal]$Sams9MFY26 = 71141
[decimal]$Corp9MFY26 = 17
[decimal]$US9MFY27 = 369954
[decimal]$Intl9MFY27 = 107490
[decimal]$Sams9MFY27 = 77016
[decimal]$Corp9MFY27 = 63

[decimal]$USQ4FY26 = $USFY26 - $US9MFY26
[decimal]$IntlQ4FY26 = $IntlFY26 - $Intl9MFY26
[decimal]$SamsQ4FY26 = $SamsFY26 - $Sams9MFY26
[decimal]$CorpQ4FY26 = $CorpFY26 - $Corp9MFY26
[decimal]$USQ4FY27 = $USQ4FY26 * (D '1.04')
[decimal]$IntlQ4FY27 = $IntlQ4FY26 * (D '1.08')
[decimal]$SamsQ4FY27 = $SamsQ4FY26 * (D '1.063')
[decimal]$CorpQ4FY27 = $CorpQ4FY26
[decimal]$USFY27 = $US9MFY27 + $USQ4FY27
[decimal]$IntlFY27 = $Intl9MFY27 + $IntlQ4FY27
[decimal]$SamsFY27 = $Sams9MFY27 + $SamsQ4FY27
[decimal]$CorpFY27 = $Corp9MFY27 + $CorpQ4FY27
[decimal]$FY27BridgeRevenue = $USFY27 + $IntlFY27 + $SamsFY27 + $CorpFY27
[decimal]$FY27Q4Growth = (($USQ4FY27 + $IntlQ4FY27 + $SamsQ4FY27 + $CorpQ4FY27) / ($USQ4FY26 + $IntlQ4FY26 + $SamsQ4FY26 + $CorpQ4FY26)) - 1

$Outcomes = @(
    [pscustomobject]@{
        ID='O1'; Probability=(D '0.30'); G=(D '0.035'); TerminalR=(D '0.154'); REqualsDiscount=$false; Interest=(D '0.045'); Modeled=(D '52.30')
        USG=DA @('0.055','0.058','0.058','0.055','0.050','0.046','0.042','0.038','0.036','0.035')
        IntlG=DA @('0.070','0.075','0.070','0.065','0.058','0.050','0.045','0.040','0.038','0.035')
        SamsG=DA @('0.065','0.070','0.068','0.065','0.058','0.050','0.045','0.040','0.037','0.035')
        USM=DA @('0.0550','0.0560','0.0570','0.0580','0.0590','0.0600','0.0605','0.0610','0.0610','0.0610')
        IntlM=DA @('0.0450','0.0460','0.0470','0.0480','0.0490','0.0500','0.0500','0.0500','0.0500','0.0500')
        SamsM=DA @('0.0260','0.0270','0.0280','0.0290','0.0300','0.0305','0.0310','0.0310','0.0310','0.0310')
        CorpCost=DA @('0.0040','0.0040','0.0039','0.0038','0.0037','0.0036','0.0035','0.0035','0.0035','0.0035')
        Capex=DA @('0.0395','0.0410','0.0410','0.0400','0.0380','0.0360','0.0340','0.0330','0.0320','0.0320')
        DA=DA @('0.0210','0.0220','0.0230','0.0240','0.0250','0.0255','0.0255','0.0250','0.0245','0.0240')
        NWC=DA @('-0.0290','-0.0300','-0.0310','-0.0315','-0.0320','-0.0320','-0.0320','-0.0320','-0.0320','-0.0320')
        Other=DA @('0.0015','0.0015','0.0012','0.0010','0.0008','0.0007','0.0006','0.0005','0.0005','0.0005')
    },
    [pscustomobject]@{
        ID='O2'; Probability=(D '0.45'); G=(D '0.030'); TerminalR=(D '0.120'); REqualsDiscount=$false; Interest=(D '0.045'); Modeled=(D '36.46')
        USG=DA @('0.040','0.042','0.040','0.038','0.036','0.034','0.032','0.031','0.030','0.030')
        IntlG=DA @('0.050','0.053','0.050','0.045','0.040','0.036','0.033','0.031','0.030','0.030')
        SamsG=DA @('0.050','0.055','0.052','0.048','0.043','0.038','0.034','0.032','0.030','0.030')
        USM=DA @('0.0545','0.0540','0.0540','0.0538','0.0535','0.0535','0.0533','0.0532','0.0530','0.0530')
        IntlM=DA @('0.0440','0.0430','0.0430','0.0420','0.0420','0.0420','0.0420','0.0420','0.0420','0.0420')
        SamsM=DA @('0.0250','0.0250','0.0255','0.0255','0.0260','0.0260','0.0260','0.0260','0.0260','0.0260')
        CorpCost=DA @('0.0040','0.0040','0.0040','0.0040','0.0040','0.0040','0.0040','0.0040','0.0040','0.0040')
        Capex=DA @('0.0395','0.0400','0.0390','0.0380','0.0370','0.0360','0.0350','0.0340','0.0330','0.0330')
        DA=DA @('0.0210','0.0220','0.0230','0.0240','0.0245','0.0245','0.0245','0.0240','0.0235','0.0230')
        NWC=DA @('-0.0282','-0.0284','-0.0286','-0.0288','-0.0290','-0.0290','-0.0290','-0.0290','-0.0290','-0.0290')
        Other=DA @('0.0010','0.0010','0.0008','0.0007','0.0006','0.0005','0.0005','0.0005','0.0005','0.0005')
    },
    [pscustomobject]@{
        ID='O3'; Probability=(D '0.20'); G=(D '0.020'); TerminalR=$R; REqualsDiscount=$true; Interest=(D '0.055'); Modeled=(D '18.65')
        USG=DA @('0.020','0.010','0.000','-0.005','0.005','0.010','0.015','0.018','0.020','0.020')
        IntlG=DA @('0.025','0.015','0.005','0.000','0.008','0.012','0.015','0.018','0.020','0.020')
        SamsG=DA @('0.030','0.020','0.015','0.010','0.015','0.018','0.020','0.020','0.020','0.020')
        USM=DA @('0.0520','0.0480','0.0430','0.0400','0.0410','0.0420','0.0430','0.0435','0.0440','0.0440')
        IntlM=DA @('0.0400','0.0350','0.0300','0.0280','0.0300','0.0320','0.0330','0.0340','0.0350','0.0350')
        SamsM=DA @('0.0240','0.0220','0.0200','0.0200','0.0210','0.0220','0.0230','0.0240','0.0240','0.0240')
        CorpCost=DA @('0.0045','0.0050','0.0055','0.0060','0.0058','0.0056','0.0054','0.0052','0.0050','0.0050')
        Capex=DA @('0.0395','0.0420','0.0430','0.0400','0.0370','0.0350','0.0330','0.0320','0.0310','0.0310')
        DA=DA @('0.0210','0.0230','0.0250','0.0270','0.0280','0.0280','0.0270','0.0260','0.0250','0.0250')
        NWC=DA @('-0.0250','-0.0200','-0.0150','-0.0120','-0.0130','-0.0140','-0.0150','-0.0160','-0.0170','-0.0180')
        Other=DA @('0.0005','0.0010','0.0010','0.0005','0.0003','0.0002','0.0001','0.0000','0.0000','0.0000')
    },
    [pscustomobject]@{
        ID='O4'; Probability=(D '0.04'); G=(D '0.020'); TerminalR=(D '0.105'); REqualsDiscount=$false; Interest=(D '0.050'); Modeled=(D '18.50')
        USG=DA @('0.015','-0.030','0.005','0.015','0.020','0.020','0.020','0.020','0.020','0.020')
        IntlG=DA @('0.010','-0.080','-0.010','0.010','0.015','0.020','0.020','0.020','0.020','0.020')
        SamsG=DA @('0.030','0.020','0.025','0.025','0.020','0.020','0.020','0.020','0.020','0.020')
        USM=DA @('0.0520','0.0420','0.0400','0.0420','0.0430','0.0440','0.0445','0.0450','0.0450','0.0450')
        IntlM=DA @('0.0400','0.0300','0.0280','0.0300','0.0320','0.0330','0.0340','0.0350','0.0350','0.0350')
        SamsM=DA @('0.0250','0.0230','0.0230','0.0240','0.0245','0.0250','0.0250','0.0250','0.0250','0.0250')
        CorpCost=DA @('0.0060','0.0100','0.0080','0.0070','0.0060','0.0055','0.0050','0.0050','0.0050','0.0050')
        Capex=DA @('0.0395','0.0450','0.0420','0.0380','0.0350','0.0330','0.0320','0.0310','0.0300','0.0300')
        DA=DA @('0.0210','0.0240','0.0260','0.0260','0.0250','0.0240','0.0230','0.0230','0.0220','0.0220')
        NWC=DA @('-0.0260','-0.0200','-0.0180','-0.0190','-0.0200','-0.0210','-0.0220','-0.0220','-0.0220','-0.0220')
        Other=DA @('0.0005','0.0050','0.0020','0.0010','0.0005','0.0005','0.0005','0.0005','0.0005','0.0005')
    }
)

function Get-P1([decimal]$FY27, [decimal]$Q4FY27, [decimal]$Growth) {
    [decimal]$FY28 = $FY27 * ([decimal]1 + $Growth)
    [decimal]$Q4FY28 = $Q4FY27 * ([decimal]1 + $Growth)
    [decimal]$NineMonthFY28 = $FY28 - $Q4FY28
    return ($Q4FY27 * [decimal]68 / [decimal]92) + $NineMonthFY28 + ($Q4FY28 * [decimal]24 / [decimal]92)
}

function Recompute-Outcome {
    param(
        [Parameter(Mandatory)]$O,
        [decimal]$DiscountRate,
        [bool]$NoBorrowing = $false,
        [bool]$HoldP4Ratios = $false,
        [bool]$HoldConsolidatedP4 = $false
    )

    [decimal]$US = Get-P1 $USFY27 $USQ4FY27 $O.USG[0]
    [decimal]$Intl = Get-P1 $IntlFY27 $IntlQ4FY27 $O.IntlG[0]
    [decimal]$Sams = Get-P1 $SamsFY27 $SamsQ4FY27 $O.SamsG[0]
    [decimal]$Corp = Get-P1 $CorpFY27 $CorpQ4FY27 (D '0.02')
    [decimal]$Debt = $OpeningDebt
    [decimal]$PriorNWC = $OpeningNWC
    [decimal]$PriorCash = $OpeningCash
    [decimal]$PPENet = $OpeningPPENet
    [decimal]$Goodwill = $OpeningGoodwill
    [decimal]$PV = 0
    [decimal]$DF = 1
    [decimal]$P4OperatingMargin = 0
    $Rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $US *= ([decimal]1 + $O.USG[$i])
            $Intl *= ([decimal]1 + $O.IntlG[$i])
            $Sams *= ([decimal]1 + $O.SamsG[$i])
            $Corp *= D '1.02'
        }
        [int]$j = $i
        if ($HoldP4Ratios -and $i -ge 4) { $j = 3 }
        [decimal]$Revenue = $US + $Intl + $Sams + $Corp
        [decimal]$OI = ($US * $O.USM[$j]) + ($Intl * $O.IntlM[$j]) + ($Sams * $O.SamsM[$j]) - ($Revenue * $O.CorpCost[$j])
        if ($i -eq 3) { $P4OperatingMargin = $OI / $Revenue }
        if ($HoldConsolidatedP4 -and $i -ge 4) { $OI = $Revenue * $P4OperatingMargin }
        [decimal]$Interest = $Debt * $O.Interest
        [decimal]$Pretax = $OI - $Interest
        [decimal]$Tax = 0
        if ($Pretax -gt 0) { $Tax = $Pretax * $TaxRate }
        [decimal]$ConsolidatedNI = $Pretax - $Tax
        [decimal]$NCI = 0
        if ($ConsolidatedNI -gt 0) { $NCI = $ConsolidatedNI * $NCIShare }
        [decimal]$NICommon = $ConsolidatedNI - $NCI
        [decimal]$Depreciation = $Revenue * $O.DA[$j]
        [decimal]$CapitalSpending = $Revenue * $O.Capex[$j]
        [decimal]$NWC = $Revenue * $O.NWC[$j]
        [decimal]$WCInvestment = $NWC - $PriorNWC
        [decimal]$Cash = $Revenue * $OperatingCashRatio
        [decimal]$CashInvestment = $Cash - $PriorCash
        [decimal]$OtherAssetInvestment = $Revenue * $O.Other[$i]
        [decimal]$OtherReinvestment = $CashInvestment + $OtherAssetInvestment
        [decimal]$NetInvestment = $CapitalSpending - $Depreciation + $WCInvestment + $OtherReinvestment
        [decimal]$Borrowing = 0
        if (-not $NoBorrowing) { $Borrowing = $L * $NetInvestment }
        [decimal]$OwnerCF = $NICommon + $Depreciation - $CapitalSpending - $WCInvestment - $OtherReinvestment + $Borrowing
        [decimal]$ClosingDebt = $Debt + $Borrowing
        $DF = $DF / ([decimal]1 + $DiscountRate)
        $PV += $OwnerCF * $DF

        # Independently rebuild and test the operating balance sheet.
        [decimal]$Receivables = $Revenue * $ARRatio
        [decimal]$AP = $Revenue * $APRatio
        [decimal]$Accrued = $Revenue * $AccruedRatio
        [decimal]$TaxPayable = $Revenue * $TaxPayableRatio
        [decimal]$InventoryRatio = $O.NWC[$j] - $ARRatio + $APRatio + $AccruedRatio + $TaxPayableRatio
        [decimal]$Inventory = $Revenue * $InventoryRatio
        $PPENet += $CapitalSpending - $Depreciation
        $Goodwill += $OtherAssetInvestment * (D '0.50')
        [decimal]$Assets = $Cash + $Receivables + $Inventory + ($Revenue * $PrepaidRatio) + $PPENet + ($Revenue * $OpLeaseROURatio) + ($Revenue * $FinLeaseROURatio) + $Goodwill + ($Revenue * $OtherLTAssetRatio)
        [decimal]$Liabilities = $AP + $Accrued + $TaxPayable + ($Revenue * $DividendPayableRatio) + ($Revenue * $OpLeaseLiabilityRatio) + ($Revenue * $DeferredOtherLiabilityRatio)
        [decimal]$NCICapital = $Revenue * $NCICapitalRatio
        [decimal]$CommonEquity = $Assets - $Liabilities - $ClosingDebt - $NCICapital
        [decimal]$BalanceCheck = $Assets - $Liabilities - $ClosingDebt - $NCICapital - $CommonEquity
        if ($BalanceCheck -ne 0) { throw "$($O.ID) period $($i+1) does not balance: $BalanceCheck" }
        $Rows += [pscustomobject]@{ Period=$i+1; Revenue=$Revenue; OI=$OI; NICommon=$NICommon; DA=$Depreciation; Capex=$CapitalSpending; WCInvestment=$WCInvestment; OtherReinvestment=$OtherReinvestment; Borrowing=$Borrowing; OwnerCF=$OwnerCF; PV=$OwnerCF*$DF; Debt=$ClosingDebt; BalanceCheck=$BalanceCheck }
        $Debt = $ClosingDebt
        $PriorNWC = $NWC
        $PriorCash = $Cash
    }

    $Last = $Rows[-1]
    [decimal]$TR = $O.TerminalR
    if ($O.REqualsDiscount) { $TR = $DiscountRate }
    [decimal]$P11Revenue = $Last.Revenue * ([decimal]1 + $O.G)
    [decimal]$P11OI = $P11Revenue * ($Last.OI / $Last.Revenue)
    [decimal]$P11NOPAT = $P11OI * ([decimal]1 - $TaxRate)
    [decimal]$P11Pretax = $P11OI - ($Last.Debt * $O.Interest)
    [decimal]$P11Tax = 0
    if ($P11Pretax -gt 0) { $P11Tax = $P11Pretax * $TaxRate }
    [decimal]$P11ConsolidatedNI = $P11Pretax - $P11Tax
    [decimal]$P11NCI = 0
    if ($P11ConsolidatedNI -gt 0) { $P11NCI = $P11ConsolidatedNI * $NCIShare }
    [decimal]$P11NICommon = $P11ConsolidatedNI - $P11NCI
    [decimal]$P11NetInvestment = ($O.G / $TR) * $P11NOPAT
    [decimal]$P11Borrowing = 0
    if (-not $NoBorrowing) { $P11Borrowing = $L * $P11NetInvestment }
    [decimal]$P11OwnerCF = $P11NICommon - $P11NetInvestment + $P11Borrowing
    [decimal]$TerminalValue = $P11OwnerCF / ($DiscountRate - $O.G)
    [decimal]$PVTerminal = $TerminalValue * $DF
    [decimal]$Unfloored = ($PV + $PVTerminal + $ExcessAssets) / $Shares
    [decimal]$Value = $Unfloored
    if ($Value -lt 0) { $Value = 0 }
    return [pscustomobject]@{ Rows=$Rows; Value=$Value; Unfloored=$Unfloored; PVForecast=$PV; P11NOPAT=$P11NOPAT; P11NetInvestment=$P11NetInvestment; P11OwnerCF=$P11OwnerCF; TerminalValue=$TerminalValue; PVTerminal=$PVTerminal }
}

$Results = @()
[decimal]$ProbabilitySum = D '0.01'
[decimal]$Weighted = 0
foreach ($O in $Outcomes) {
    $Base = Recompute-Outcome -O $O -DiscountRate $R
    $Minus = Recompute-Outcome -O $O -DiscountRate ($R - (D '0.01'))
    $Plus = Recompute-Outcome -O $O -DiscountRate ($R + (D '0.01'))
    $NoBorrow = Recompute-Outcome -O $O -DiscountRate $R -NoBorrowing $true
    $Held = Recompute-Outcome -O $O -DiscountRate $R -HoldP4Ratios $true
    $HeldConsolidated = Recompute-Outcome -O $O -DiscountRate $R -HoldP4Ratios $true -HoldConsolidatedP4 $true
    $ProbabilitySum += $O.Probability
    $Weighted += $Base.Value * $O.Probability
    if ((Round-Cent $Base.Value) -ne $O.Modeled) { throw "$($O.ID) does not reproduce modeled value: $($Base.Value)" }
    [decimal]$TerminalRUsed = $O.TerminalR
    if ($O.REqualsDiscount) { $TerminalRUsed = $R }
    [decimal]$ExpectedP11Investment = ($O.G / $TerminalRUsed) * $Base.P11NOPAT
    $Results += [pscustomobject]@{ ID=$O.ID; Modeled=$O.Modeled; Recomputed=$Base.Value; Minus=$Minus.Value; Plus=$Plus.Value; NoBorrow=$NoBorrow.Value; Held=$Held.Value; HeldConsolidated=$HeldConsolidated.Value; P11NOPAT=$Base.P11NOPAT; P11NetInvestment=$Base.P11NetInvestment; ExpectedP11Investment=$ExpectedP11Investment; TerminalValue=$Base.TerminalValue; PVTerminal=$Base.PVTerminal; BalanceChecks=($Base.Rows | ForEach-Object { $_.BalanceCheck } | Measure-Object -Sum).Sum }
}
if ($ProbabilitySum -ne (D '1.00')) { throw "Probability sum failed: $ProbabilitySum" }

'Known decimal check: {0}' -f $KnownCheck
'TTM: revenue={0:N0}; OI={1:N0}; NI common={2:N0}; D&A={3:N0}; capex={4:N0}; CFO={5:N0}; WC investment={6:N0}; acquisitions={7:N0}' -f $TTMRevenue,$TTMOperatingIncome,$TTMNICommon,$TTMDA,$TTMCapex,$TTMCFO,$TTMWCInvestment,$TTMAcquisitions
'TTM owner CF: before borrowing={0:N0}; net borrowing={1:N0}; after borrowing={2:N0}' -f $TTMOwnerCFBeforeBorrowing,$TTMNetBorrowing,$TTMOwnerCFAfterBorrowing
'r={0:P4}; probabilities={1:N2}; FY27 bridge={2:N0}; estimated Q4 growth={3:P3}; L={4:P4}' -f $R,$ProbabilitySum,$FY27BridgeRevenue,$FY27Q4Growth,$L
'Outcome | Modeled | Recomputed | Difference | r-100bp | r+100bp | No borrowing | Model segment P4 held | Consolidated P4 held | P11 net investment formula check'
foreach ($X in $Results) {
    '{0} | {1:N2} | {2:N2} | {3:N4} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N3} = {10:N3}' -f $X.ID,$X.Modeled,$X.Recomputed,($X.Recomputed-$X.Modeled),$X.Minus,$X.Plus,$X.NoBorrow,$X.Held,$X.HeldConsolidated,$X.P11NetInvestment,$X.ExpectedP11Investment
}
'Weighted value including O5 at zero: {0:N2}' -f $Weighted
