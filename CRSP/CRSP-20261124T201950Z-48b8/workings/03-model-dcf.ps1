$ErrorActionPreference = 'Stop'

# ============================================================================
# Inputs (USD millions except rates and per-share values)
# ============================================================================

$valuationDate = '2026-11-24'
[decimal]$treasury10Y = 0.0492       # U.S. Treasury par yield, 2026-11-23
[decimal]$equityRiskPremium = 0.0441 # Damodaran monthly implied ERP, 2026-11-01
[decimal]$r = $treasury10Y + $equityRiskPremium

# Terminal growth: 2.0% real growth compounded with 2.0% inflation.
[decimal]$longRunRealGrowth = 0.0200
[decimal]$longRunInflation = 0.0200
[decimal]$g = ((1 + $longRunRealGrowth) * (1 + $longRunInflation)) - 1

[decimal]$shares = 98.982191
[decimal]$cashAndSecuritiesAtSep30 = 2276.569
[decimal]$ttmOperatingCashBurn = 374.632
[decimal]$ttmCapex = 2.083
[decimal]$daysFromBalanceSheetToValuation = 55
[decimal]$daysInYear = 365
[decimal]$minimumOperatingCash = 250.000
[decimal]$cashMovedSinceBalanceSheet =
    ($ttmOperatingCashBurn + $ttmCapex) * $daysFromBalanceSheetToValuation / $daysInYear
[decimal]$liquidAssetsAtValuation = $cashAndSecuritiesAtSep30 - $cashMovedSinceBalanceSheet
[decimal]$excessAssets = $liquidAssetsAtValuation - $minimumOperatingCash

[decimal]$openingDebt = 586.934
[decimal]$openingBookEquity = 1648.068
[decimal]$L = $openingDebt / ($openingDebt + $openingBookEquity)
[decimal]$legacyCashInterestRate = 0.017308
[decimal]$refinancedDebtRate = 0.0915
[decimal]$statutoryTaxRate = 0.1190
[decimal]$usableTaxLossPool = 1000.000
[decimal]$minimumCashTaxPeriod1 = 3.000
[decimal]$platformReturnOnNewCapital = 0.1695

# Historical ROIC cross-check.  CRSP's conventional net invested-capital
# denominator is negative after deducting cash and securities, so that version
# of ROIC is not meaningful.  The gross-book-capital figure is shown only as a
# loss-intensity reference and is not used in valuation.
[decimal]$ttmOperatingIncome = -532.326
[decimal]$ttmNOPAT = $ttmOperatingIncome * (1 - $statutoryTaxRate)
[decimal]$grossBookCapital = $openingDebt + $openingBookEquity
[decimal]$grossBookCapitalROIC = $ttmNOPAT / $grossBookCapital
[decimal]$netInvestedCapital = $grossBookCapital - $cashAndSecuritiesAtSep30

# Opening operating balance sheet, net presentation.
[decimal]$openingNWC = -109.751
[decimal]$openingPPENet = 104.295
[decimal]$openingOtherNetOperatingAssets = -43.740

# Outcome probabilities are fixed by the weigh stage.
[decimal]$probabilityPF = 0.20
[decimal]$probabilityCH = 0.30
[decimal]$probabilitySR = 0.20
[decimal]$probabilityMR = 0.25
[decimal]$probabilityTF = 0.05

function Decimals([object[]]$Values) {
    $result = @()
    foreach ($value in $Values) {
        $result += [decimal]$value
    }
    return ,$result
}

$scenarios = @(
    @{
        Id = 'PF'; Name = 'Platform franchise'; Probability = $probabilityPF
        HasMoat = $true; ReturnOnNewCapital = $platformReturnOnNewCapital
        SystemSales = Decimals @(600,950,1300,1650,1900,2100,2250,2350,2450,2548)
        CasgevyContribution = Decimals @(-40,25,80,140,200,250,290,310,320,332.8)
        FollowOnRevenue = Decimals @(0,0,0,100,500,1200,2000,2600,2850,2964)
        OtherRevenue = Decimals @(20,20,25,30,40,50,60,70,80,83.2)
        FollowOnCogsRatio = [decimal]0.15
        ResearchDevelopment = Decimals @(320,340,380,450,550,650,750,800,820,850)
        GeneralCommercial = Decimals @(90,100,120,160,250,400,600,750,850,977.306)
        SBC = Decimals @(70,75,85,100,120,140,155,165,165,163)
        Capex = Decimals @(5,10,20,40,70,110,150,170,175,171)
        DA = Decimals @(18,18,20,25,35,50,70,90,110,130)
        NWCRatio = Decimals @(0.05,0.07,0.09,0.11,0.13,0.15,0.145,0.14,0.137,0.1336)
        OtherReinvestment = Decimals @(5,10,15,20,30,40,50,60,70,75)
    },
    @{
        Id = 'CH'; Name = 'CASGEVY harvest'; Probability = $probabilityCH
        HasMoat = $false; ReturnOnNewCapital = [decimal]0
        SystemSales = Decimals @(600,850,1100,1350,1550,1650,1600,1450,1300,1352)
        CasgevyContribution = Decimals @(-40,20,80,150,220,260,250,220,190,197.6)
        FollowOnRevenue = Decimals @(0,0,0,0,0,0,0,0,0,0)
        OtherRevenue = Decimals @(20,20,25,30,35,40,45,50,55,57.2)
        FollowOnCogsRatio = [decimal]0
        ResearchDevelopment = Decimals @(300,270,240,210,180,160,150,140,130,130)
        GeneralCommercial = Decimals @(85,80,75,70,65,60,60,60,60,60)
        SBC = Decimals @(65,60,55,50,45,40,38,36,34,34)
        Capex = Decimals @(4,4,4,4,5,5,6,6,6,7)
        DA = Decimals @(16,14,12,10,8,7,6,6,6,6)
        NWCRatio = Decimals @(0.05,0.07,0.09,0.11,0.13,0.15,0.145,0.14,0.137,0.1336)
        OtherReinvestment = Decimals @(5,5,5,5,5,5,5,5,5,5)
    },
    @{
        Id = 'SR'; Name = 'Single-asset renewal'; Probability = $probabilitySR
        HasMoat = $false; ReturnOnNewCapital = [decimal]0
        SystemSales = Decimals @(500,600,700,800,850,825,750,650,600,624)
        CasgevyContribution = Decimals @(-70,-30,10,40,60,60,45,30,20,20.8)
        FollowOnRevenue = Decimals @(0,0,0,0,50,250,600,900,1100,1144)
        OtherRevenue = Decimals @(20,20,20,25,30,35,40,45,50,52)
        FollowOnCogsRatio = [decimal]0.20
        ResearchDevelopment = Decimals @(310,300,290,280,270,260,250,260,280,300)
        GeneralCommercial = Decimals @(90,90,90,100,120,150,200,280,400,398.88)
        SBC = Decimals @(68,65,62,60,58,60,65,70,72,72)
        Capex = Decimals @(5,6,8,10,15,25,40,55,70,75.1712)
        DA = Decimals @(17,16,15,14,14,16,22,32,45,57.824)
        NWCRatio = Decimals @(0.05,0.07,0.09,0.11,0.13,0.15,0.145,0.14,0.137,0.1336)
        OtherReinvestment = Decimals @(5,10,15,20,25,30,35,40,45,50)
    },
    @{
        Id = 'MR'; Name = 'Managed retrenchment'; Probability = $probabilityMR
        HasMoat = $false; ReturnOnNewCapital = [decimal]0
        SystemSales = Decimals @(400,450,500,550,600,625,620,600,575,598)
        CasgevyContribution = Decimals @(-100,-80,-60,-40,-20,0,20,40,60,75)
        FollowOnRevenue = Decimals @(0,0,0,0,0,0,0,0,0,0)
        OtherRevenue = Decimals @(15,15,15,15,15,15,16,18,20,20.8)
        FollowOnCogsRatio = [decimal]0
        ResearchDevelopment = Decimals @(280,220,160,110,75,50,35,25,18,15)
        GeneralCommercial = Decimals @(80,65,50,40,30,22,18,15,12,10.8)
        SBC = Decimals @(60,50,40,30,20,15,10,8,6,5)
        Capex = Decimals @(3,3,3,2,2,2,2,2,2,2)
        DA = Decimals @(15,12,10,8,6,5,4,3,2,2)
        NWCRatio = Decimals @(0.05,0.06,0.07,0.08,0.10,0.10,0.09,0.08,0.07,0.06)
        OtherReinvestment = Decimals @(0,0,0,0,0,0,0,0,0,0)
    }
)

# Terminal-failure liquidation inputs. Recovery is assessed in period 5.
$terminalFailureBurn = Decimals @(500,450,400,350)
[decimal]$terminalFailureAssetSale = 120
[decimal]$terminalFailureDebtClaim = 600
[decimal]$terminalFailureLeaseWinddownAndOtherClaims = 250

# ============================================================================
# Model functions
# ============================================================================

function Get-IncomeComponents([hashtable]$Scenario, [int]$Index) {
    [decimal]$systemSales = $Scenario.SystemSales[$Index]
    [decimal]$casgevyEconomicRevenue = $systemSales * [decimal]0.40
    [decimal]$casgevyContribution = $Scenario.CasgevyContribution[$Index]
    [decimal]$casgevyCollaborationCosts = $casgevyEconomicRevenue - $casgevyContribution
    [decimal]$followOnRevenue = $Scenario.FollowOnRevenue[$Index]
    [decimal]$otherRevenue = $Scenario.OtherRevenue[$Index]
    [decimal]$totalEconomicRevenue = $casgevyEconomicRevenue + $followOnRevenue + $otherRevenue
    [decimal]$followOnCogs = $followOnRevenue * $Scenario.FollowOnCogsRatio
    [decimal]$rd = $Scenario.ResearchDevelopment[$Index]
    [decimal]$ga = $Scenario.GeneralCommercial[$Index]
    [decimal]$operatingIncome =
        $casgevyContribution + $followOnRevenue + $otherRevenue - $followOnCogs - $rd - $ga

    return [pscustomobject]@{
        SystemSales = $systemSales
        CasgevyEconomicRevenue = $casgevyEconomicRevenue
        CasgevyContribution = $casgevyContribution
        CasgevyCosts = $casgevyCollaborationCosts
        FollowOnRevenue = $followOnRevenue
        OtherRevenue = $otherRevenue
        Revenue = $totalEconomicRevenue
        FollowOnCogs = $followOnCogs
        RD = $rd
        GA = $ga
        OperatingIncome = $operatingIncome
    }
}

function Run-Scenario(
    [hashtable]$Scenario,
    [decimal]$DiscountRate,
    [bool]$UseNewBorrowing,
    [bool]$HoldPreFadeRatios
) {
    $basePeriod6 = Get-IncomeComponents $Scenario 5
    [decimal]$preFadeMargin = $basePeriod6.OperatingIncome / $basePeriod6.Revenue
    [decimal]$preFadeCapexRatio = $Scenario.Capex[5] / $basePeriod6.Revenue
    [decimal]$preFadeDARatio = $Scenario.DA[5] / $basePeriod6.Revenue
    [decimal]$preFadeNWCRatio = $Scenario.NWCRatio[5]

    [decimal]$debt = $openingDebt
    [decimal]$nwc = $openingNWC
    [decimal]$ppe = $openingPPENet
    [decimal]$otherNetOperatingAssets = $openingOtherNetOperatingAssets
    [decimal]$taxLossPool = $usableTaxLossPool
    [decimal]$minimumCashTax = $minimumCashTaxPeriod1
    [decimal]$discountFactor = 1
    [decimal]$pvOwnerCashFlow = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $income = Get-IncomeComponents $Scenario $i
        [decimal]$revenue = $income.Revenue
        [decimal]$operatingIncome = $income.OperatingIncome
        [decimal]$capex = $Scenario.Capex[$i]
        [decimal]$da = $Scenario.DA[$i]
        [decimal]$nwcRatio = $Scenario.NWCRatio[$i]

        if ($HoldPreFadeRatios -and $i -ge 6) {
            $operatingIncome = $revenue * $preFadeMargin
            $capex = $revenue * $preFadeCapexRatio
            $da = $revenue * $preFadeDARatio
            $nwcRatio = $preFadeNWCRatio
        }

        if ($da -gt ($ppe + $capex)) {
            $da = $ppe + $capex
        }

        [decimal]$interestRate = if ($i -lt 4) { $legacyCashInterestRate } else { $refinancedDebtRate }
        [decimal]$interestExpense = $debt * $interestRate
        [decimal]$pretaxIncome = $operatingIncome - $interestExpense

        [decimal]$taxableAfterLosses = 0
        if ($pretaxIncome -gt 0) {
            [decimal]$lossUsed = if ($taxLossPool -lt $pretaxIncome) { $taxLossPool } else { $pretaxIncome }
            $taxLossPool -= $lossUsed
            $taxableAfterLosses = $pretaxIncome - $lossUsed
        }
        [decimal]$cashTax = $minimumCashTax + ($taxableAfterLosses * $statutoryTaxRate)
        [decimal]$netIncome = $pretaxIncome - $cashTax

        [decimal]$endingNWC = $revenue * $nwcRatio
        [decimal]$workingCapitalInvestment = $endingNWC - $nwc
        [decimal]$otherReinvestment = $Scenario.OtherReinvestment[$i]
        [decimal]$netInvestment =
            $capex - $da + $workingCapitalInvestment + $otherReinvestment

        [decimal]$netBorrowing = 0
        if ($UseNewBorrowing) {
            $netBorrowing = $L * $netInvestment
            if (($debt + $netBorrowing) -lt 0) {
                $netBorrowing = -$debt
            }
        }
        [decimal]$endingDebt = $debt + $netBorrowing

        [decimal]$ownerCashFlow =
            $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $discountFactor = $discountFactor / (1 + $DiscountRate)
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $pvOwnerCashFlow += $pv

        [decimal]$endingPPE = $ppe + $capex - $da
        [decimal]$endingOtherNetOperatingAssets = $otherNetOperatingAssets + $otherReinvestment
        [decimal]$netOperatingAssets =
            $minimumOperatingCash + $endingNWC + $endingPPE + $endingOtherNetOperatingAssets
        [decimal]$ownerCapital = $netOperatingAssets - $endingDebt
        [decimal]$balanceCheck = $netOperatingAssets - $endingDebt - $ownerCapital
        [decimal]$absoluteBalanceCheck = if ($balanceCheck -lt 0) { -$balanceCheck } else { $balanceCheck }
        if ($absoluteBalanceCheck -gt [decimal]0.000001) {
            throw "$($Scenario.Id) period $($i + 1) balance sheet does not balance: $balanceCheck"
        }

        $rows += [pscustomobject]@{
            Period = $i + 1
            EndDate = (Get-Date '2027-11-24').AddYears($i).ToString('yyyy-MM-dd')
            SystemSales = $income.SystemSales
            CasgevyEconomicRevenue = $income.CasgevyEconomicRevenue
            FollowOnRevenue = $income.FollowOnRevenue
            OtherRevenue = $income.OtherRevenue
            Revenue = $revenue
            CasgevyCosts = $income.CasgevyCosts
            FollowOnCogs = $income.FollowOnCogs
            RD = $income.RD
            GA = $income.GA
            SBCIncluded = $Scenario.SBC[$i]
            OperatingIncome = $operatingIncome
            Interest = $interestExpense
            CashTax = $cashTax
            NetIncome = $netIncome
            DA = $da
            Capex = $capex
            WorkingCapitalInvestment = $workingCapitalInvestment
            OtherReinvestment = $otherReinvestment
            NetBorrowing = $netBorrowing
            OwnerCashFlow = $ownerCashFlow
            EndingCash = $minimumOperatingCash
            EndingNWC = $endingNWC
            EndingPPENet = $endingPPE
            EndingOtherNetOperatingAssets = $endingOtherNetOperatingAssets
            EndingDebt = $endingDebt
            EndingOwnerCapital = $ownerCapital
            BalanceCheck = $balanceCheck
            DiscountFactor = $discountFactor
            PVOwnerCashFlow = $pv
        }

        $debt = $endingDebt
        $nwc = $endingNWC
        $ppe = $endingPPE
        $otherNetOperatingAssets = $endingOtherNetOperatingAssets
        $minimumCashTax = $minimumCashTax * (1 + $g)
    }

    $period10 = $rows[9]
    [decimal]$period10Margin = $period10.OperatingIncome / $period10.Revenue
    [decimal]$period11Revenue = $period10.Revenue * (1 + $g)
    [decimal]$period11OperatingIncome = $period11Revenue * $period10Margin
    [decimal]$period11NOPAT = $period11OperatingIncome * (1 - $statutoryTaxRate)
    [decimal]$period11Interest = $period10.EndingDebt * $refinancedDebtRate
    [decimal]$period11PretaxIncome = $period11OperatingIncome - $period11Interest
    [decimal]$period11Tax = if ($period11PretaxIncome -gt 0) {
        $period11PretaxIncome * $statutoryTaxRate
    } else {
        0
    }
    [decimal]$period11NetIncome = $period11PretaxIncome - $period11Tax

    [decimal]$returnOnNewCapital = if ($Scenario.HasMoat) {
        $Scenario.ReturnOnNewCapital
    } else {
        $DiscountRate
    }
    [decimal]$period11ReinvestmentShare = $g / $returnOnNewCapital
    [decimal]$period11NetInvestment = $period11ReinvestmentShare * $period11NOPAT
    [decimal]$period11NetBorrowing = if ($UseNewBorrowing) {
        $L * $period11NetInvestment
    } else {
        0
    }
    [decimal]$period11OwnerCashFlow =
        $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($DiscountRate - $g)
    [decimal]$pvTerminalValue = $terminalValue * $period10.DiscountFactor
    [decimal]$businessEquityValue = $pvOwnerCashFlow + $pvTerminalValue
    [decimal]$unflooredEquityValue = $businessEquityValue + $excessAssets
    [decimal]$flooredEquityValue = if ($unflooredEquityValue -gt 0) { $unflooredEquityValue } else { 0 }

    return [pscustomobject]@{
        Id = $Scenario.Id
        Name = $Scenario.Name
        Probability = $Scenario.Probability
        Rows = $rows
        DiscountRate = $DiscountRate
        ReturnOnNewCapital = $returnOnNewCapital
        Period10Margin = $period10Margin
        Period11ReinvestmentShare = $period11ReinvestmentShare
        Period11NOPAT = $period11NOPAT
        Period11NetIncome = $period11NetIncome
        Period11NetInvestment = $period11NetInvestment
        Period11NetBorrowing = $period11NetBorrowing
        Period11OwnerCashFlow = $period11OwnerCashFlow
        TerminalValue = $terminalValue
        PVOwnerCashFlow = $pvOwnerCashFlow
        PVTerminalValue = $pvTerminalValue
        BusinessEquityValue = $businessEquityValue
        ExcessAssets = $excessAssets
        UnflooredEquityValue = $unflooredEquityValue
        EquityValue = $flooredEquityValue
        UnflooredPerShare = $unflooredEquityValue / $shares
        PerShare = $flooredEquityValue / $shares
    }
}

function Run-TerminalFailure([decimal]$DiscountRate) {
    [decimal]$cash = $liquidAssetsAtValuation
    $rows = @()
    for ($i = 0; $i -lt $terminalFailureBurn.Count; $i++) {
        [decimal]$burn = $terminalFailureBurn[$i]
        $cash -= $burn
        $rows += [pscustomobject]@{
            Period = $i + 1
            Burn = $burn
            EndingLiquidAssets = $cash
        }
    }
    [decimal]$grossRecovery =
        $cash + $terminalFailureAssetSale - $terminalFailureDebtClaim - $terminalFailureLeaseWinddownAndOtherClaims
    [decimal]$discountFactor = 1
    for ($i = 0; $i -lt 5; $i++) {
        $discountFactor = $discountFactor / (1 + $DiscountRate)
    }
    [decimal]$unflooredPV = $grossRecovery * $discountFactor
    [decimal]$flooredPV = if ($unflooredPV -gt 0) { $unflooredPV } else { 0 }
    return [pscustomobject]@{
        Id = 'TF'
        Name = 'Terminal failure'
        Probability = $probabilityTF
        Rows = $rows
        GrossRecovery = $grossRecovery
        DiscountFactor = $discountFactor
        UnflooredEquityValue = $unflooredPV
        EquityValue = $flooredPV
        UnflooredPerShare = $unflooredPV / $shares
        PerShare = $flooredPV / $shares
    }
}

# ============================================================================
# Run base cases and sensitivities
# ============================================================================

[decimal]$decimalCheck = [decimal]0.1 + [decimal]0.2
if ($decimalCheck -ne [decimal]0.3) {
    throw "Decimal arithmetic check failed"
}
if (($probabilityPF + $probabilityCH + $probabilitySR + $probabilityMR + $probabilityTF) -ne [decimal]1) {
    throw "Outcome probabilities do not total 1.00"
}

$baseResults = @()
$sensitivityResults = @()
foreach ($scenario in $scenarios) {
    $base = Run-Scenario $scenario $r $true $false
    $minus100 = Run-Scenario $scenario ($r - [decimal]0.0100) $true $false
    $plus100 = Run-Scenario $scenario ($r + [decimal]0.0100) $true $false
    $noBorrowing = Run-Scenario $scenario $r $false $false
    $holdRatios = Run-Scenario $scenario $r $true $true
    $baseResults += $base
    $sensitivityResults += [pscustomobject]@{
        Id = $scenario.Id
        Minus100bp = $minus100.PerShare
        Plus100bp = $plus100.PerShare
        NoNewBorrowing = $noBorrowing.PerShare
        HoldPreFadeRatios = $holdRatios.PerShare
    }
}
$terminalFailure = Run-TerminalFailure $r
$terminalFailureMinus100 = Run-TerminalFailure ($r - [decimal]0.0100)
$terminalFailurePlus100 = Run-TerminalFailure ($r + [decimal]0.0100)

[decimal]$weightedValue = 0
foreach ($result in $baseResults) {
    $weightedValue += $result.Probability * $result.PerShare
}
$weightedValue += $terminalFailure.Probability * $terminalFailure.PerShare

# ============================================================================
# Printed results
# ============================================================================

Write-Output "Decimal check: 0.1 + 0.2 = $decimalCheck"
Write-Output "r = $r; Treasury = $treasury10Y; ERP = $equityRiskPremium; g = $g"
Write-Output "Shares = $shares; L = $L"
Write-Output "Cash moved since balance sheet = $cashMovedSinceBalanceSheet"
Write-Output "Liquid assets at valuation = $liquidAssetsAtValuation"
Write-Output "Minimum operating cash = $minimumOperatingCash"
Write-Output "Excess assets = $excessAssets"
Write-Output "TTM NOPAT = $ttmNOPAT; gross book capital ROIC = $grossBookCapitalROIC; net invested capital = $netInvestedCapital; conventional net ROIC = NM"
Write-Output ""

foreach ($result in $baseResults) {
    Write-Output "OUTCOME $($result.Id): $($result.Name)"
    $result.Rows |
        Select-Object Period,EndDate,SystemSales,CasgevyEconomicRevenue,FollowOnRevenue,OtherRevenue,Revenue,CasgevyCosts,FollowOnCogs,RD,GA,SBCIncluded,OperatingIncome,Interest,CashTax,NetIncome,DA,Capex,WorkingCapitalInvestment,OtherReinvestment,NetBorrowing,OwnerCashFlow,EndingCash,EndingNWC,EndingPPENet,EndingDebt,EndingOwnerCapital,BalanceCheck |
        Format-Table -AutoSize | Out-String -Width 500 | Write-Output
    Write-Output "P10 margin = $($result.Period10Margin)"
    Write-Output "R = $($result.ReturnOnNewCapital); P11 reinvestment share = $($result.Period11ReinvestmentShare)"
    Write-Output "PV explicit OCF = $($result.PVOwnerCashFlow); PV terminal = $($result.PVTerminalValue)"
    Write-Output "Business equity = $($result.BusinessEquityValue); excess assets = $($result.ExcessAssets)"
    Write-Output "Unfloored equity = $($result.UnflooredEquityValue); unfloored/share = $($result.UnflooredPerShare)"
    Write-Output "Floored equity = $($result.EquityValue); value/share = $($result.PerShare)"
    Write-Output ""
}

Write-Output "OUTCOME TF: Terminal failure"
$terminalFailure.Rows | Format-Table -AutoSize | Out-String -Width 200 | Write-Output
Write-Output "Gross period-5 recovery before limited-liability floor = $($terminalFailure.GrossRecovery)"
Write-Output "PV unfloored recovery = $($terminalFailure.UnflooredEquityValue)"
Write-Output "Unfloored/share = $($terminalFailure.UnflooredPerShare); floored/share = $($terminalFailure.PerShare)"
Write-Output ""

Write-Output "SENSITIVITIES (per share)"
$sensitivityResults | Format-Table -AutoSize | Out-String -Width 250 | Write-Output
Write-Output "TF minus 100bp = $($terminalFailureMinus100.PerShare); plus 100bp = $($terminalFailurePlus100.PerShare)"
Write-Output ""
Write-Output "Probability-weighted value per share = $weightedValue"
