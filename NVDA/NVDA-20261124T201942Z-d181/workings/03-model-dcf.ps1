# NVIDIA outcome DCF / FCFE model
# All monetary inputs and outputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal-arithmetic sanity check.
[decimal]$knownPrincipal = 100
[decimal]$knownRate = 0.10
[decimal]$knownDiscountFactor = [decimal]1 / ([decimal]1 + $knownRate)
[decimal]$knownPresentValue = $knownPrincipal * $knownDiscountFactor
if ([decimal]::Round($knownPresentValue, 6) -ne [decimal]90.909091) {
    throw 'Decimal arithmetic sanity check failed.'
}
Write-Output ("Known check: 100 / 1.10 = {0:N6}" -f $knownPresentValue)

# Common valuation inputs.
[datetime]$valuationDate = [datetime]'2026-11-24'
[decimal]$treasuryYield = 0.0491
[decimal]$equityRiskPremium = 0.0441
[decimal]$baseDiscountRate = $treasuryYield + $equityRiskPremium
[decimal]$terminalGrowth = 0.0350
[decimal]$dilutedShares = 24186
[decimal]$debtCost = 0.0500
[decimal]$openingDebt = 32371
[decimal]$minimumOperatingCash = 15000

# Latest balance sheet at October 25, 2026.
[decimal]$cash = 29089
[decimal]$marketableDebtSecurities = 24423
[decimal]$marketableEquitySecurities = 44219
[decimal]$longTermPublicEquitySecurities = 4669
[decimal]$nonMarketableSecurities = 65528
[decimal]$grossFinancialAssets = $cash + $marketableDebtSecurities + $marketableEquitySecurities + $longTermPublicEquitySecurities + $nonMarketableSecurities
[decimal]$excessAssetPool = $grossFinancialAssets - $minimumOperatingCash
[decimal]$safeExcessAssets = $cash + $marketableDebtSecurities - $minimumOperatingCash
[decimal]$riskyInvestmentAssets = $marketableEquitySecurities + $longTermPublicEquitySecurities + $nonMarketableSecurities

[decimal]$openingAccountsReceivable = 81033
[decimal]$openingInventory = 39724
[decimal]$openingOtherCurrentOperatingAssets = 3506
[decimal]$openingCurrentOperatingLiabilities = 21074 + 33287
[decimal]$openingWorkingCapital = $openingAccountsReceivable + $openingInventory + $openingOtherCurrentOperatingAssets - $openingCurrentOperatingLiabilities

[decimal]$openingPpe = 19227
[decimal]$openingLeaseAssets = 6383
[decimal]$openingGoodwill = 26451
[decimal]$openingIntangibles = 4056
[decimal]$openingDeferredTaxAssets = 11383
[decimal]$openingOtherAssets = 17166 - $longTermPublicEquitySecurities
[decimal]$openingLongLivedOperatingAssets = $openingPpe + $openingLeaseAssets + $openingGoodwill + $openingIntangibles + $openingDeferredTaxAssets + $openingOtherAssets
[decimal]$openingLongTermOperatingLiabilities = 5777 + 13013
[decimal]$openingOperatingAssets = $minimumOperatingCash + $openingAccountsReceivable + $openingInventory + $openingOtherCurrentOperatingAssets + $openingLongLivedOperatingAssets
[decimal]$openingOperatingLiabilities = $openingCurrentOperatingLiabilities + $openingLongTermOperatingLiabilities
[decimal]$openingInvestedCapital = $openingOperatingAssets - $openingOperatingLiabilities
[decimal]$debtShare = $openingDebt / $openingInvestedCapital

# TTM endpoint ROIC, using normalized operating income and the FY2027 guided tax midpoint.
[decimal]$ttmOperatingIncome = 239090
[decimal]$ttmNormalizedTaxRate = 0.17
[decimal]$ttmNopat = $ttmOperatingIncome * ([decimal]1 - $ttmNormalizedTaxRate)
[decimal]$ttmEndpointRoic = $ttmNopat / $openingInvestedCapital

# Primary-source peer checks used for period-10 persistence benchmarks.
[decimal]$amdQ3DataCenterOperatingMargin = [decimal]2882 / [decimal]8546
[decimal]$amdQ3ConsolidatedOperatingMargin = [decimal]2832 / [decimal]13377

# Q4 FY2027 bridge. Guidance is for a 14-week quarter; four weeks have elapsed
# between the October 25 balance-sheet date and the November 24 valuation date.
[decimal]$q4Guidance = 130000
[decimal]$q4ComputeGuidance = 120000
[decimal]$q4GraphicsGuidance = 10000
[decimal]$q4Weeks = 14
[decimal]$weeksElapsed = 4
[decimal]$q4RemainingCompute = $q4ComputeGuidance * (($q4Weeks - $weeksElapsed) / $q4Weeks)
[decimal]$q4RemainingGraphics = $q4GraphicsGuidance * (($q4Weeks - $weeksElapsed) / $q4Weeks)

function D([string]$value) {
    return [decimal]::Parse($value, [System.Globalization.CultureInfo]::InvariantCulture)
}

function DA([string[]]$values) {
    [decimal[]]$result = @()
    foreach ($value in $values) {
        $result += (D $value)
    }
    return ,$result
}

$commonTaxRates = DA @('0.17','0.18','0.19','0.20','0.21','0.21','0.21','0.21','0.21','0.21')

$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Platform standard'; Probability=(D '0.35')
        P1Compute=(D '515000'); P1Graphics=(D '45000')
        ComputeGrowth=(DA @('0','0.20','0.16','0.13','0.10','0.08','0.07','0.06','0.05','0.045'))
        GraphicsGrowth=(DA @('0','0.08','0.07','0.06','0.05','0.045','0.04','0.04','0.035','0.035'))
        GrossMargin=(DA @('0.72','0.70','0.68','0.66','0.65','0.64','0.63','0.62','0.61','0.60'))
        OperatingMargin=(DA @('0.62','0.60','0.58','0.56','0.54','0.52','0.50','0.48','0.46','0.45'))
        SbcRatio=(DA @('0.020','0.020','0.019','0.019','0.018','0.018','0.017','0.017','0.016','0.015'))
        CapexRatio=(DA @('0.035','0.035','0.034','0.033','0.032','0.031','0.030','0.030','0.030','0.030'))
        DaRatio=(DA @('0.013','0.014','0.015','0.016','0.017','0.018','0.019','0.020','0.020','0.020'))
        NwcRatio=(DA @('0.180','0.175','0.170','0.165','0.160','0.155','0.150','0.145','0.135','0.130'))
        ArRatio=(DA @('0.180','0.175','0.170','0.165','0.160','0.155','0.150','0.145','0.140','0.140'))
        InventoryRatio=(DA @('0.090','0.087','0.084','0.081','0.078','0.075','0.072','0.069','0.065','0.060'))
        OtherReinvestmentMode=@('F','R','R','R','R','R','R','R','R','R')
        OtherReinvestment=(DA @('25000','0.035','0.032','0.030','0.028','0.025','0.022','0.020','0.018','0.015'))
        TerminalReturn=(D '0.2053'); HasTerminalMoat=$true; ExcessRecovery=(D '1.00'); AllowBorrowing=$true; HoldIndex=0
    },
    [pscustomobject]@{
        Id='O2'; Name='Workload bifurcation'; Probability=(D '0.30')
        P1Compute=(D '487000'); P1Graphics=(D '44000')
        ComputeGrowth=(DA @('0','0.12','0.09','0.07','0.06','0.05','0.045','0.04','0.038','0.035'))
        GraphicsGrowth=(DA @('0','0.06','0.05','0.05','0.045','0.04','0.04','0.037','0.035','0.035'))
        GrossMargin=(DA @('0.70','0.66','0.62','0.59','0.57','0.55','0.54','0.53','0.52','0.52'))
        OperatingMargin=(DA @('0.59','0.54','0.49','0.45','0.41','0.38','0.35','0.33','0.31','0.30'))
        SbcRatio=(DA @('0.021','0.021','0.020','0.020','0.019','0.018','0.018','0.017','0.016','0.015'))
        CapexRatio=(DA @('0.034','0.033','0.032','0.030','0.029','0.028','0.027','0.026','0.025','0.025'))
        DaRatio=(DA @('0.013','0.014','0.015','0.016','0.017','0.018','0.019','0.020','0.020','0.020'))
        NwcRatio=(DA @('0.180','0.180','0.175','0.170','0.165','0.160','0.155','0.150','0.150','0.150'))
        ArRatio=(DA @('0.180','0.180','0.175','0.170','0.165','0.160','0.155','0.150','0.150','0.150'))
        InventoryRatio=(DA @('0.090','0.090','0.087','0.084','0.081','0.078','0.075','0.072','0.070','0.070'))
        OtherReinvestmentMode=@('F','R','R','R','R','R','R','R','R','R')
        OtherReinvestment=(DA @('20000','0.030','0.028','0.025','0.022','0.020','0.018','0.015','0.012','0.010'))
        TerminalReturn=(D '0.1500'); HasTerminalMoat=$true; ExcessRecovery=(D '0.95'); AllowBorrowing=$true; HoldIndex=0
    },
    [pscustomobject]@{
        Id='O3'; Name='Open-stack displacement'; Probability=(D '0.15')
        P1Compute=(D '438000'); P1Graphics=(D '44000')
        ComputeGrowth=(DA @('0','-0.08','-0.03','0.01','0.03','0.04','0.04','0.038','0.036','0.035'))
        GraphicsGrowth=(DA @('0','0.02','0.02','0.03','0.035','0.035','0.035','0.035','0.035','0.035'))
        GrossMargin=(DA @('0.68','0.60','0.55','0.51','0.48','0.46','0.45','0.44','0.43','0.43'))
        OperatingMargin=(DA @('0.55','0.45','0.37','0.31','0.27','0.23','0.21','0.19','0.18','0.17'))
        SbcRatio=(DA @('0.023','0.024','0.025','0.025','0.024','0.023','0.022','0.021','0.020','0.020'))
        CapexRatio=(DA @('0.032','0.030','0.028','0.026','0.024','0.022','0.021','0.020','0.020','0.020'))
        DaRatio=(DA @('0.013','0.014','0.015','0.016','0.017','0.018','0.019','0.020','0.020','0.020'))
        NwcRatio=(DA @('0.180','0.190','0.180','0.170','0.160','0.150','0.145','0.140','0.140','0.140'))
        ArRatio=(DA @('0.180','0.190','0.180','0.170','0.160','0.150','0.145','0.140','0.140','0.140'))
        InventoryRatio=(DA @('0.090','0.100','0.090','0.080','0.075','0.070','0.065','0.060','0.060','0.060'))
        OtherReinvestmentMode=@('F','R','R','R','R','R','R','R','R','R')
        OtherReinvestment=(DA @('15000','0.025','0.020','0.015','0.012','0.010','0.008','0.006','0.005','0.005'))
        TerminalReturn=$baseDiscountRate; HasTerminalMoat=$false; ExcessRecovery=(D '0.75'); AllowBorrowing=$true; HoldIndex=0
    },
    [pscustomobject]@{
        Id='O4'; Name='Capital-cycle reset'; Probability=(D '0.10')
        P1Compute=(D '366000'); P1Graphics=(D '43000')
        ComputeGrowth=(DA @('0','-0.35','-0.15','0.10','0.08','0.07','0.06','0.05','0.045','0.035'))
        GraphicsGrowth=(DA @('0','-0.20','-0.05','0.05','0.05','0.04','0.04','0.035','0.035','0.035'))
        GrossMargin=(DA @('0.62','0.40','0.45','0.50','0.53','0.55','0.56','0.57','0.57','0.57'))
        OperatingMargin=(DA @('0.40','0.05','0.12','0.22','0.27','0.30','0.31','0.32','0.33','0.33'))
        SbcRatio=(DA @('0.025','0.030','0.030','0.028','0.026','0.024','0.022','0.021','0.020','0.020'))
        CapexRatio=(DA @('0.040','0.050','0.040','0.030','0.028','0.026','0.025','0.025','0.025','0.025'))
        DaRatio=(DA @('0.015','0.020','0.025','0.025','0.024','0.023','0.022','0.021','0.020','0.020'))
        NwcRatio=(DA @('0.230','0.280','0.250','0.220','0.190','0.170','0.160','0.150','0.150','0.150'))
        ArRatio=(DA @('0.200','0.220','0.200','0.180','0.170','0.160','0.155','0.150','0.150','0.150'))
        InventoryRatio=(DA @('0.130','0.150','0.130','0.110','0.095','0.085','0.080','0.075','0.070','0.070'))
        OtherReinvestmentMode=@('F','F','F','R','R','R','R','R','R','R')
        OtherReinvestment=(DA @('20000','60000','30000','0.020','0.015','0.012','0.010','0.008','0.006','0.005'))
        TerminalReturn=$baseDiscountRate; HasTerminalMoat=$false; ExcessRecovery=(D '0.40'); AllowBorrowing=$false; HoldIndex=2
    },
    [pscustomobject]@{
        Id='O5'; Name='Regulatory fragmentation'; Probability=(D '0.09')
        P1Compute=(D '420000'); P1Graphics=(D '43000')
        ComputeGrowth=(DA @('0','-0.08','0.01','0.04','0.05','0.045','0.04','0.038','0.036','0.035'))
        GraphicsGrowth=(DA @('0','-0.05','0.02','0.03','0.04','0.04','0.038','0.036','0.035','0.035'))
        GrossMargin=(DA @('0.68','0.62','0.59','0.57','0.56','0.55','0.55','0.55','0.55','0.55'))
        OperatingMargin=(DA @('0.55','0.47','0.43','0.41','0.40','0.39','0.38','0.37','0.36','0.36'))
        SbcRatio=(DA @('0.023','0.025','0.025','0.024','0.023','0.022','0.021','0.020','0.020','0.020'))
        CapexRatio=(DA @('0.036','0.040','0.038','0.035','0.033','0.032','0.031','0.030','0.030','0.030'))
        DaRatio=(DA @('0.014','0.016','0.018','0.019','0.020','0.020','0.020','0.020','0.020','0.020'))
        NwcRatio=(DA @('0.200','0.230','0.220','0.200','0.190','0.180','0.170','0.160','0.160','0.160'))
        ArRatio=(DA @('0.190','0.210','0.200','0.185','0.175','0.170','0.165','0.160','0.160','0.160'))
        InventoryRatio=(DA @('0.100','0.120','0.110','0.100','0.090','0.085','0.080','0.075','0.070','0.070'))
        OtherReinvestmentMode=@('F','F','F','R','R','R','R','R','R','R')
        OtherReinvestment=(DA @('20000','30000','20000','0.025','0.022','0.020','0.018','0.015','0.012','0.010'))
        TerminalReturn=(D '0.1500'); HasTerminalMoat=$true; ExcessRecovery=(D '0.75'); AllowBorrowing=$true; HoldIndex=0
    }
)

function Get-OutcomeValuation {
    param(
        [Parameter(Mandatory=$true)]$Outcome,
        [Parameter(Mandatory=$true)][decimal]$DiscountRate,
        [Parameter(Mandatory=$true)][bool]$UseNewBorrowing,
        [Parameter(Mandatory=$true)][bool]$HoldRatios
    )

    [decimal]$computeRevenue = 0
    [decimal]$graphicsRevenue = 0
    [decimal]$priorWorkingCapital = $openingWorkingCapital
    [decimal]$longLivedOperatingAssets = $openingLongLivedOperatingAssets
    [decimal]$debt = $openingDebt
    [decimal]$discountFactor = 1
    [decimal]$pvForecast = 0
    $rows = @()

    for ($index = 0; $index -lt 10; $index++) {
        [int]$period = $index + 1
        if ($index -eq 0) {
            $computeRevenue = [decimal]$Outcome.P1Compute
            $graphicsRevenue = [decimal]$Outcome.P1Graphics
        } else {
            $computeRevenue *= ([decimal]1 + [decimal]$Outcome.ComputeGrowth[$index])
            $graphicsRevenue *= ([decimal]1 + [decimal]$Outcome.GraphicsGrowth[$index])
        }
        [decimal]$revenue = $computeRevenue + $graphicsRevenue

        [int]$ratioIndex = $index
        if ($HoldRatios) {
            $ratioIndex = [int]$Outcome.HoldIndex
        }

        [decimal]$grossMargin = [decimal]$Outcome.GrossMargin[$index]
        [decimal]$operatingMargin = [decimal]$Outcome.OperatingMargin[$ratioIndex]
        [decimal]$grossProfit = $revenue * $grossMargin
        [decimal]$operatingIncome = $revenue * $operatingMargin
        [decimal]$operatingExpense = $grossProfit - $operatingIncome
        [decimal]$sbc = $revenue * [decimal]$Outcome.SbcRatio[$index]
        [decimal]$openingDebtForPeriod = $debt
        [decimal]$interestExpense = $openingDebtForPeriod * $debtCost
        [decimal]$preTaxIncome = $operatingIncome - $interestExpense
        [decimal]$taxRate = [decimal]$commonTaxRates[$index]
        [decimal]$taxExpense = 0
        if ($preTaxIncome -gt 0) {
            $taxExpense = $preTaxIncome * $taxRate
        }
        [decimal]$netIncome = $preTaxIncome - $taxExpense

        [decimal]$capex = $revenue * [decimal]$Outcome.CapexRatio[$ratioIndex]
        [decimal]$da = $revenue * [decimal]$Outcome.DaRatio[$ratioIndex]
        [decimal]$nwcRatio = [decimal]$Outcome.NwcRatio[$ratioIndex]
        [decimal]$workingCapital = $revenue * $nwcRatio
        [decimal]$workingCapitalInvestment = $workingCapital - $priorWorkingCapital

        [decimal]$otherReinvestment = 0
        if ([string]$Outcome.OtherReinvestmentMode[$index] -eq 'F') {
            $otherReinvestment = [decimal]$Outcome.OtherReinvestment[$index]
        } else {
            $otherReinvestment = $revenue * [decimal]$Outcome.OtherReinvestment[$index]
        }
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment

        [decimal]$netBorrowing = 0
        if ($UseNewBorrowing -and [bool]$Outcome.AllowBorrowing) {
            $netBorrowing = $debtShare * $netInvestment
        }
        $debt += $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $longLivedOperatingAssets += $capex + $otherReinvestment - $da
        [decimal]$ar = $revenue * [decimal]$Outcome.ArRatio[$index]
        [decimal]$inventory = $revenue * [decimal]$Outcome.InventoryRatio[$index]
        [decimal]$otherCurrentAssets = $revenue * [decimal]0.01
        [decimal]$currentOperatingLiabilities = $ar + $inventory + $otherCurrentAssets - $workingCapital
        [decimal]$operatingAssets = $minimumOperatingCash + $ar + $inventory + $otherCurrentAssets + $longLivedOperatingAssets
        [decimal]$operatingLiabilities = $currentOperatingLiabilities + $openingLongTermOperatingLiabilities
        [decimal]$investedCapital = $operatingAssets - $operatingLiabilities
        [decimal]$ownerCapital = $investedCapital - $debt
        [decimal]$balanceCheck = $operatingAssets - ($operatingLiabilities + $debt + $ownerCapital)

        [decimal]$inverseDiscount = [decimal]1 / ([decimal]1 + $DiscountRate)
        $discountFactor *= $inverseDiscount
        [decimal]$pvOwnerCashFlow = $ownerCashFlow * $discountFactor
        $pvForecast += $pvOwnerCashFlow

        $rows += [pscustomobject]@{
            Period=$period
            EndDate=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            ComputeRevenue=$computeRevenue
            GraphicsRevenue=$graphicsRevenue
            Revenue=$revenue
            GrossMargin=$grossMargin
            GrossProfit=$grossProfit
            OperatingExpense=$operatingExpense
            OperatingMargin=$operatingMargin
            OperatingIncome=$operatingIncome
            Sbc=$sbc
            Interest=$interestExpense
            TaxRate=$taxRate
            NetIncome=$netIncome
            Da=$da
            Capex=$capex
            WorkingCapital=$workingCapital
            WorkingCapitalInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow
            DiscountFactor=$discountFactor
            PvOwnerCashFlow=$pvOwnerCashFlow
            Ar=$ar
            Inventory=$inventory
            OtherCurrentAssets=$otherCurrentAssets
            LongLivedOperatingAssets=$longLivedOperatingAssets
            CurrentOperatingLiabilities=$currentOperatingLiabilities
            LongTermOperatingLiabilities=$openingLongTermOperatingLiabilities
            OperatingAssets=$operatingAssets
            OperatingLiabilities=$operatingLiabilities
            InvestedCapital=$investedCapital
            Debt=$debt
            OwnerCapital=$ownerCapital
            BalanceCheck=$balanceCheck
        }
        $priorWorkingCapital = $workingCapital
    }

    $last = $rows[-1]
    [decimal]$period11Revenue = [decimal]$last.Revenue * ([decimal]1 + $terminalGrowth)
    [decimal]$period11OperatingIncome = $period11Revenue * [decimal]$last.OperatingMargin
    [decimal]$period11Nopat = $period11OperatingIncome * ([decimal]1 - [decimal]$last.TaxRate)
    [decimal]$period11Interest = [decimal]$last.Debt * $debtCost
    [decimal]$period11PreTaxIncome = $period11OperatingIncome - $period11Interest
    [decimal]$period11Tax = 0
    if ($period11PreTaxIncome -gt 0) {
        $period11Tax = $period11PreTaxIncome * [decimal]$last.TaxRate
    }
    [decimal]$period11NetIncome = $period11PreTaxIncome - $period11Tax
    [decimal]$terminalReturn = [decimal]$Outcome.TerminalReturn
    if (-not [bool]$Outcome.HasTerminalMoat) {
        $terminalReturn = $DiscountRate
    }
    [decimal]$period11NetInvestment = ($terminalGrowth / $terminalReturn) * $period11Nopat
    [decimal]$period11NetBorrowing = 0
    if ($UseNewBorrowing -and [bool]$Outcome.AllowBorrowing) {
        $period11NetBorrowing = $debtShare * $period11NetInvestment
    }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($DiscountRate - $terminalGrowth)
    [decimal]$pvTerminal = $terminalValue * [decimal]$last.DiscountFactor
    [decimal]$recoveredExcessAssets = $safeExcessAssets + ($riskyInvestmentAssets * [decimal]$Outcome.ExcessRecovery)
    [decimal]$unflooredEquityValue = $pvForecast + $pvTerminal + $recoveredExcessAssets
    [decimal]$equityValue = $unflooredEquityValue
    if ($equityValue -lt 0) {
        $equityValue = 0
    }
    [decimal]$perShareValue = $equityValue / $dilutedShares
    [decimal]$unflooredPerShareValue = $unflooredEquityValue / $dilutedShares
    [decimal]$terminalReinvestmentShare = $period11NetInvestment / $period11Nopat

    return [pscustomobject]@{
        Outcome=$Outcome
        Rows=$rows
        DiscountRate=$DiscountRate
        PvForecast=$pvForecast
        Period11Revenue=$period11Revenue
        Period11OperatingIncome=$period11OperatingIncome
        Period11Nopat=$period11Nopat
        Period11NetIncome=$period11NetIncome
        Period11NetInvestment=$period11NetInvestment
        Period11NetBorrowing=$period11NetBorrowing
        Period11OwnerCashFlow=$period11OwnerCashFlow
        TerminalValue=$terminalValue
        PvTerminal=$pvTerminal
        RecoveredExcessAssets=$recoveredExcessAssets
        UnflooredEquityValue=$unflooredEquityValue
        EquityValue=$equityValue
        PerShareValue=$perShareValue
        UnflooredPerShareValue=$unflooredPerShareValue
        TerminalReinvestmentShare=$terminalReinvestmentShare
        TerminalReturn=$terminalReturn
    }
}

function F0([decimal]$value) { return ('{0:N0}' -f $value) }
function F2([decimal]$value) { return ('{0:N2}' -f $value) }
function FP([decimal]$value) { return ('{0:P2}' -f $value) }

Write-Output 'COMMON INPUT CHECKS'
Write-Output ("r={0:P4}; Treasury={1:P4}; ERP={2:P4}; g={3:P4}" -f $baseDiscountRate,$treasuryYield,$equityRiskPremium,$terminalGrowth)
Write-Output ("Excess asset pool={0:N0} (safe={1:N0}; risky={2:N0}); opening invested capital={3:N0}; debt share L={4:P4}; shares={5:N0}" -f $excessAssetPool,$safeExcessAssets,$riskyInvestmentAssets,$openingInvestedCapital,$debtShare,$dilutedShares)
Write-Output ("Opening operating balance: assets={0:N0}; operating liabilities={1:N0}; invested capital={2:N0}; debt={3:N0}; owner capital={4:N0}; check={5:N6}" -f $openingOperatingAssets,$openingOperatingLiabilities,$openingInvestedCapital,$openingDebt,($openingInvestedCapital-$openingDebt),($openingOperatingAssets-$openingOperatingLiabilities-$openingDebt-($openingInvestedCapital-$openingDebt)))
Write-Output ("TTM endpoint ROIC={0:P2}; NOPAT={1:N0}" -f $ttmEndpointRoic,$ttmNopat)
Write-Output ("AMD Q3 2026 peer margins: Data Center={0:P2}; consolidated={1:P2}" -f $amdQ3DataCenterOperatingMargin,$amdQ3ConsolidatedOperatingMargin)
Write-Output ("Q4 bridge remaining: Compute={0:N0}; Graphics={1:N0}; Total={2:N0}" -f $q4RemainingCompute,$q4RemainingGraphics,($q4RemainingCompute+$q4RemainingGraphics))

$baseResults = @{}
$sensitivityResults = @{}
foreach ($outcome in $outcomes) {
    $base = Get-OutcomeValuation -Outcome $outcome -DiscountRate $baseDiscountRate -UseNewBorrowing $true -HoldRatios $false
    $minus100 = Get-OutcomeValuation -Outcome $outcome -DiscountRate ($baseDiscountRate - [decimal]0.01) -UseNewBorrowing $true -HoldRatios $false
    $plus100 = Get-OutcomeValuation -Outcome $outcome -DiscountRate ($baseDiscountRate + [decimal]0.01) -UseNewBorrowing $true -HoldRatios $false
    $noBorrowing = Get-OutcomeValuation -Outcome $outcome -DiscountRate $baseDiscountRate -UseNewBorrowing $false -HoldRatios $false
    $holdRatios = Get-OutcomeValuation -Outcome $outcome -DiscountRate $baseDiscountRate -UseNewBorrowing $true -HoldRatios $true
    $baseResults[$outcome.Id] = $base
    $sensitivityResults[$outcome.Id] = [pscustomobject]@{Minus100=$minus100;Plus100=$plus100;NoBorrowing=$noBorrowing;HoldRatios=$holdRatios}

    Write-Output ''
    Write-Output ("OUTCOME {0} - {1}" -f $outcome.Id,$outcome.Name)
    Write-Output ("P1 bridge: remaining guided Q4={0:N0}; following 42 weeks={1:N0}; P1={2:N0}" -f ($q4RemainingCompute+$q4RemainingGraphics),(([decimal]$outcome.P1Compute+[decimal]$outcome.P1Graphics)-($q4RemainingCompute+$q4RemainingGraphics)),([decimal]$outcome.P1Compute+[decimal]$outcome.P1Graphics))
    Write-Output 'INCOME SCHEDULE'
    Write-Output 'P|End|Compute|Graphics|Revenue|GM|Gross profit|OpEx|OM|EBIT|SBC(in OpEx)|Interest|Tax|Net income'
    foreach ($row in $base.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}" -f $row.Period,$row.EndDate,(F0 $row.ComputeRevenue),(F0 $row.GraphicsRevenue),(F0 $row.Revenue),(FP $row.GrossMargin),(F0 $row.GrossProfit),(F0 $row.OperatingExpense),(FP $row.OperatingMargin),(F0 $row.OperatingIncome),(F0 $row.Sbc),(F0 $row.Interest),(FP $row.TaxRate),(F0 $row.NetIncome))
    }
    Write-Output 'OWNER CASH-FLOW SCHEDULE'
    Write-Output 'P|D&A|Capex|WC investment|Other reinvestment|Net investment|Net borrowing|Owner CF|DF|PV owner CF'
    foreach ($row in $base.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}" -f $row.Period,(F0 $row.Da),(F0 $row.Capex),(F0 $row.WorkingCapitalInvestment),(F0 $row.OtherReinvestment),(F0 $row.NetInvestment),(F0 $row.NetBorrowing),(F0 $row.OwnerCashFlow),(F2 $row.DiscountFactor),(F0 $row.PvOwnerCashFlow))
    }
    Write-Output 'OPERATING BALANCE-SHEET SCHEDULE'
    Write-Output 'P|AR|Inventory|Other current op assets|Long-lived op assets|Current op liabilities|LT op liabilities|Op assets|Op liabilities|Debt|Owner capital|Balance check'
    foreach ($row in $base.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}" -f $row.Period,(F0 $row.Ar),(F0 $row.Inventory),(F0 $row.OtherCurrentAssets),(F0 $row.LongLivedOperatingAssets),(F0 $row.CurrentOperatingLiabilities),(F0 $row.LongTermOperatingLiabilities),(F0 $row.OperatingAssets),(F0 $row.OperatingLiabilities),(F0 $row.Debt),(F0 $row.OwnerCapital),(F2 $row.BalanceCheck))
    }
    Write-Output ("TERMINAL: R={0:P2}; reinvestment/NOPAT={1:P2}; P11 NOPAT={2:N0}; P11 NI={3:N0}; P11 net investment={4:N0}; P11 net borrowing={5:N0}; P11 owner CF={6:N0}; TV={7:N0}; PV TV={8:N0}" -f $base.TerminalReturn,$base.TerminalReinvestmentShare,$base.Period11Nopat,$base.Period11NetIncome,$base.Period11NetInvestment,$base.Period11NetBorrowing,$base.Period11OwnerCashFlow,$base.TerminalValue,$base.PvTerminal)
    Write-Output ("VALUE: PV P1-P10={0:N0}; recovered excess assets={1:N0}; unfloored equity={2:N0}; floored equity={3:N0}; unfloored/share=USD {4:N2}; value/share=USD {5:N2}" -f $base.PvForecast,$base.RecoveredExcessAssets,$base.UnflooredEquityValue,$base.EquityValue,$base.UnflooredPerShareValue,$base.PerShareValue)
}

# O6 restructuring waterfall. Recovery rates and the 20% activation fraction are
# explicit judgments; the gross exposure amounts are sourced from Q3 FY2027.
[decimal]$o6CashAndDebtRecovery = $cash + $marketableDebtSecurities
[decimal]$o6PublicEquityRecovery = ($marketableEquitySecurities + $longTermPublicEquitySecurities) * [decimal]0.50
[decimal]$o6PrivateSecurityRecovery = $nonMarketableSecurities * [decimal]0.10
[decimal]$o6ReceivableRecovery = $openingAccountsReceivable * [decimal]0.50
[decimal]$o6InventoryRecovery = $openingInventory * [decimal]0.25
[decimal]$o6LongLivedRecovery = $openingLongLivedOperatingAssets * [decimal]0.20
[decimal]$o6AssetRecovery = $o6CashAndDebtRecovery + $o6PublicEquityRecovery + $o6PrivateSecurityRecovery + $o6ReceivableRecovery + $o6InventoryRecovery + $o6LongLivedRecovery
[decimal]$grossCommitmentsAndGuarantees = 518000 + 32000 + 118000
[decimal]$o6ActivatedExposureClaims = $grossCommitmentsAndGuarantees * [decimal]0.20
[decimal]$o6RestructuringCosts = 10000
[decimal]$o6Claims = $openingOperatingLiabilities + $openingDebt + $o6ActivatedExposureClaims + $o6RestructuringCosts
[decimal]$o6UnflooredEquity = $o6AssetRecovery - $o6Claims
[decimal]$o6FlooredEquity = 0
if ($o6UnflooredEquity -gt 0) { $o6FlooredEquity = $o6UnflooredEquity }
[decimal]$o6UnflooredPerShare = $o6UnflooredEquity / $dilutedShares
[decimal]$o6PerShare = $o6FlooredEquity / $dilutedShares
Write-Output ''
Write-Output 'OUTCOME O6 - Commitment restructuring'
Write-Output ("Recovery assets={0:N0}; claims={1:N0}; activated commitment/guarantee claims={2:N0}; unfloored equity={3:N0}; floored equity={4:N0}; unfloored/share=USD {5:N2}; value/share=USD {6:N2}" -f $o6AssetRecovery,$o6Claims,$o6ActivatedExposureClaims,$o6UnflooredEquity,$o6FlooredEquity,$o6UnflooredPerShare,$o6PerShare)

Write-Output ''
Write-Output 'SENSITIVITY SUMMARY'
Write-Output 'ID|Base -100bp|Base +100bp|No new borrowing|Ratios held at pre-fade year'
foreach ($outcome in $outcomes) {
    $s = $sensitivityResults[$outcome.Id]
    Write-Output ("{0}|{1}|{2}|{3}|{4}" -f $outcome.Id,(F2 $s.Minus100.PerShareValue),(F2 $s.Plus100.PerShareValue),(F2 $s.NoBorrowing.PerShareValue),(F2 $s.HoldRatios.PerShareValue))
}

Write-Output ''
Write-Output 'OUTCOME SUMMARY'
Write-Output 'ID|Name|Probability|Per-share value|Weighted contribution'
[decimal]$weightedFairValue = 0
foreach ($outcome in $outcomes) {
    $base = $baseResults[$outcome.Id]
    [decimal]$weightedContribution = [decimal]$outcome.Probability * [decimal]$base.PerShareValue
    $weightedFairValue += $weightedContribution
    Write-Output ("{0}|{1}|{2}|{3}|{4}" -f $outcome.Id,$outcome.Name,(FP $outcome.Probability),(F2 $base.PerShareValue),(F2 $weightedContribution))
}
# O6 restructuring is fixed at zero and carries the remaining 1% probability.
Write-Output ("O6|Commitment restructuring|1.00%|0.00|0.00")
Write-Output ("Probability-weighted fair value per share: USD {0:N2}" -f $weightedFairValue)
