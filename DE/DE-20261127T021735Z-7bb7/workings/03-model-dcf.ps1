# Deere & Company outcome DCF model
# All monetary figures are USD millions except per-share values.
# All calculations use [decimal]. Discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D {
    param([Parameter(Mandatory = $true)][string]$Value)
    return [decimal]::Parse($Value, [System.Globalization.CultureInfo]::InvariantCulture)
}

function DA {
    param([Parameter(Mandatory = $true)][string[]]$Values)
    $result = [decimal[]]::new($Values.Count)
    for ($i = 0; $i -lt $Values.Count; $i++) {
        $result[$i] = D $Values[$i]
    }
    return $result
}

function Fmt {
    param([decimal]$Value, [int]$Places = 1)
    return [decimal]::Round($Value, $Places).ToString("N$Places", [System.Globalization.CultureInfo]::InvariantCulture)
}

# -------------------- Inputs --------------------
$valuationDate = [datetime]'2026-11-26'
$treasury10Y = D '0.0485'
$impliedEquityRiskPremium = D '0.0441'
$discountRate = $treasury10Y + $impliedEquityRiskPremium
$shares = D '270.6'
$taxRate = D '0.24'
$industrialInterestRate = D '0.0425'
$corporateOtherPretaxRatio = D '0.0109'
$otherOperatingExpenseRatio = D '-0.0063'

$minimumOperatingAndUnavailableCash = D '2000'
$equipmentCash = D '5180'
$equipmentMarketableSecurities = D '153'
$excessAssets = $equipmentCash + $equipmentMarketableSecurities - $minimumOperatingAndUnavailableCash

$openingIndustrialDebt = D '9316'
$openingConsolidatedEquity = D '28255'
$openingInvestedCapital = $openingConsolidatedEquity - $excessAssets + $openingIndustrialDebt
$debtShare = $openingIndustrialDebt / $openingInvestedCapital

$openingRevenue = @{
    PPA = D '15682'
    SAT = D '11739'
    CF = D '13871'
    FS = D '5502'
    Other = D '910'
}
$openingFinancialServicesEquity = D '7077'
$openingOperatingCash = $minimumOperatingAndUnavailableCash
$openingCoreNwc = D '-3790'
$openingNetPpe = D '8130'
$openingOtherNetOperatingAssets = $openingInvestedCapital - $openingOperatingCash - $openingCoreNwc - $openingNetPpe - $openingFinancialServicesEquity

# FY2026 derived model ROIC. FY2025 invested capital uses the same $2bn cash reserve.
$fy2025ConsolidatedEquity = D '25956'
$fy2025EquipmentCash = D '6340'
$fy2025EquipmentSecurities = D '217'
$fy2025IndustrialDebt = D '9171'
$fy2025ExcessAssets = $fy2025EquipmentCash + $fy2025EquipmentSecurities - $minimumOperatingAndUnavailableCash
$fy2025InvestedCapital = $fy2025ConsolidatedEquity - $fy2025ExcessAssets + $fy2025IndustrialDebt
$fy2026SegmentOperatingProfit = D '6151'
$fy2026ReconcilingItems = D '293'
$fy2026EquipmentInterest = D '388'
$fy2026ExcessCashIncomeProxy = $excessAssets * $treasury10Y
$fy2026OperatingPretax = $fy2026SegmentOperatingProfit + $fy2026ReconcilingItems + $fy2026EquipmentInterest - $fy2026ExcessCashIncomeProxy
$fy2026Nopat = $fy2026OperatingPretax * ((D '1') - $taxRate)
$averageInvestedCapital = ($fy2025InvestedCapital + $openingInvestedCapital) / (D '2')
$fy2026DerivedRoic = $fy2026Nopat / $averageInvestedCapital

# O5 severe-restructuring recovery inputs from the consolidated columns of the
# latest balance sheet, including every reported consolidation elimination.
$o5Assets = @{
    CashAndSecurities = D '8535'
    ReceivablesAndFinanceAssets = D '59317'
    OperatingLeaseAssets = D '7517'
    Inventory = D '7566'
    PropertyPlantEquipment = D '8162'
    GoodwillAndIntangibles = D '5282'
    RetirementAssets = D '3438'
    DeferredTaxAssets = D '2441'
    OtherAssets = D '3310'
}
$o5RecoveryRates = @{
    CashAndSecurities = D '1.00'
    ReceivablesAndFinanceAssets = D '0.70'
    OperatingLeaseAssets = D '0.50'
    Inventory = D '0.40'
    PropertyPlantEquipment = D '0.35'
    GoodwillAndIntangibles = D '0.00'
    RetirementAssets = D '0.00'
    DeferredTaxAssets = D '0.00'
    OtherAssets = D '0.10'
}
$o5LiabilityClaims = D '77313'
$o5RecoveredAssets = D '0'
foreach ($assetName in $o5Assets.Keys) {
    $o5RecoveredAssets = $o5RecoveredAssets + ($o5Assets[$assetName] * $o5RecoveryRates[$assetName])
}
$o5UnflooredEquityValue = $o5RecoveredAssets - $o5LiabilityClaims
$o5UnflooredPerShare = $o5UnflooredEquityValue / $shares
if ($o5UnflooredPerShare -lt (D '0')) {
    $o5FlooredPerShare = D '0'
}
else {
    $o5FlooredPerShare = $o5UnflooredPerShare
}

$scenarios = @(
    @{
        ID = 'O1'; Name = 'Platform leadership'; Probability = D '0.25'; G = D '0.030'; R = D '0.140'; PreFade = 5
        PPA_Growth = DA @('0.12','0.08','0.06','0.05','0.05','0.045','0.040','0.038','0.035','0.032')
        SAT_Growth = DA @('0.02','0.04','0.045','0.045','0.040','0.038','0.035','0.033','0.031','0.030')
        CF_Growth = DA @('0.07','0.06','0.055','0.050','0.045','0.040','0.038','0.035','0.032','0.030')
        FS_Growth = DA @('0.03','0.05','0.045','0.040','0.040','0.035','0.033','0.032','0.031','0.030')
        Other_Growth = DA @('0.03','0.04','0.04','0.035','0.035','0.033','0.032','0.031','0.030','0.030')
        PPA_Margin = DA @('0.138','0.150','0.160','0.168','0.173','0.177','0.180','0.182','0.183','0.185')
        SAT_Margin = DA @('0.133','0.140','0.145','0.150','0.153','0.155','0.157','0.158','0.159','0.160')
        CF_Margin = DA @('0.108','0.115','0.120','0.125','0.128','0.130','0.132','0.133','0.134','0.135')
        FS_Margin = DA @('0.208','0.210','0.212','0.215','0.217','0.220','0.222','0.223','0.224','0.225')
        RAndD_Ratio = DA @('0.057','0.056','0.055','0.054','0.053','0.052','0.0515','0.051','0.0505','0.050')
        Sga_Ratio = DA @('0.090','0.087','0.084','0.082','0.080','0.079','0.0785','0.078','0.0775','0.077')
        Capex_Ratio = DA @('0.035','0.038','0.040','0.040','0.038','0.036','0.035','0.034','0.033','0.032')
        DAndA_Ratio = DA @('0.032','0.0315','0.031','0.031','0.031','0.031','0.031','0.0305','0.030','0.030')
        WcInvestment_Ratio = DA @('0.010','0.008','0.007','0.006','0.005','0.005','0.0045','0.004','0.004','0.004')
        Acquisition = DA @('350','300','250','200','200','150','150','150','150','150')
        FsEquityToRevenue = DA @('1.27','1.25','1.23','1.21','1.20','1.19','1.18','1.17','1.16','1.15')
        BorrowingFactor = DA @('1','1','1','1','1','1','1','1','1','1')
    },
    @{
        ID = 'O2'; Name = 'Cyclical incumbent'; Probability = D '0.50'; G = D '0.025'; R = D '0.120'; PreFade = 5
        PPA_Growth = DA @('0.10','0.08','0.05','0.03','0.025','0.025','0.025','0.025','0.025','0.025')
        SAT_Growth = DA @('0.00','0.02','0.03','0.03','0.028','0.027','0.026','0.025','0.025','0.025')
        CF_Growth = DA @('0.05','0.04','0.035','0.03','0.028','0.027','0.026','0.025','0.025','0.025')
        FS_Growth = DA @('0.02','0.03','0.03','0.028','0.027','0.026','0.025','0.025','0.025','0.025')
        Other_Growth = DA @('0.02','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025')
        PPA_Margin = DA @('0.135','0.145','0.152','0.155','0.155','0.155','0.155','0.155','0.155','0.155')
        SAT_Margin = DA @('0.130','0.135','0.140','0.142','0.142','0.142','0.142','0.142','0.142','0.142')
        CF_Margin = DA @('0.105','0.110','0.115','0.117','0.117','0.117','0.117','0.117','0.117','0.117')
        FS_Margin = DA @('0.205','0.207','0.210','0.210','0.210','0.210','0.210','0.210','0.210','0.210')
        RAndD_Ratio = DA @('0.057','0.056','0.055','0.054','0.0535','0.053','0.0525','0.052','0.052','0.052')
        Sga_Ratio = DA @('0.090','0.087','0.085','0.083','0.082','0.081','0.080','0.080','0.080','0.080')
        Capex_Ratio = DA @('0.032','0.034','0.035','0.034','0.033','0.032','0.031','0.030','0.030','0.030')
        DAndA_Ratio = DA @('0.0325','0.032','0.0315','0.031','0.0305','0.030','0.030','0.030','0.030','0.030')
        WcInvestment_Ratio = DA @('0.009','0.007','0.006','0.005','0.004','0.004','0.0035','0.003','0.003','0.003')
        Acquisition = DA @('150','125','100','100','100','100','100','100','100','100')
        FsEquityToRevenue = DA @('1.286','1.286','1.286','1.286','1.286','1.286','1.286','1.286','1.286','1.286')
        BorrowingFactor = DA @('1','1','1','1','1','1','1','1','1','1')
    },
    @{
        ID = 'O3'; Name = 'Open-stack erosion'; Probability = D '0.15'; G = D '0.015'; R = D '0.105'; PreFade = 5
        PPA_Growth = DA @('0.06','0.03','0.01','0.00','-0.01','0.00','0.01','0.015','0.015','0.015')
        SAT_Growth = DA @('-0.01','0.00','0.01','0.01','0.01','0.012','0.013','0.014','0.015','0.015')
        CF_Growth = DA @('0.04','0.03','0.02','0.02','0.018','0.017','0.016','0.015','0.015','0.015')
        FS_Growth = DA @('0.00','0.01','0.01','0.01','0.01','0.01','0.012','0.013','0.015','0.015')
        Other_Growth = DA @('0.00','0.01','0.01','0.01','0.01','0.012','0.013','0.014','0.015','0.015')
        PPA_Margin = DA @('0.126','0.125','0.120','0.115','0.110','0.108','0.107','0.106','0.105','0.105')
        SAT_Margin = DA @('0.125','0.123','0.120','0.118','0.115','0.115','0.115','0.115','0.115','0.115')
        CF_Margin = DA @('0.100','0.098','0.095','0.092','0.090','0.090','0.090','0.090','0.090','0.090')
        FS_Margin = DA @('0.195','0.190','0.185','0.180','0.180','0.180','0.180','0.180','0.180','0.180')
        RAndD_Ratio = DA @('0.059','0.059','0.059','0.059','0.059','0.059','0.0585','0.058','0.058','0.058')
        Sga_Ratio = DA @('0.095','0.095','0.094','0.093','0.092','0.091','0.090','0.090','0.090','0.090')
        Capex_Ratio = DA @('0.034','0.035','0.035','0.034','0.033','0.032','0.030','0.029','0.028','0.028')
        DAndA_Ratio = DA @('0.0325','0.032','0.0315','0.031','0.0305','0.030','0.030','0.0295','0.029','0.028')
        WcInvestment_Ratio = DA @('0.012','0.010','0.008','0.008','0.007','0.007','0.006','0.005','0.005','0.005')
        Acquisition = DA @('250','200','150','100','100','100','100','100','100','100')
        FsEquityToRevenue = DA @('1.30','1.31','1.32','1.33','1.34','1.35','1.35','1.35','1.35','1.35')
        BorrowingFactor = DA @('1','1','1','1','1','1','1','1','1','1')
    },
    @{
        ID = 'O4'; Name = 'Finance retrenchment'; Probability = D '0.08'; G = D '0.020'; R = D '0.100'; PreFade = 6
        PPA_Growth = DA @('-0.05','-0.12','-0.05','0.05','0.08','0.06','0.04','0.03','0.025','0.020')
        SAT_Growth = DA @('-0.08','-0.10','-0.03','0.04','0.06','0.05','0.035','0.028','0.023','0.020')
        CF_Growth = DA @('-0.10','-0.12','-0.04','0.05','0.07','0.05','0.035','0.028','0.023','0.020')
        FS_Growth = DA @('-0.08','-0.15','-0.08','0.02','0.05','0.04','0.03','0.025','0.020','0.020')
        Other_Growth = DA @('-0.08','-0.10','-0.05','0.02','0.04','0.03','0.025','0.020','0.020','0.020')
        PPA_Margin = DA @('0.080','0.050','0.060','0.080','0.100','0.110','0.115','0.120','0.122','0.125')
        SAT_Margin = DA @('0.090','0.060','0.070','0.090','0.110','0.120','0.125','0.128','0.130','0.130')
        CF_Margin = DA @('0.070','0.040','0.050','0.070','0.090','0.100','0.105','0.108','0.110','0.110')
        FS_Margin = DA @('0.120','0.050','0.080','0.120','0.150','0.170','0.180','0.185','0.190','0.190')
        RAndD_Ratio = DA @('0.060','0.065','0.070','0.065','0.060','0.058','0.056','0.055','0.055','0.055')
        Sga_Ratio = DA @('0.105','0.120','0.115','0.105','0.095','0.090','0.087','0.085','0.085','0.085')
        Capex_Ratio = DA @('0.022','0.018','0.017','0.020','0.025','0.028','0.028','0.028','0.028','0.028')
        DAndA_Ratio = DA @('0.033','0.034','0.033','0.031','0.029','0.028','0.028','0.028','0.028','0.028')
        WcInvestment_Ratio = DA @('-0.010','-0.015','-0.008','0.005','0.008','0.007','0.005','0.004','0.003','0.003')
        Acquisition = DA @('0','0','0','50','50','50','75','75','75','75')
        # Retain rather than release Financial Services equity through the stress years;
        # capital intensity then normalizes only as the balance sheet is repaired.
        FsEquityToRevenue = DA @('1.50','1.765','1.92','1.80','1.65','1.55','1.50','1.45','1.40','1.35')
        BorrowingFactor = DA @('0','0','0','0.5','0.5','1','1','1','1','1')
    }
)

function Invoke-Model {
    param(
        [Parameter(Mandatory = $true)][hashtable]$Scenario,
        [switch]$NoBorrowing,
        [switch]$HoldRatios
    )

    $revenue = @{
        PPA = $openingRevenue.PPA
        SAT = $openingRevenue.SAT
        CF = $openingRevenue.CF
        FS = $openingRevenue.FS
        Other = $openingRevenue.Other
    }
    $debt = $openingIndustrialDebt
    $investedCapital = $openingInvestedCapital
    $nwc = $openingCoreNwc
    $netPpe = $openingNetPpe
    $otherNetOperatingAssets = $openingOtherNetOperatingAssets
    $fsEquity = $openingFinancialServicesEquity
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $revenue.PPA = $revenue.PPA * ((D '1') + $Scenario.PPA_Growth[$i])
        $revenue.SAT = $revenue.SAT * ((D '1') + $Scenario.SAT_Growth[$i])
        $revenue.CF = $revenue.CF * ((D '1') + $Scenario.CF_Growth[$i])
        $revenue.FS = $revenue.FS * ((D '1') + $Scenario.FS_Growth[$i])
        $revenue.Other = $revenue.Other * ((D '1') + $Scenario.Other_Growth[$i])

        $ratioIndex = $i
        if ($HoldRatios -and $i -ge $Scenario.PreFade) {
            $ratioIndex = $Scenario.PreFade - 1
        }

        $ppaMargin = $Scenario.PPA_Margin[$ratioIndex]
        $satMargin = $Scenario.SAT_Margin[$ratioIndex]
        $cfMargin = $Scenario.CF_Margin[$ratioIndex]
        $fsMargin = $Scenario.FS_Margin[$ratioIndex]
        $rAndDRatio = $Scenario.RAndD_Ratio[$ratioIndex]
        $sgaRatio = $Scenario.Sga_Ratio[$ratioIndex]
        $capexRatio = $Scenario.Capex_Ratio[$ratioIndex]
        $dAndARatio = $Scenario.DAndA_Ratio[$ratioIndex]
        $wcRatio = $Scenario.WcInvestment_Ratio[$ratioIndex]

        $equipmentRevenue = $revenue.PPA + $revenue.SAT + $revenue.CF
        $totalRevenue = $equipmentRevenue + $revenue.FS + $revenue.Other
        $ppaOperatingProfit = $revenue.PPA * $ppaMargin
        $satOperatingProfit = $revenue.SAT * $satMargin
        $cfOperatingProfit = $revenue.CF * $cfMargin
        $fsOperatingProfit = $revenue.FS * $fsMargin
        $segmentOperatingProfit = $ppaOperatingProfit + $satOperatingProfit + $cfOperatingProfit + $fsOperatingProfit
        $equipmentOperatingProfit = $ppaOperatingProfit + $satOperatingProfit + $cfOperatingProfit
        $equipmentOperatingMargin = $equipmentOperatingProfit / $equipmentRevenue
        $grossMargin = $equipmentOperatingMargin + $rAndDRatio + $sgaRatio + $otherOperatingExpenseRatio

        $otherPretaxBeforeInterest = $totalRevenue * $corporateOtherPretaxRatio
        $interestExpense = $debt * $industrialInterestRate
        $pretaxIncome = $segmentOperatingProfit + $otherPretaxBeforeInterest - $interestExpense
        if ($pretaxIncome -gt (D '0')) {
            $tax = $pretaxIncome * $taxRate
        }
        else {
            $tax = D '0'
        }
        $netIncome = $pretaxIncome - $tax

        $dAndA = $equipmentRevenue * $dAndARatio
        $capex = $equipmentRevenue * $capexRatio
        $wcInvestment = $equipmentRevenue * $wcRatio
        $acquisition = $Scenario.Acquisition[$i]
        $requiredFsEquity = $revenue.FS * $Scenario.FsEquityToRevenue[$i]
        $fsEquityInvestment = $requiredFsEquity - $fsEquity
        $otherReinvestment = $acquisition + $fsEquityInvestment
        $netInvestment = $capex - $dAndA + $wcInvestment + $otherReinvestment

        if ($NoBorrowing) {
            $netBorrowing = D '0'
        }
        else {
            $netBorrowing = $Scenario.BorrowingFactor[$i] * $debtShare * $netInvestment
        }
        $ownerCashFlow = $netIncome - $netInvestment + $netBorrowing

        $nwc = $nwc + $wcInvestment
        $netPpe = $netPpe + $capex - $dAndA
        $otherNetOperatingAssets = $otherNetOperatingAssets + $acquisition
        $fsEquity = $requiredFsEquity
        $endingInvestedCapital = $openingOperatingCash + $nwc + $netPpe + $otherNetOperatingAssets + $fsEquity
        $rollCheck = $endingInvestedCapital - ($investedCapital + $netInvestment)
        $debt = $debt + $netBorrowing
        $operatingEquity = $endingInvestedCapital - $debt

        $rows += [pscustomobject]@{
            Period = $i + 1
            Date = $valuationDate.AddYears($i + 1).ToString('yyyy-MM-dd')
            PPARevenue = $revenue.PPA
            SATRevenue = $revenue.SAT
            CFRevenue = $revenue.CF
            FSRevenue = $revenue.FS
            OtherRevenue = $revenue.Other
            TotalRevenue = $totalRevenue
            PPAMargin = $ppaMargin
            SATMargin = $satMargin
            CFMargin = $cfMargin
            FSMargin = $fsMargin
            EquipmentGrossMargin = $grossMargin
            EquipmentOperatingMargin = $equipmentOperatingMargin
            TotalOperatingMargin = $segmentOperatingProfit / $totalRevenue
            SegmentOperatingProfit = $segmentOperatingProfit
            OtherPretaxBeforeInterest = $otherPretaxBeforeInterest
            InterestExpense = $interestExpense
            PretaxIncome = $pretaxIncome
            Tax = $tax
            NetIncome = $netIncome
            DAndA = $dAndA
            Capex = $capex
            WorkingCapitalInvestment = $wcInvestment
            Acquisition = $acquisition
            FSEquityInvestment = $fsEquityInvestment
            OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCashFlow = $ownerCashFlow
            EndingInvestedCapital = $endingInvestedCapital
            EndingDebt = $debt
            EndingOperatingEquity = $operatingEquity
            RollCheck = $rollCheck
            RAndDRatio = $rAndDRatio
            SgaRatio = $sgaRatio
            CapexRatio = $capexRatio
            DAndARatio = $dAndARatio
            WcRatio = $wcRatio
        }
        $investedCapital = $endingInvestedCapital
    }

    $last = $rows[-1]
    $period11PPARevenue = $last.PPARevenue * ((D '1') + $Scenario.G)
    $period11SATRevenue = $last.SATRevenue * ((D '1') + $Scenario.G)
    $period11CFRevenue = $last.CFRevenue * ((D '1') + $Scenario.G)
    $period11FSRevenue = $last.FSRevenue * ((D '1') + $Scenario.G)
    $period11OtherRevenue = $last.OtherRevenue * ((D '1') + $Scenario.G)
    $period11TotalRevenue = $period11PPARevenue + $period11SATRevenue + $period11CFRevenue + $period11FSRevenue + $period11OtherRevenue
    $period11SegmentOperatingProfit = ($period11PPARevenue * $last.PPAMargin) + ($period11SATRevenue * $last.SATMargin) + ($period11CFRevenue * $last.CFMargin) + ($period11FSRevenue * $last.FSMargin)
    $period11OtherPretax = $period11TotalRevenue * $corporateOtherPretaxRatio
    $period11Interest = $last.EndingDebt * $industrialInterestRate
    $period11Pretax = $period11SegmentOperatingProfit + $period11OtherPretax - $period11Interest
    if ($period11Pretax -gt (D '0')) {
        $period11Tax = $period11Pretax * $taxRate
    }
    else {
        $period11Tax = D '0'
    }
    $period11NetIncome = $period11Pretax - $period11Tax
    $period11Nopat = ($period11SegmentOperatingProfit + $period11OtherPretax) * ((D '1') - $taxRate)
    $period11ReinvestmentShare = $Scenario.G / $Scenario.R
    $period11NetInvestment = $period11ReinvestmentShare * $period11Nopat
    if ($NoBorrowing) {
        $period11NetBorrowing = D '0'
    }
    else {
        $period11NetBorrowing = $debtShare * $period11NetInvestment
    }
    $period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing

    return [pscustomobject]@{
        Scenario = $Scenario
        Rows = $rows
        Period11Revenue = $period11TotalRevenue
        Period11Nopat = $period11Nopat
        Period11NetIncome = $period11NetIncome
        Period11ReinvestmentShare = $period11ReinvestmentShare
        Period11NetInvestment = $period11NetInvestment
        Period11NetBorrowing = $period11NetBorrowing
        Period11OwnerCashFlow = $period11OwnerCashFlow
    }
}

function Get-Valuation {
    param(
        [Parameter(Mandatory = $true)]$Model,
        [Parameter(Mandatory = $true)][decimal]$Rate
    )
    $discountAccumulator = D '1'
    $pvExplicit = D '0'
    foreach ($row in $Model.Rows) {
        $discountAccumulator = $discountAccumulator * ((D '1') + $Rate)
        $pvExplicit = $pvExplicit + ($row.OwnerCashFlow / $discountAccumulator)
    }
    $terminalValue = $Model.Period11OwnerCashFlow / ($Rate - $Model.Scenario.G)
    $pvTerminal = $terminalValue / $discountAccumulator
    $equityValueUnfloored = $pvExplicit + $pvTerminal + $excessAssets
    $perShareUnfloored = $equityValueUnfloored / $shares
    if ($perShareUnfloored -lt (D '0')) {
        $perShareFloored = D '0'
    }
    else {
        $perShareFloored = $perShareUnfloored
    }
    return [pscustomobject]@{
        PVExplicit = $pvExplicit
        TerminalValue = $terminalValue
        PVTerminal = $pvTerminal
        EquityValueUnfloored = $equityValueUnfloored
        PerShareUnfloored = $perShareUnfloored
        PerShareFloored = $perShareFloored
    }
}

# Sanity check required by the stage: $100 received in one year at 10% equals $90.9091 PV.
$knownCalculation = (D '100') / ((D '1') + (D '0.10'))
$knownDifference = $knownCalculation - (D '90.90909090909090909090909091')
if ($knownDifference -lt (D '0')) {
    $knownDifference = -$knownDifference
}
if ($knownDifference -gt (D '0.00000000000000000000000001')) {
    throw 'Known discount calculation failed.'
}

$results = @()
foreach ($scenario in $scenarios) {
    $baseModel = Invoke-Model -Scenario $scenario
    $baseValuation = Get-Valuation -Model $baseModel -Rate $discountRate
    $minusValuation = Get-Valuation -Model $baseModel -Rate ($discountRate - (D '0.01'))
    $plusValuation = Get-Valuation -Model $baseModel -Rate ($discountRate + (D '0.01'))
    $noBorrowingModel = Invoke-Model -Scenario $scenario -NoBorrowing
    $noBorrowingValuation = Get-Valuation -Model $noBorrowingModel -Rate $discountRate
    $heldRatiosModel = Invoke-Model -Scenario $scenario -HoldRatios
    $heldRatiosValuation = Get-Valuation -Model $heldRatiosModel -Rate $discountRate
    $results += [pscustomobject]@{
        Scenario = $scenario
        Model = $baseModel
        Valuation = $baseValuation
        MinusValuation = $minusValuation
        PlusValuation = $plusValuation
        NoBorrowingValuation = $noBorrowingValuation
        HeldRatiosValuation = $heldRatiosValuation
    }
}

Write-Output "KNOWN|PV100_10pct_1yr=$(Fmt $knownCalculation 4)"
Write-Output "CONSTANTS|r=$(Fmt ($discountRate * (D '100')) 2)%|Treasury=$(Fmt ($treasury10Y * (D '100')) 2)%|ERP=$(Fmt ($impliedEquityRiskPremium * (D '100')) 2)%|shares=$(Fmt $shares 1)|excessAssets=$(Fmt $excessAssets 1)|openingIC=$(Fmt $openingInvestedCapital 1)|L=$(Fmt ($debtShare * (D '100')) 4)%|FY26ROIC=$(Fmt ($fy2026DerivedRoic * (D '100')) 2)%"
Write-Output "OPENING_BS|cash=$(Fmt $openingOperatingCash 1)|coreNWC=$(Fmt $openingCoreNwc 1)|netPPE=$(Fmt $openingNetPpe 1)|otherNetOperatingAssets=$(Fmt $openingOtherNetOperatingAssets 1)|FSOperatingEquity=$(Fmt $openingFinancialServicesEquity 1)|investedCapital=$(Fmt $openingInvestedCapital 1)|industrialDebt=$(Fmt $openingIndustrialDebt 1)|operatingEquity=$(Fmt ($openingInvestedCapital - $openingIndustrialDebt) 1)"

foreach ($result in $results) {
    $s = $result.Scenario
    $v = $result.Valuation
    Write-Output "OUTCOME|$($s.ID)|$($s.Name)|prob=$(Fmt ($s.Probability * (D '100')) 0)%|g=$(Fmt ($s.G * (D '100')) 2)%|R=$(Fmt ($s.R * (D '100')) 2)%|reinvestShare=$(Fmt (($s.G / $s.R) * (D '100')) 2)%|PVexplicit=$(Fmt $v.PVExplicit 1)|TV=$(Fmt $v.TerminalValue 1)|PVterminal=$(Fmt $v.PVTerminal 1)|equity=$(Fmt $v.EquityValueUnfloored 1)|unflooredPS=$(Fmt $v.PerShareUnfloored 2)|flooredPS=$(Fmt $v.PerShareFloored 2)"
    Write-Output "SEGMENTS|ID|P|Date|PPA rev/margin|SAT rev/margin|CF rev/margin|FS rev/margin|Total rev|Eq gross margin|Total op margin"
    foreach ($row in $result.Model.Rows) {
        Write-Output "SEGMENTS|$($s.ID)|$($row.Period)|$($row.Date)|$(Fmt $row.PPARevenue 1)/$(Fmt ($row.PPAMargin*(D '100')) 1)%|$(Fmt $row.SATRevenue 1)/$(Fmt ($row.SATMargin*(D '100')) 1)%|$(Fmt $row.CFRevenue 1)/$(Fmt ($row.CFMargin*(D '100')) 1)%|$(Fmt $row.FSRevenue 1)/$(Fmt ($row.FSMargin*(D '100')) 1)%|$(Fmt $row.TotalRevenue 1)|$(Fmt ($row.EquipmentGrossMargin*(D '100')) 1)%|$(Fmt ($row.TotalOperatingMargin*(D '100')) 1)%"
    }
    Write-Output "CASHFLOW|ID|P|Segment OP|Other pre-interest|Interest|Pretax|Tax|Net income|D&A|Capex|WC inv|Other reinv|Net borrowing|Owner CF"
    foreach ($row in $result.Model.Rows) {
        Write-Output "CASHFLOW|$($s.ID)|$($row.Period)|$(Fmt $row.SegmentOperatingProfit 1)|$(Fmt $row.OtherPretaxBeforeInterest 1)|$(Fmt $row.InterestExpense 1)|$(Fmt $row.PretaxIncome 1)|$(Fmt $row.Tax 1)|$(Fmt $row.NetIncome 1)|$(Fmt $row.DAndA 1)|$(Fmt $row.Capex 1)|$(Fmt $row.WorkingCapitalInvestment 1)|$(Fmt $row.OtherReinvestment 1)|$(Fmt $row.NetBorrowing 1)|$(Fmt $row.OwnerCashFlow 1)"
    }
    Write-Output "BALANCE|ID|P|Invested capital|Industrial debt|Operating equity|IC roll check"
    foreach ($row in $result.Model.Rows) {
        Write-Output "BALANCE|$($s.ID)|$($row.Period)|$(Fmt $row.EndingInvestedCapital 1)|$(Fmt $row.EndingDebt 1)|$(Fmt $row.EndingOperatingEquity 1)|$(Fmt $row.RollCheck 6)"
    }
    Write-Output "TERMINAL|$($s.ID)|P11Revenue=$(Fmt $result.Model.Period11Revenue 1)|P11NOPAT=$(Fmt $result.Model.Period11Nopat 1)|P11NI=$(Fmt $result.Model.Period11NetIncome 1)|P11NetInvestment=$(Fmt $result.Model.Period11NetInvestment 1)|P11NetBorrowing=$(Fmt $result.Model.Period11NetBorrowing 1)|P11OwnerCF=$(Fmt $result.Model.Period11OwnerCashFlow 1)"
    Write-Output "SENSITIVITY|$($s.ID)|minus100bp=$(Fmt $result.MinusValuation.PerShareFloored 2)|plus100bp=$(Fmt $result.PlusValuation.PerShareFloored 2)|noBorrowing=$(Fmt $result.NoBorrowingValuation.PerShareFloored 2)|heldRatios=$(Fmt $result.HeldRatiosValuation.PerShareFloored 2)"
}

Write-Output "O5|Severe restructuring|probability=2%|recoveredAssets=$(Fmt $o5RecoveredAssets 1)|liabilityClaims=$(Fmt $o5LiabilityClaims 1)|unflooredEquity=$(Fmt $o5UnflooredEquityValue 1)|unflooredPS=$(Fmt $o5UnflooredPerShare 2)|flooredPS=$(Fmt $o5FlooredPerShare 2)"
foreach ($assetName in ($o5Assets.Keys | Sort-Object)) {
    Write-Output "O5ASSET|$assetName|book=$(Fmt $o5Assets[$assetName] 1)|recoveryRate=$(Fmt ($o5RecoveryRates[$assetName] * (D '100')) 0)%|recovered=$(Fmt ($o5Assets[$assetName] * $o5RecoveryRates[$assetName]) 1)"
}

$weightedValue = D '0'
foreach ($result in $results) {
    $weightedValue = $weightedValue + ($result.Scenario.Probability * $result.Valuation.PerShareFloored)
}
$weightedValue = $weightedValue + ((D '0.02') * $o5FlooredPerShare)
Write-Output "WEIGHTED|goingConcernProbability=98%|O5Probability=2%|O5Recovery=$(Fmt $o5FlooredPerShare 2)|probabilityWeightedPerShare=$(Fmt $weightedValue 2)"
