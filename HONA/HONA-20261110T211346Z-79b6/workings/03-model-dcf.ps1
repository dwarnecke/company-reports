# HONA model-stage DCF arithmetic
# Valuation date: 2026-11-10
# Amounts are USD millions except ratios and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Common hurdle-rate inputs, newest values published on the valuation date.
[decimal]$treasury10Y = 0.0498      # U.S. Treasury, 2026-11-10
[decimal]$impliedErp = 0.0441       # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$r = $treasury10Y + $impliedErp
[decimal]$shares = 317.7
[decimal]$excessAssets = 558

# Latest 2026-09-26 balance sheet and operating-invested-capital construction.
[decimal]$totalAssets = 23032
[decimal]$debt0 = 15856
[decimal]$nonInterestLiabilities = 9665
[decimal]$investedCapital0 = $totalAssets - $excessAssets - $nonInterestLiabilities
[decimal]$L = $debt0 / $investedCapital0

# TTM segment and operating-balance-sheet starting points.
[decimal]$es0 = 7212
[decimal]$eps0 = 5610
[decimal]$cs0 = 5204
[decimal]$nwc0 = 2751
[decimal]$ppe0 = 2318
[decimal]$intangibles0 = 2239
[decimal]$goodwill0 = 3035
[decimal]$otherNetOperatingAssets0 = $investedCapital0 - $nwc0 - $ppe0 - $intangibles0 - $goodwill0

[string[]]$periodEnds = @(
    '2027-11-10','2028-11-10','2029-11-10','2030-11-10','2031-11-10',
    '2032-11-10','2033-11-10','2034-11-10','2035-11-10','2036-11-10'
)

function Get-DecimalFactor([decimal]$rate, [int]$years) {
    [decimal]$factor = 1
    if ($years -gt 0) {
        1..$years | ForEach-Object { $factor = $factor * (1 + $rate) }
    }
    return $factor
}

# Required known-value check before the material calculations.
[decimal]$known = 100 * (Get-DecimalFactor -rate 0.10 -years 2)
if ($known -ne 121) { throw "Decimal arithmetic check failed: $known" }
if ($r -ne 0.0939) { throw "Hurdle-rate addition failed: $r" }

function D([object]$x) { return [decimal]$x }
function Positive([decimal]$x) { if ($x -gt 0) { return $x }; return [decimal]0 }

function New-Config {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal]$TerminalGrowth,
        [object[]]$EsGrowth,
        [object[]]$EpsGrowth,
        [object[]]$CsGrowth,
        [object[]]$EsMargin,
        [object[]]$EpsMargin,
        [object[]]$CsMargin,
        [object[]]$CorporateRatio,
        [object[]]$DandARatio,
        [object[]]$CapexRatio,
        [object[]]$NwcRatio,
        [object[]]$ExtraOtherRatio,
        [object[]]$InterestRate,
        [object[]]$TaxRate,
        [object[]]$EnvironmentExpense,
        [object[]]$TransactionExpense,
        [object[]]$TrademarkExpense,
        [object[]]$PensionIncome,
        [object[]]$SupplierGapClosed,
        [object[]]$PastDueGrowth,
        [object[]]$MultiSource,
        [object[]]$AftermarketUnconstrained,
        [object[]]$FranchiseTrigger,
        [object[]]$DefaultTrigger
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; TerminalGrowth=$TerminalGrowth
        EsGrowth=$EsGrowth; EpsGrowth=$EpsGrowth; CsGrowth=$CsGrowth
        EsMargin=$EsMargin; EpsMargin=$EpsMargin; CsMargin=$CsMargin
        CorporateRatio=$CorporateRatio; DandARatio=$DandARatio; CapexRatio=$CapexRatio
        NwcRatio=$NwcRatio; ExtraOtherRatio=$ExtraOtherRatio; InterestRate=$InterestRate
        TaxRate=$TaxRate; EnvironmentExpense=$EnvironmentExpense
        TransactionExpense=$TransactionExpense; TrademarkExpense=$TrademarkExpense
        PensionIncome=$PensionIncome; SupplierGapClosed=$SupplierGapClosed
        PastDueGrowth=$PastDueGrowth; MultiSource=$MultiSource
        AftermarketUnconstrained=$AftermarketUnconstrained
        FranchiseTrigger=$FranchiseTrigger; DefaultTrigger=$DefaultTrigger
    }
}

$commonTransaction = @(150,50,0,0,0,0,0,0,0,0)
$commonTrademark = @(225,225,225,225,150,0,0,0,0,0)
$commonPension = @(150,150,150,150,150,150,150,150,150,150)

$o1 = New-Config -Id 'O1' -Name 'Installed-base unlock' -Probability 0.30 -TerminalGrowth 0.0275 `
    -EsGrowth @(0.070,0.080,0.075,0.070,0.065,0.055,0.048,0.042,0.037,0.032) `
    -EpsGrowth @(0.090,0.100,0.090,0.080,0.070,0.060,0.052,0.046,0.040,0.035) `
    -CsGrowth @(0.070,0.090,0.085,0.080,0.075,0.065,0.057,0.050,0.044,0.038) `
    -EsMargin @(0.300,0.310,0.315,0.320,0.320,0.318,0.315,0.312,0.310,0.308) `
    -EpsMargin @(0.150,0.175,0.200,0.220,0.230,0.235,0.235,0.235,0.233,0.230) `
    -CsMargin @(0.280,0.285,0.290,0.295,0.300,0.300,0.298,0.295,0.293,0.290) `
    -CorporateRatio @(0.009,0.0085,0.008,0.0075,0.007,0.007,0.007,0.007,0.007,0.007) `
    -DandARatio @(0.027,0.029,0.030,0.030,0.029,0.028,0.027,0.027,0.027,0.027) `
    -CapexRatio @(0.037,0.040,0.038,0.033,0.030,0.030,0.030,0.030,0.030,0.030) `
    -NwcRatio @(0.160,0.165,0.160,0.155,0.150,0.145,0.142,0.140,0.140,0.140) `
    -ExtraOtherRatio @(0.006,0.006,0.005,0.004,0.003,0.002,0.002,0.002,0.002,0.002) `
    -InterestRate @(0.0505,0.0520,0.0535,0.0535,0.0535,0.0535,0.0535,0.0535,0.0535,0.0535) `
    -TaxRate @(0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19) `
    -EnvironmentExpense @(100,100,100,100,100,100,100,100,100,100) `
    -TransactionExpense $commonTransaction -TrademarkExpense $commonTrademark -PensionIncome $commonPension `
    -SupplierGapClosed @(35,60,80,90,95,95,95,95,95,95) `
    -PastDueGrowth @(5,0,-5,-7,-8,-5,-3,-2,0,0) `
    -MultiSource @(38,45,50,55,58,60,62,63,64,65) `
    -AftermarketUnconstrained @(0,0,1,1,1,1,1,1,1,1) `
    -FranchiseTrigger @(0,0,0,0,0,0,0,0,0,0) -DefaultTrigger @(0,0,0,0,0,0,0,0,0,0)

$o2 = New-Config -Id 'O2' -Name 'Costly capacity' -Probability 0.53 -TerminalGrowth 0.0225 `
    -EsGrowth @(0.050,0.055,0.050,0.045,0.045,0.040,0.037,0.034,0.031,0.029) `
    -EpsGrowth @(0.060,0.065,0.055,0.050,0.045,0.040,0.037,0.034,0.031,0.029) `
    -CsGrowth @(0.040,0.050,0.050,0.045,0.040,0.038,0.035,0.032,0.030,0.028) `
    -EsMargin @(0.295,0.300,0.302,0.303,0.302,0.300,0.298,0.296,0.294,0.292) `
    -EpsMargin @(0.140,0.155,0.170,0.180,0.185,0.187,0.186,0.184,0.182,0.180) `
    -CsMargin @(0.275,0.278,0.280,0.282,0.283,0.282,0.280,0.278,0.276,0.274) `
    -CorporateRatio @(0.009,0.009,0.009,0.009,0.009,0.009,0.009,0.009,0.009,0.009) `
    -DandARatio @(0.027,0.029,0.030,0.030,0.029,0.028,0.027,0.027,0.027,0.027) `
    -CapexRatio @(0.038,0.042,0.040,0.037,0.034,0.032,0.030,0.030,0.030,0.030) `
    -NwcRatio @(0.165,0.170,0.170,0.168,0.165,0.162,0.160,0.160,0.160,0.160) `
    -ExtraOtherRatio @(0.008,0.009,0.009,0.008,0.006,0.005,0.004,0.004,0.004,0.004) `
    -InterestRate @(0.0505,0.0525,0.0550,0.0575,0.0600,0.0600,0.0600,0.0600,0.0600,0.0600) `
    -TaxRate @(0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19) `
    -EnvironmentExpense @(100,110,120,120,120,120,120,120,120,120) `
    -TransactionExpense $commonTransaction -TrademarkExpense $commonTrademark -PensionIncome $commonPension `
    -SupplierGapClosed @(30,45,60,70,75,80,82,84,85,85) `
    -PastDueGrowth @(8,5,3,1,0,0,-1,-1,0,0) `
    -MultiSource @(36,42,48,52,55,57,59,60,61,62) `
    -AftermarketUnconstrained @(0,0,0,1,1,1,1,1,1,1) `
    -FranchiseTrigger @(0,0,0,0,0,0,0,0,0,0) -DefaultTrigger @(0,0,0,0,0,0,0,0,0,0)

$o3 = New-Config -Id 'O3' -Name 'Franchise erosion' -Probability 0.15 -TerminalGrowth 0.0100 `
    -EsGrowth @(0.030,0.010,-0.020,-0.040,-0.030,-0.010,0.000,0.010,0.015,0.020) `
    -EpsGrowth @(0.020,0.000,-0.030,-0.050,-0.040,-0.020,0.000,0.005,0.010,0.015) `
    -CsGrowth @(0.020,0.000,-0.020,-0.040,-0.030,-0.010,0.000,0.005,0.010,0.015) `
    -EsMargin @(0.280,0.270,0.250,0.230,0.220,0.220,0.225,0.230,0.235,0.240) `
    -EpsMargin @(0.110,0.100,0.080,0.060,0.050,0.050,0.060,0.070,0.080,0.090) `
    -CsMargin @(0.260,0.250,0.230,0.210,0.200,0.200,0.210,0.220,0.230,0.240) `
    -CorporateRatio @(0.010,0.011,0.012,0.013,0.014,0.015,0.015,0.014,0.013,0.012) `
    -DandARatio @(0.027,0.028,0.029,0.029,0.028,0.027,0.026,0.025,0.025,0.025) `
    -CapexRatio @(0.035,0.030,0.025,0.020,0.018,0.018,0.020,0.022,0.024,0.025) `
    -NwcRatio @(0.170,0.180,0.190,0.200,0.200,0.190,0.185,0.180,0.180,0.180) `
    -ExtraOtherRatio @(0.012,0.015,0.020,0.025,0.025,0.020,0.015,0.012,0.010,0.010) `
    -InterestRate @(0.055,0.060,0.065,0.070,0.075,0.080,0.080,0.080,0.080,0.080) `
    -TaxRate @(0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20) `
    -EnvironmentExpense @(120,150,200,250,250,225,200,180,160,150) `
    -TransactionExpense $commonTransaction -TrademarkExpense $commonTrademark -PensionIncome $commonPension `
    -SupplierGapClosed @(20,25,20,15,15,20,25,30,35,40) `
    -PastDueGrowth @(10,15,20,25,20,15,10,5,3,2) `
    -MultiSource @(35,38,40,42,44,45,46,47,48,49) `
    -AftermarketUnconstrained @(0,0,0,0,0,0,0,0,0,0) `
    -FranchiseTrigger @(0,0,0,1,1,1,1,1,1,1) -DefaultTrigger @(0,0,0,0,0,0,0,0,0,0)

function Get-CoreScenario {
    param(
        [pscustomobject]$Config,
        [decimal]$DiscountRate,
        [bool]$ZeroBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal]$es = $es0; [decimal]$eps = $eps0; [decimal]$cs = $cs0
    [decimal]$openingNwc = $nwc0; [decimal]$ppe = $ppe0; [decimal]$intangibles = $intangibles0
    [decimal]$otherNetAssets = $otherNetOperatingAssets0; [decimal]$debt = $debt0
    [decimal]$pvFlows = 0; [decimal]$discountFactor = 1
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        # P4 (ending 2030-11-10) is the last explicit pre-fade year.
        $ratioIndex = if ($HoldPreFadeRatios -and $i -ge 4) { 3 } else { $i }
        $es = $es * (1 + (D $Config.EsGrowth[$i]))
        $eps = $eps * (1 + (D $Config.EpsGrowth[$i]))
        $cs = $cs * (1 + (D $Config.CsGrowth[$i]))
        [decimal]$revenue = $es + $eps + $cs
        [decimal]$esProfit = $es * (D $Config.EsMargin[$ratioIndex])
        [decimal]$epsProfit = $eps * (D $Config.EpsMargin[$ratioIndex])
        [decimal]$csProfit = $cs * (D $Config.CsMargin[$ratioIndex])
        [decimal]$corporate = $revenue * (D $Config.CorporateRatio[$ratioIndex])
        [decimal]$adjustedEbit = $esProfit + $epsProfit + $csProfit - $corporate
        [decimal]$acquisitionAmortization = $revenue * 0.005
        [decimal]$sbc = $revenue * 0.0061
        [decimal]$environment = D $Config.EnvironmentExpense[$ratioIndex]
        [decimal]$transaction = D $Config.TransactionExpense[$ratioIndex]
        [decimal]$trademark = D $Config.TrademarkExpense[$ratioIndex]
        [decimal]$pension = D $Config.PensionIncome[$ratioIndex]
        [decimal]$ebit = $adjustedEbit - $acquisitionAmortization - $sbc - $environment - $transaction - $trademark + $pension
        [decimal]$interest = $debt * (D $Config.InterestRate[$i])
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = (Positive $pretax) * (D $Config.TaxRate[$ratioIndex])
        [decimal]$netIncome = $pretax - $tax
        [decimal]$nci = (Positive $netIncome) * 0.017
        [decimal]$commonNetIncome = $netIncome - $nci
        [decimal]$dandA = $revenue * (D $Config.DandARatio[$ratioIndex])
        [decimal]$capex = $revenue * (D $Config.CapexRatio[$ratioIndex])
        [decimal]$endingNwc = $revenue * (D $Config.NwcRatio[$ratioIndex])
        [decimal]$workingCapitalInvestment = $endingNwc - $openingNwc
        # Remove the after-tax common share of noncash pension income, then add
        # the outcome-specific supplier/environmental cash requirement.
        [decimal]$pensionCashAdjustment = $pension * (1 - (D $Config.TaxRate[$ratioIndex])) * (1 - 0.017)
        [decimal]$otherReinvestment = $pensionCashAdjustment + $revenue * (D $Config.ExtraOtherRatio[$ratioIndex])
        [decimal]$netInvestment = $capex - $dandA + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($ZeroBorrowing) { 0 } else { $L * $netInvestment }
        [decimal]$preBorrowOwnerCash = $commonNetIncome + $dandA - $capex - $workingCapitalInvestment - $otherReinvestment
        [decimal]$ownerCash = $preBorrowOwnerCash + $netBorrowing
        [decimal]$companyFcfProxy = $preBorrowOwnerCash + $sbc + $nci
        [decimal]$nopat = $ebit * (1 - (D $Config.TaxRate[$ratioIndex]))

        [decimal]$openingDebt = $debt
        $debt = $debt + $netBorrowing
        $ppe = $ppe + (0.75 * $capex) - (0.60 * $dandA)
        $intangibles = $intangibles + (0.25 * $capex) - (0.40 * $dandA)
        $otherNetAssets = $otherNetAssets + $otherReinvestment
        [decimal]$investedCapital = $endingNwc + $ppe + $intangibles + $goodwill0 + $otherNetAssets
        $discountFactor = $discountFactor * (1 + $DiscountRate)
        [decimal]$pv = $ownerCash / $discountFactor
        $pvFlows = $pvFlows + $pv

        [bool]$o1Pass = ($i -ge 3) -and ((D $Config.SupplierGapClosed[$i]) -ge 80) -and `
            ((D $Config.PastDueGrowth[$i]) -le 0) -and ((D $Config.MultiSource[$i]) -ge 50) -and `
            ((D $Config.AftermarketUnconstrained[$i]) -eq 1) -and ($revenue -ge 23687) -and `
            ($adjustedEbit -ge 6500) -and ($companyFcfProxy -ge 4000)
        [bool]$o3Pass = ($i -ge 3) -and ((D $Config.FranchiseTrigger[$i]) -eq 1)
        [bool]$o4Pass = ((D $Config.DefaultTrigger[$i]) -eq 1)
        [bool]$o2Pass = (-not $o4Pass) -and (-not $o3Pass) -and (-not $o1Pass)

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$periodEnds[$i]; ESRevenue=$es; EPSRevenue=$eps; CSRevenue=$cs
            Revenue=$revenue; ESProfit=$esProfit; EPSProfit=$epsProfit; CSProfit=$csProfit
            Corporate=$corporate; AdjustedEBIT=$adjustedEbit; AcquisitionAmortization=$acquisitionAmortization
            SBC=$sbc; Environment=$environment; Transaction=$transaction; Trademark=$trademark
            PensionIncome=$pension; EBIT=$ebit; OpeningDebt=$openingDebt; Interest=$interest
            Pretax=$pretax; Tax=$tax; NCI=$nci; CommonNetIncome=$commonNetIncome
            DandA=$dandA; Capex=$capex; EndingNWC=$endingNwc
            WorkingCapitalInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            PreBorrowOwnerCash=$preBorrowOwnerCash; CompanyFcfProxy=$companyFcfProxy
            Debt=$debt; PPandE=$ppe; Intangibles=$intangibles; Goodwill=$goodwill0
            OtherNetOperatingAssets=$otherNetAssets; InvestedCapital=$investedCapital; NOPAT=$nopat
            DiscountFactor=$discountFactor; PV=$pv; SupplierGapClosed=(D $Config.SupplierGapClosed[$i])
            PastDueGrowth=(D $Config.PastDueGrowth[$i]); MultiSource=(D $Config.MultiSource[$i])
            AftermarketUnconstrained=(D $Config.AftermarketUnconstrained[$i])
            FranchiseTrigger=(D $Config.FranchiseTrigger[$i]); DefaultTrigger=(D $Config.DefaultTrigger[$i])
            O1Pass=[int]$o1Pass; O2Pass=[int]$o2Pass; O3Pass=[int]$o3Pass; O4Pass=[int]$o4Pass
        }
        $openingNwc = $endingNwc
    }

    $last = $rows[-1]
    [decimal]$g = $Config.TerminalGrowth
    [decimal]$terminalRevenue = (D $last.Revenue) * (1 + $g)
    [decimal]$terminalEs = (D $last.ESRevenue) * (1 + $g)
    [decimal]$terminalEps = (D $last.EPSRevenue) * (1 + $g)
    [decimal]$terminalCs = (D $last.CSRevenue) * (1 + $g)
    $terminalRatioIndex = if ($HoldPreFadeRatios) { 3 } else { 9 }
    [decimal]$terminalAdjustedEbit = $terminalEs * (D $Config.EsMargin[$terminalRatioIndex]) + `
        $terminalEps * (D $Config.EpsMargin[$terminalRatioIndex]) + `
        $terminalCs * (D $Config.CsMargin[$terminalRatioIndex]) - `
        $terminalRevenue * (D $Config.CorporateRatio[$terminalRatioIndex])
    [decimal]$terminalAcqAmort = $terminalRevenue * 0.005
    [decimal]$terminalSbc = $terminalRevenue * 0.0061
    [decimal]$terminalEnvironment = D $Config.EnvironmentExpense[$terminalRatioIndex]
    [decimal]$terminalPension = D $Config.PensionIncome[$terminalRatioIndex]
    [decimal]$terminalEbit = $terminalAdjustedEbit - $terminalAcqAmort - $terminalSbc - $terminalEnvironment + $terminalPension
    [decimal]$terminalInterest = (D $last.Debt) * (D $Config.InterestRate[9])
    [decimal]$terminalPretax = $terminalEbit - $terminalInterest
    [decimal]$terminalTax = (Positive $terminalPretax) * (D $Config.TaxRate[$terminalRatioIndex])
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax
    [decimal]$terminalNci = (Positive $terminalNetIncome) * 0.017
    [decimal]$terminalCommonNetIncome = $terminalNetIncome - $terminalNci
    [decimal]$terminalDandA = $terminalRevenue * (D $Config.DandARatio[$terminalRatioIndex])
    [decimal]$terminalCapex = $terminalRevenue * (D $Config.CapexRatio[$terminalRatioIndex])
    [decimal]$terminalNwc = $terminalRevenue * (D $Config.NwcRatio[$terminalRatioIndex])
    [decimal]$terminalWcInvestment = $terminalNwc - (D $last.EndingNWC)
    [decimal]$terminalPensionCashAdjustment = $terminalPension * (1 - (D $Config.TaxRate[$terminalRatioIndex])) * (1 - 0.017)
    [decimal]$terminalOtherReinvestment = $terminalPensionCashAdjustment + $terminalRevenue * (D $Config.ExtraOtherRatio[$terminalRatioIndex])
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDandA + $terminalWcInvestment + $terminalOtherReinvestment
    [decimal]$terminalNetBorrowing = if ($ZeroBorrowing) { 0 } else { $L * $terminalNetInvestment }
    [decimal]$terminalOwnerCash = $terminalCommonNetIncome + $terminalDandA - $terminalCapex - `
        $terminalWcInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
    [decimal]$terminalNopat = $terminalEbit * (1 - (D $Config.TaxRate[$terminalRatioIndex]))
    [decimal]$terminalPpe = (D $last.PPandE) + 0.75*$terminalCapex - 0.60*$terminalDandA
    [decimal]$terminalIntangibles = (D $last.Intangibles) + 0.25*$terminalCapex - 0.40*$terminalDandA
    [decimal]$terminalOtherNetAssets = (D $last.OtherNetOperatingAssets) + $terminalOtherReinvestment
    [decimal]$terminalInvestedCapital = $terminalNwc + $terminalPpe + $terminalIntangibles + $goodwill0 + $terminalOtherNetAssets
    [decimal]$terminalValue = $terminalOwnerCash / ($DiscountRate - $g)
    [decimal]$pvTerminal = $terminalValue / (D $last.DiscountFactor)
    [decimal]$unflooredEquity = $pvFlows + $pvTerminal + $excessAssets
    [decimal]$unflooredPerShare = $unflooredEquity / $shares
    [decimal]$perShare = if ($unflooredPerShare -gt 0) { $unflooredPerShare } else { 0 }
    [decimal]$terminalReinvestmentRate = $terminalNetInvestment / $terminalNopat
    [decimal]$impliedRonic = $g / $terminalReinvestmentRate
    [decimal]$balanceSheetRonic = ($terminalNopat - (D $last.NOPAT)) / ($terminalInvestedCapital - (D $last.InvestedCapital))

    return [pscustomobject]@{
        Config=$Config; Rows=$rows; PVFlows=$pvFlows; TerminalRevenue=$terminalRevenue
        TerminalAdjustedEBIT=$terminalAdjustedEbit; TerminalEBIT=$terminalEbit
        TerminalCommonNetIncome=$terminalCommonNetIncome; TerminalDandA=$terminalDandA
        TerminalCapex=$terminalCapex; TerminalNWC=$terminalNwc
        TerminalWCInvestment=$terminalWcInvestment; TerminalOtherReinvestment=$terminalOtherReinvestment
        TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalNOPAT=$terminalNopat
        TerminalInvestedCapital=$terminalInvestedCapital; TerminalValue=$terminalValue
        PVTerminal=$pvTerminal; UnflooredEquity=$unflooredEquity
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
        TerminalReinvestmentRate=$terminalReinvestmentRate; ImpliedRONIC=$impliedRonic
        BalanceSheetRONIC=$balanceSheetRonic
    }
}

function Get-FullScenario([pscustomobject]$Config) {
    $base = Get-CoreScenario -Config $Config -DiscountRate $r
    $zero = Get-CoreScenario -Config $Config -DiscountRate $r -ZeroBorrowing $true
    $lowRate = Get-CoreScenario -Config $Config -DiscountRate ($r - 0.01)
    $highRate = Get-CoreScenario -Config $Config -DiscountRate ($r + 0.01)
    $preFade = Get-CoreScenario -Config $Config -DiscountRate $r -HoldPreFadeRatios $true
    return [pscustomobject]@{Base=$base; ZeroBorrowing=$zero; LowRate=$lowRate; HighRate=$highRate; PreFade=$preFade}
}

$results = @(
    (Get-FullScenario $o1),
    (Get-FullScenario $o2),
    (Get-FullScenario $o3)
)

# Period 1 is November 11, 2026 through November 10, 2027.  Its first
# 51 days are the unelapsed part of calendar Q4 2026 and the other 314 days
# are calendar 2027 (273 days through Q3 and 41 days of Q4).
[decimal]$daysInYear = 365
[decimal]$daysRemaining2026 = 51
[decimal]$days2027ThroughQ3 = 273
[decimal]$days2027Q4 = 41
[decimal]$guidanceRevenueAnnual = 18496.5 # midpoint derived from 2025 normalized $17.7B and 4%-5%
[decimal]$guidanceAdjustedEbitAnnual = 4400
[decimal]$guidanceCapexAnnual = 650
[decimal]$runRateDandAAnnual = 488

# O4 is valued on the restructuring mechanism: the signed first dividend, then
# equity funding of debt principal that cannot be refinanced, and zero recovery.
[decimal[]]$o4Flows = @(126.8,-1251,-1751,0,0,0,0,0,0,0)
function Get-O4Value([decimal]$DiscountRate) {
    [decimal]$factor=1; [decimal]$pv=0
    for ($i=0; $i -lt 10; $i++) {
        $factor=$factor*(1+$DiscountRate)
        $pv=$pv+$o4Flows[$i]/$factor
    }
    [decimal]$unflooredEquity=$pv+$excessAssets
    [decimal]$unflooredPerShare=$unflooredEquity/$shares
    [decimal]$perShare=if($unflooredPerShare -gt 0){$unflooredPerShare}else{0}
    return [pscustomobject]@{PVFlows=$pv;UnflooredEquity=$unflooredEquity;UnflooredPerShare=$unflooredPerShare;PerShare=$perShare}
}
$o4Base=Get-O4Value $r
$o4Low=Get-O4Value ($r-0.01)
$o4High=Get-O4Value ($r+0.01)

Write-Output ('CONSTANTS|known={0}|Treasury={1}|ERP={2}|r={3}|assets={4}|noninterest_liabilities={5}|IC={6}|debt={7}|L={8}|shares={9}|excess={10}|other_net_assets={11}' -f `
    $known,$treasury10Y,$impliedErp,$r,$totalAssets,$nonInterestLiabilities,$investedCapital0,$debt0,$L,$shares,$excessAssets,$otherNetOperatingAssets0)

foreach($result in $results){
    $b=$result.Base
    Write-Output ('SUMMARY|{0}|{1}|prob={2}|pv_flows={3:N3}|pv_terminal={4:N3}|excess={5:N3}|equity={6:N3}|value={7:N4}|unfloored={8:N4}|zero_borrow={9:N4}|r_minus_100={10:N4}|r_plus_100={11:N4}|prefade={12:N4}' -f `
        $b.Config.Id,$b.Config.Name,$b.Config.Probability,$b.PVFlows,$b.PVTerminal,$excessAssets,$b.UnflooredEquity,$b.PerShare,$b.UnflooredPerShare,$result.ZeroBorrowing.PerShare,$result.LowRate.PerShare,$result.HighRate.PerShare,$result.PreFade.PerShare)
    $p1=$b.Rows[0]
    [decimal]$currentRevenue=$guidanceRevenueAnnual*$daysRemaining2026/$daysInYear
    [decimal]$currentAdjustedEbit=$guidanceAdjustedEbitAnnual*$daysRemaining2026/$daysInYear
    [decimal]$currentCapex=$guidanceCapexAnnual*$daysRemaining2026/$daysInYear
    [decimal]$currentDandA=$runRateDandAAnnual*$daysRemaining2026/$daysInYear
    [decimal]$annual2027Revenue=((D $p1.Revenue)-$currentRevenue)*$daysInYear/($days2027ThroughQ3+$days2027Q4)
    [decimal]$annual2027AdjustedEbit=((D $p1.AdjustedEBIT)-$currentAdjustedEbit)*$daysInYear/($days2027ThroughQ3+$days2027Q4)
    [decimal]$annual2027Capex=((D $p1.Capex)-$currentCapex)*$daysInYear/($days2027ThroughQ3+$days2027Q4)
    [decimal]$annual2027DandA=((D $p1.DandA)-$currentDandA)*$daysInYear/($days2027ThroughQ3+$days2027Q4)
    Write-Output ('P1_COMPONENT|{0}|Q4_2026_REMAINING_51D|revenue={1:N3}|adj_ebit={2:N3}|capex={3:N3}|D&A={4:N3}|margin={5:P3}' -f $b.Config.Id,$currentRevenue,$currentAdjustedEbit,$currentCapex,$currentDandA,($currentAdjustedEbit/$currentRevenue))
    Write-Output ('P1_COMPONENT|{0}|2027_Q1_Q3_273D|revenue={1:N3}|adj_ebit={2:N3}|capex={3:N3}|D&A={4:N3}|margin={5:P3}' -f $b.Config.Id,($annual2027Revenue*$days2027ThroughQ3/$daysInYear),($annual2027AdjustedEbit*$days2027ThroughQ3/$daysInYear),($annual2027Capex*$days2027ThroughQ3/$daysInYear),($annual2027DandA*$days2027ThroughQ3/$daysInYear),($annual2027AdjustedEbit/$annual2027Revenue))
    Write-Output ('P1_COMPONENT|{0}|2027_Q4_FIRST_41D|revenue={1:N3}|adj_ebit={2:N3}|capex={3:N3}|D&A={4:N3}|margin={5:P3}' -f $b.Config.Id,($annual2027Revenue*$days2027Q4/$daysInYear),($annual2027AdjustedEbit*$days2027Q4/$daysInYear),($annual2027Capex*$days2027Q4/$daysInYear),($annual2027DandA*$days2027Q4/$daysInYear),($annual2027AdjustedEbit/$annual2027Revenue))
    Write-Output ('PERIOD|ID|P|END|ES_REV|EPS_REV|CS_REV|REVENUE|ADJ_EBIT|EBIT|OPEN_DEBT|INTEREST|PRETAX|TAX|NCI|NI_COMMON|D&A|CAPEX|END_NWC|WC_INV|OTHER_REINV|NET_INV|NET_BORROW|OWNER_CASH|PREBORROW_OCF|FCF_PROXY|END_DEBT|PP&E|INTANG|OTHER_NET_ASSETS|IC|NOPAT|DF|PV')
    foreach($x in $b.Rows){
        Write-Output ('PERIOD|{0}|{1}|{2}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}|{9:N3}|{10:N3}|{11:N3}|{12:N3}|{13:N3}|{14:N3}|{15:N3}|{16:N3}|{17:N3}|{18:N3}|{19:N3}|{20:N3}|{21:N3}|{22:N3}|{23:N3}|{24:N3}|{25:N3}|{26:N3}|{27:N3}|{28:N3}|{29:N3}|{30:N3}|{31:N6}|{32:N3}' -f `
            $b.Config.Id,$x.Period,$x.EndDate,$x.ESRevenue,$x.EPSRevenue,$x.CSRevenue,$x.Revenue,$x.AdjustedEBIT,$x.EBIT,$x.OpeningDebt,$x.Interest,$x.Pretax,$x.Tax,$x.NCI,$x.CommonNetIncome,$x.DandA,$x.Capex,$x.EndingNWC,$x.WorkingCapitalInvestment,$x.OtherReinvestment,$x.NetInvestment,$x.NetBorrowing,$x.OwnerCash,$x.PreBorrowOwnerCash,$x.CompanyFcfProxy,$x.Debt,$x.PPandE,$x.Intangibles,$x.OtherNetOperatingAssets,$x.InvestedCapital,$x.NOPAT,$x.DiscountFactor,$x.PV)
    }
    Write-Output ('TERMINAL|{0}|g={1:P3}|revenue={2:N3}|adj_ebit={3:N3}|ebit={4:N3}|ni_common={5:N3}|D&A={6:N3}|capex={7:N3}|NWC={8:N3}|WC_inv={9:N3}|other_reinv={10:N3}|net_inv={11:N3}|net_borrow={12:N3}|owner_cash={13:N3}|NOPAT={14:N3}|IC={15:N3}|reinv_rate={16:P3}|implied_RONIC={17:P3}|BS_RONIC={18:P3}|TV={19:N3}|PV_TV={20:N3}' -f `
        $b.Config.Id,$b.Config.TerminalGrowth,$b.TerminalRevenue,$b.TerminalAdjustedEBIT,$b.TerminalEBIT,$b.TerminalCommonNetIncome,$b.TerminalDandA,$b.TerminalCapex,$b.TerminalNWC,$b.TerminalWCInvestment,$b.TerminalOtherReinvestment,$b.TerminalNetInvestment,$b.TerminalNetBorrowing,$b.TerminalOwnerCash,$b.TerminalNOPAT,$b.TerminalInvestedCapital,$b.TerminalReinvestmentRate,$b.ImpliedRONIC,$b.BalanceSheetRONIC,$b.TerminalValue,$b.PVTerminal)
    Write-Output ('TEST|ID|P|END|GAP_CLOSED|PASTDUE_GROWTH|MULTISOURCE|AFTERMARKET_OK|REVENUE|ADJ_EBIT|FCF_PROXY|FRANCHISE|DEFAULT|O1_PASS|O2_PASS|O3_PASS|O4_PASS')
    foreach($x in $b.Rows){
        Write-Output ('TEST|{0}|{1}|{2}|{3:N1}|{4:N1}|{5:N1}|{6:N0}|{7:N1}|{8:N1}|{9:N1}|{10:N0}|{11:N0}|{12}|{13}|{14}|{15}' -f `
            $b.Config.Id,$x.Period,$x.EndDate,$x.SupplierGapClosed,$x.PastDueGrowth,$x.MultiSource,$x.AftermarketUnconstrained,$x.Revenue,$x.AdjustedEBIT,$x.CompanyFcfProxy,$x.FranchiseTrigger,$x.DefaultTrigger,$x.O1Pass,$x.O2Pass,$x.O3Pass,$x.O4Pass)
    }
}

Write-Output ('SUMMARY|O4|Restructuring|prob=0.02|pv_flows={0:N3}|pv_terminal=0.000|excess={1:N3}|equity={2:N3}|value={3:N4}|unfloored={4:N4}|zero_borrow={3:N4}|r_minus_100={5:N4}|r_plus_100={6:N4}|prefade=NA' -f $o4Base.PVFlows,$excessAssets,$o4Base.UnflooredEquity,$o4Base.PerShare,$o4Base.UnflooredPerShare,$o4Low.PerShare,$o4High.PerShare)
Write-Output 'O4_SCHEDULE|P|END|COMMON_RECEIPT_OR_FUNDING|DEFAULT_FLAG|O4_PASS'
for($i=0;$i -lt 10;$i++){
    [int]$default=if($i -ge 1){1}else{0}
    Write-Output ('O4_SCHEDULE|{0}|{1}|{2:N3}|{3}|{3}' -f ($i+1),$periodEnds[$i],$o4Flows[$i],$default)
}

[decimal]$weighted = 0
foreach($result in $results){ $weighted += (D $result.Base.Config.Probability) * (D $result.Base.PerShare) }
$weighted += 0.02 * $o4Base.PerShare
Write-Output ('WEIGHTED|{0:N4}' -f $weighted)
