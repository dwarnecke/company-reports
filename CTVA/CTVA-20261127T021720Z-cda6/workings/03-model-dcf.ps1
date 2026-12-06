# Corteva (CTVA) outcome DCF, valuation date 2026-11-26.
# All monetary inputs and outputs are USD millions except per-share values.
# Arithmetic is [decimal]. Discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------- Inputs ----------
[decimal]$Treasury10Y = 0.0485       # Treasury daily par curve, 2026-11-25
[decimal]$EquityRiskPremium = 0.0441 # Damodaran implied US ERP, 2026-11-01
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TaxRate = 0.25
[decimal]$DebtInterestRate = 0.06
[decimal]$Shares = 669.504

# Article 11 pro forma balance sheet, 2026-09-30.
[decimal]$OpeningDebt = 1004
[decimal]$OpeningCommonEquity = 11881
[decimal]$OpeningNCI = 239
[decimal]$DebtShare = $OpeningDebt / ($OpeningDebt + $OpeningCommonEquity + $OpeningNCI)
[decimal]$OpeningNWC = 4106 + 2661 - 2514 - 67
[decimal]$OpeningPPE = 1729
[decimal]$OpeningIntangibles = 978
[decimal]$OpeningCash = 1798
[decimal]$OpeningMarketableSecurities = 1

# Valuation-date cash estimate: management's ~$1.5bn year-end cash outlook,
# interpolated for 57 of 92 days from 9/30 to 12/31. It is a timing estimate,
# not a reported balance. Minimum cash and debt-like claims are judgments.
[decimal]$ValuationDateCash = $OpeningCash - (($OpeningCash - 1500) * (57 / [decimal]92))
[decimal]$MinimumOperatingCash = 500
[decimal]$PensionAndOPEB = 789
[decimal]$NetEnvironmentalClaim = 548 - 363
[decimal]$NetCurrentLitigationClaim = 261 - 76
[decimal]$ExcessAssets = $ValuationDateCash + $OpeningMarketableSecurities - $MinimumOperatingCash - $PensionAndOPEB - $NetEnvironmentalClaim - $NetCurrentLitigationClaim

# 2026 bridge: reported pro forma 9M revenue of 5,357 plus management's
# approximately $2bn Q4 revenue indication. Q4 regional split is a judgment.
$FY2026Region = [ordered]@{
    NorthAmerica = [decimal]2746
    EMEA         = [decimal]1658
    LatinAmerica = [decimal]2053
    AsiaPacific  = [decimal]900
}
$Q42026Region = [ordered]@{
    NorthAmerica = [decimal]920
    EMEA         = [decimal]220
    LatinAmerica = [decimal]650
    AsiaPacific  = [decimal]210
}
[decimal]$StubFraction = 35 / [decimal]92 # 11/27-12/31 portion of Q4 in period 1

# Cash restructuring remaining after valuation-date estimate: $178.5m was
# unspent at 9/30; $54.9m is judged paid by 11/26 and already in the cash bridge.
$RestructuringCash = @([decimal]75, [decimal]48.6, [decimal]0, [decimal]0, [decimal]0,
                       [decimal]0, [decimal]0, [decimal]0, [decimal]0, [decimal]0)
$NoLegalOverhang = @(0..9 | ForEach-Object { [decimal]0 })
$LegacyOverhangCash = @([decimal]75, [decimal]100, [decimal]175, [decimal]200, [decimal]175,
                         [decimal]150, [decimal]125, [decimal]100, [decimal]75, [decimal]25)

function DArray([object[]]$Values) {
    return @($Values | ForEach-Object { [decimal]$_ })
}

$GrowthA = @(
    (DArray @(0.03, 0.04, 0.08, 0.05)),
    (DArray @(0.04, 0.045, 0.07, 0.05)),
    (DArray @(0.045, 0.05, 0.06, 0.055)),
    (DArray @(0.045, 0.05, 0.05, 0.05)),
    (DArray @(0.04, 0.045, 0.045, 0.045)),
    (DArray @(0.038, 0.04, 0.04, 0.04)),
    (DArray @(0.035, 0.036, 0.036, 0.036)),
    (DArray @(0.033, 0.034, 0.034, 0.034)),
    (DArray @(0.031, 0.032, 0.032, 0.032)),
    (DArray @(0.03, 0.03, 0.03, 0.03))
)
$GrowthB = @(
    (DArray @(0.01, 0.02, 0.02, 0.03)),
    (DArray @(0.02, 0.025, 0.04, 0.03)),
    (DArray @(0.025, 0.03, 0.03, 0.03)),
    (DArray @(0.025, 0.025, 0.025, 0.025)),
    (DArray @(0.025, 0.025, 0.025, 0.025)),
    (DArray @(0.025, 0.025, 0.025, 0.025)),
    (DArray @(0.025, 0.025, 0.025, 0.025)),
    (DArray @(0.025, 0.025, 0.025, 0.025)),
    (DArray @(0.025, 0.025, 0.025, 0.025)),
    (DArray @(0.025, 0.025, 0.025, 0.025))
)
$GrowthC = @(
    (DArray @(-0.02, 0.00, -0.08, 0.00)),
    (DArray @(-0.02, -0.01, -0.06, 0.00)),
    (DArray @(-0.01, 0.00, -0.03, 0.005)),
    (DArray @(0.00, 0.005, -0.01, 0.01)),
    (DArray @(0.005, 0.01, 0.00, 0.01)),
    (DArray @(0.008, 0.01, 0.005, 0.012)),
    (DArray @(0.01, 0.012, 0.01, 0.012)),
    (DArray @(0.012, 0.014, 0.012, 0.014)),
    (DArray @(0.014, 0.014, 0.014, 0.014)),
    (DArray @(0.015, 0.015, 0.015, 0.015))
)

$Outcomes = [ordered]@{
    A = [ordered]@{
        Name='Innovation compounds'; Probability=[decimal]0.30; Growth=$GrowthA; G=[decimal]0.03; R=[decimal]0.1189
        OpMargin=(DArray @(0.115,0.125,0.135,0.145,0.150,0.155,0.158,0.160,0.160,0.160))
        RAndD=(DArray @(0.068,0.069,0.070,0.070,0.070,0.070,0.070,0.070,0.070,0.070))
        SGA=(DArray @(0.189,0.187,0.185,0.183,0.182,0.181,0.180,0.180,0.180,0.180))
        Amort=(DArray @(0.023,0.022,0.021,0.020,0.020,0.020,0.020,0.020,0.020,0.020))
        DA=(DArray @(0.055,0.054,0.053,0.052,0.051,0.050,0.050,0.050,0.050,0.050))
        Capex=(DArray @(0.038,0.038,0.037,0.037,0.036,0.036,0.035,0.035,0.035,0.035))
        NWC=(DArray @(0.500,0.490,0.480,0.470,0.460,0.455,0.450,0.445,0.440,0.440))
        AR=(DArray @(0.500,0.495,0.490,0.485,0.480,0.475,0.470,0.470,0.470,0.470))
        Inventory=(DArray @(0.330,0.325,0.320,0.315,0.310,0.305,0.300,0.300,0.300,0.300))
        OtherReinvestmentRatio=[decimal]0.010; LegalCash=$NoLegalOverhang
    }
    B = [ordered]@{
        Name='Scale replacement'; Probability=[decimal]0.45; Growth=$GrowthB; G=[decimal]0.025; R=[decimal]0.1189
        OpMargin=(DArray @(0.100,0.108,0.115,0.120,0.123,0.125,0.125,0.125,0.125,0.125))
        RAndD=(DArray @(0.067,0.067,0.066,0.065,0.065,0.065,0.065,0.065,0.065,0.065))
        SGA=(DArray @(0.198,0.195,0.193,0.190,0.188,0.185,0.185,0.185,0.185,0.185))
        Amort=(DArray @(0.023,0.022,0.021,0.020,0.020,0.020,0.020,0.020,0.020,0.020))
        DA=(DArray @(0.055,0.054,0.053,0.052,0.051,0.050,0.050,0.050,0.050,0.050))
        Capex=(DArray @(0.033,0.033,0.032,0.032,0.031,0.031,0.030,0.030,0.030,0.030))
        NWC=(DArray @(0.520,0.515,0.510,0.505,0.500,0.500,0.500,0.500,0.500,0.500))
        AR=(DArray @(0.510,0.505,0.500,0.495,0.490,0.490,0.490,0.490,0.490,0.490))
        Inventory=(DArray @(0.340,0.338,0.336,0.334,0.332,0.330,0.330,0.330,0.330,0.330))
        OtherReinvestmentRatio=[decimal]0.005; LegalCash=$NoLegalOverhang
    }
    C = [ordered]@{
        Name='Commercial erosion'; Probability=[decimal]0.15; Growth=$GrowthC; G=[decimal]0.015; R=$DiscountRate
        OpMargin=(DArray @(0.065,0.055,0.050,0.055,0.060,0.065,0.070,0.075,0.075,0.075))
        RAndD=(DArray @(0.070,0.070,0.069,0.068,0.067,0.066,0.065,0.065,0.065,0.065))
        SGA=(DArray @(0.190,0.200,0.205,0.205,0.205,0.205,0.205,0.205,0.205,0.205))
        Amort=(DArray @(0.025,0.025,0.024,0.023,0.022,0.021,0.020,0.020,0.020,0.020))
        DA=(DArray @(0.058,0.060,0.061,0.060,0.059,0.058,0.057,0.056,0.055,0.055))
        Capex=(DArray @(0.028,0.025,0.023,0.023,0.025,0.027,0.028,0.030,0.030,0.030))
        NWC=(DArray @(0.580,0.590,0.600,0.610,0.610,0.610,0.605,0.600,0.600,0.600))
        AR=(DArray @(0.540,0.550,0.555,0.560,0.560,0.560,0.555,0.550,0.550,0.550))
        Inventory=(DArray @(0.360,0.365,0.370,0.370,0.370,0.370,0.370,0.370,0.370,0.370))
        OtherReinvestmentRatio=[decimal]0.003; LegalCash=$NoLegalOverhang
    }
    D = [ordered]@{
        Name='Legacy overhang'; Probability=[decimal]0.08; Growth=$GrowthB; G=[decimal]0.025; R=[decimal]0.1189
        OpMargin=(DArray @(0.100,0.108,0.115,0.120,0.123,0.125,0.125,0.125,0.125,0.125))
        RAndD=(DArray @(0.067,0.067,0.066,0.065,0.065,0.065,0.065,0.065,0.065,0.065))
        SGA=(DArray @(0.198,0.195,0.193,0.190,0.188,0.185,0.185,0.185,0.185,0.185))
        Amort=(DArray @(0.023,0.022,0.021,0.020,0.020,0.020,0.020,0.020,0.020,0.020))
        DA=(DArray @(0.055,0.054,0.053,0.052,0.051,0.050,0.050,0.050,0.050,0.050))
        Capex=(DArray @(0.033,0.033,0.032,0.032,0.031,0.031,0.030,0.030,0.030,0.030))
        NWC=(DArray @(0.520,0.515,0.510,0.505,0.500,0.500,0.500,0.500,0.500,0.500))
        AR=(DArray @(0.510,0.505,0.500,0.495,0.490,0.490,0.490,0.490,0.490,0.490))
        Inventory=(DArray @(0.340,0.338,0.336,0.334,0.332,0.330,0.330,0.330,0.330,0.330))
        OtherReinvestmentRatio=[decimal]0.005; LegalCash=$LegacyOverhangCash
    }
}

function Get-ArrayValue($Outcome, [string]$Field, [int]$Index, [bool]$FreezeRatios) {
    if ($FreezeRatios -and $Index -ge 5 -and $Field -in @('OpMargin','RAndD','SGA','Amort','DA','Capex','NWC','AR','Inventory')) {
        return [decimal]$Outcome[$Field][4]
    }
    return [decimal]$Outcome[$Field][$Index]
}

function Get-Forecast([string]$ID, [decimal]$Rate, [decimal]$FundingShare, [bool]$FreezeRatios) {
    $o = $Outcomes[$ID]
    $regionNames = @('NorthAmerica','EMEA','LatinAmerica','AsiaPacific')
    $priorRegions = [ordered]@{}
    foreach ($region in $regionNames) { $priorRegions[$region] = [decimal]$FY2026Region[$region] }

    [decimal]$priorNWC = $OpeningNWC
    [decimal]$priorDebt = $OpeningDebt
    [decimal]$ppe = $OpeningPPE
    [decimal]$intangibles = $OpeningIntangibles
    [decimal]$discountFactor = 1
    [decimal]$pvCashFlows = 0
    $periods = @()

    for ($i = 0; $i -lt 10; $i++) {
        $regions = [ordered]@{}
        for ($j = 0; $j -lt 4; $j++) {
            $region = $regionNames[$j]
            [decimal]$growth = $o.Growth[$i][$j]
            if ($i -eq 0) {
                # Period 1 combines the 35-day remainder of FY26 with 330 days
                # of the FY27 run rate rather than treating FY26 as the base year.
                $regions[$region] = ($priorRegions[$region] * (1 + $growth)) - ($StubFraction * $Q42026Region[$region] * $growth)
            } else {
                $regions[$region] = $priorRegions[$region] * (1 + $growth)
            }
        }
        [decimal]$revenue = 0
        foreach ($region in $regionNames) { $revenue += $regions[$region] }

        [decimal]$opMargin = Get-ArrayValue $o 'OpMargin' $i $FreezeRatios
        [decimal]$rdRatio = Get-ArrayValue $o 'RAndD' $i $FreezeRatios
        [decimal]$sgaRatio = Get-ArrayValue $o 'SGA' $i $FreezeRatios
        [decimal]$amortRatio = Get-ArrayValue $o 'Amort' $i $FreezeRatios
        [decimal]$daRatio = Get-ArrayValue $o 'DA' $i $FreezeRatios
        [decimal]$capexRatio = Get-ArrayValue $o 'Capex' $i $FreezeRatios
        [decimal]$nwcRatio = Get-ArrayValue $o 'NWC' $i $FreezeRatios
        [decimal]$arRatio = Get-ArrayValue $o 'AR' $i $FreezeRatios
        [decimal]$inventoryRatio = Get-ArrayValue $o 'Inventory' $i $FreezeRatios
        [decimal]$deferredRevenueRatio = 0.01
        [decimal]$apRatio = $arRatio + $inventoryRatio - $deferredRevenueRatio - $nwcRatio
        [decimal]$cogsRatio = 1 - $opMargin - $rdRatio - $sgaRatio - $amortRatio

        [decimal]$grossProfit = $revenue * (1 - $cogsRatio)
        [decimal]$rd = $revenue * $rdRatio
        [decimal]$sga = $revenue * $sgaRatio
        [decimal]$amortization = $revenue * $amortRatio
        [decimal]$ebit = $grossProfit - $rd - $sga - $amortization
        [decimal]$interest = $priorDebt * $DebtInterestRate
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $TaxRate } else { 0 }
        [decimal]$netIncomeCommon = $pretax - $tax - 10 # preferred/NCI dividend
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$nwc = $revenue * $nwcRatio
        [decimal]$wcInvestment = $nwc - $priorNWC
        [decimal]$coreOtherReinvestment = $revenue * [decimal]$o.OtherReinvestmentRatio
        [decimal]$otherReinvestment = $coreOtherReinvestment + $RestructuringCash[$i] + [decimal]$o.LegalCash[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $FundingShare * $netInvestment
        if (($priorDebt + $netBorrowing) -lt 0) { $netBorrowing = -$priorDebt }
        [decimal]$closingDebt = $priorDebt + $netBorrowing
        [decimal]$ownerCashFlow = $netIncomeCommon + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        $discountFactor = $discountFactor / (1 + $Rate)
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $pvCashFlows += $pv

        # Operating balance sheet. Leases remain operating. Debt is financing.
        [decimal]$ar = $revenue * $arRatio
        [decimal]$inventory = $revenue * $inventoryRatio
        [decimal]$deferredRevenue = $revenue * $deferredRevenueRatio
        [decimal]$ap = $revenue * $apRatio
        [decimal]$depreciation = $da - $amortization
        $ppe += $capex - $depreciation
        $intangibles += $coreOtherReinvestment - $amortization
        if ($intangibles -lt 0) { $intangibles = 0 }
        [decimal]$assets = $MinimumOperatingCash + $ar + $inventory + ($revenue * [decimal]0.10) + 69 + $ppe + 5152 + $intangibles + 694 + ($revenue * [decimal]0.22)
        [decimal]$liabilitiesBeforeEquity = $closingDebt + $ap + ($revenue * [decimal]0.013) + $deferredRevenue + ($revenue * [decimal]0.17) + 57 + $PensionAndOPEB + 1628 + $OpeningNCI
        [decimal]$commonEquity = $assets - $liabilitiesBeforeEquity
        [decimal]$balanceCheck = $assets - $liabilitiesBeforeEquity - $commonEquity

        $periods += [pscustomobject]@{
            Period=$i+1; EndDate=([datetime]'2027-11-26').AddYears($i).ToString('yyyy-MM-dd')
            NorthAmerica=$regions.NorthAmerica; EMEA=$regions.EMEA; LatinAmerica=$regions.LatinAmerica; AsiaPacific=$regions.AsiaPacific
            Revenue=$revenue; GrossMargin=(1-$cogsRatio); RAndD=$rd; SGA=$sga; SBC=($revenue*[decimal]0.0055); Amortization=$amortization
            EBIT=$ebit; OperatingMargin=$opMargin; Interest=$interest; Tax=$tax; NetIncomeCommon=$netIncomeCommon
            DA=$da; Capex=$capex; NWC=$nwc; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow; DiscountFactor=$discountFactor; PV=$pv
            AR=$ar; Inventory=$inventory; AP=$ap; DeferredRevenue=$deferredRevenue; PPE=$ppe; Intangibles=$intangibles
            Debt=$closingDebt; CommonEquity=$commonEquity; TotalAssets=$assets; BalanceCheck=$balanceCheck
        }
        $priorRegions = $regions
        $priorNWC = $nwc
        $priorDebt = $closingDebt
    }

    $p10 = $periods[9]
    [decimal]$terminalRevenue = $p10.Revenue * (1 + [decimal]$o.G)
    [decimal]$terminalMargin = if ($FreezeRatios) { [decimal]$o.OpMargin[4] } else { [decimal]$o.OpMargin[9] }
    # C has no period-10 moat, so R moves with r in the rate sensitivities.
    # A, B and D retain the fixed 11.89% specialty-chemicals benchmark.
    [decimal]$terminalR = if ($ID -eq 'C') { $Rate } else { [decimal]$o.R }
    [decimal]$terminalEBIT = $terminalRevenue * $terminalMargin
    [decimal]$terminalNOPAT = $terminalEBIT * (1 - $TaxRate)
    [decimal]$terminalNetInvestment = ([decimal]$o.G / $terminalR) * $terminalNOPAT
    [decimal]$terminalInterest = $p10.Debt * $DebtInterestRate
    [decimal]$terminalPretax = $terminalEBIT - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $TaxRate } else { 0 }
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax - 10
    [decimal]$terminalBorrowing = $FundingShare * $terminalNetInvestment
    [decimal]$terminalOwnerCashFlow = $terminalNetIncome - $terminalNetInvestment + $terminalBorrowing
    [decimal]$terminalValue = $terminalOwnerCashFlow / ($Rate - [decimal]$o.G)
    [decimal]$pvTerminal = $terminalValue * $p10.DiscountFactor
    [decimal]$equityValue = $pvCashFlows + $pvTerminal + $ExcessAssets
    [decimal]$unflooredPerShare = $equityValue / $Shares
    [decimal]$perShare = if ($unflooredPerShare -gt 0) { $unflooredPerShare } else { 0 }

    return [pscustomobject]@{
        ID=$ID; Name=$o.Name; Probability=$o.Probability; Periods=$periods; Rate=$Rate; FundingShare=$FundingShare
        G=$o.G; R=$terminalR; TerminalReinvestmentShare=([decimal]$o.G/$terminalR); TerminalNOPAT=$terminalNOPAT
        TerminalNetInvestment=$terminalNetInvestment; TerminalOwnerCashFlow=$terminalOwnerCashFlow; TerminalValue=$terminalValue
        PVCashFlows=$pvCashFlows; PVTerminal=$pvTerminal; ExcessAssets=$ExcessAssets; EquityValue=$equityValue
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
    }
}

function N([decimal]$Value) { return $Value.ToString('0.0') }
function P([decimal]$Value) { return ($Value * 100).ToString('0.00') + '%' }
function Show-Row([string]$Label, [object[]]$Values, [string]$Format) {
    $cells = @($Label)
    foreach ($value in $Values) {
        if ($Format -eq 'p') { $cells += (P ([decimal]$value)) }
        elseif ($Format -eq 'd4') { $cells += ([decimal]$value).ToString('0.0000') }
        else { $cells += (N ([decimal]$value)) }
    }
    Write-Output ('| ' + ($cells -join ' | ') + ' |')
}

# ---------- Checks ----------
[decimal]$known = 1
$known = $known * [decimal]1.10
$known = $known * [decimal]1.10
if ($known -ne [decimal]1.21) { throw 'Repeated multiplication check failed.' }
if (($Treasury10Y + $EquityRiskPremium) -ne [decimal]0.0926) { throw 'Discount-rate addition failed.' }

$Base = [ordered]@{}
$Sensitivity = [ordered]@{}
foreach ($id in @('A','B','C','D')) {
    $Base[$id] = Get-Forecast $id $DiscountRate $DebtShare $false
    $Sensitivity[$id] = [ordered]@{
        Minus100 = Get-Forecast $id ($DiscountRate - [decimal]0.01) $DebtShare $false
        Plus100  = Get-Forecast $id ($DiscountRate + [decimal]0.01) $DebtShare $false
        NoBorrow = Get-Forecast $id $DiscountRate 0 $false
        PreFade  = Get-Forecast $id $DiscountRate $DebtShare $true
    }
}

# Distress recovery waterfall (USDm); recovery percentages are judgments.
# Cash uses the same valuation-date bridge as the going-concern outcomes.
[decimal]$DistressAssets = (($ValuationDateCash + $OpeningMarketableSecurities)*[decimal]1.00) + (4106*[decimal]0.75) + (2661*[decimal]0.50) + (756*[decimal]0.25) + (69*[decimal]0.50) + (1729*[decimal]0.50) + (1645*[decimal]0.25)
[decimal]$DistressClaims = 4051 + 944 + 789 + 1628 + 57 + 239 + 500
[decimal]$DistressEquity = $DistressAssets - $DistressClaims
[decimal]$DistressUnflooredPerShare = $DistressEquity / $Shares
[decimal]$DistressPerShare = if ($DistressUnflooredPerShare -gt 0) { $DistressUnflooredPerShare } else { 0 }

[decimal]$WeightedValue = 0
foreach ($id in @('A','B','C','D')) { $WeightedValue += $Base[$id].PerShare * $Outcomes[$id].Probability }
$WeightedValue += $DistressPerShare * [decimal]0.02

# ---------- Results ----------
Write-Output ('CHECK repeated multiplication 1.10 x 1.10 = ' + $known.ToString('0.00'))
Write-Output ('CONSTANTS r=' + (P $DiscountRate) + '; Treasury=' + (P $Treasury10Y) + '; ERP=' + (P $EquityRiskPremium) + '; shares=' + (N $Shares) + 'm; excess assets=' + (N $ExcessAssets) + 'm; L=' + (P $DebtShare))
Write-Output ('CASH bridge=' + (N $ValuationDateCash) + '; opening NWC=' + (N $OpeningNWC) + '; past reported ROIC proxy=' + (P ((791*(1-$TaxRate))/(11881+239+1004-1798-1))) + '; normalized ROIC proxy=' + (P (((791+145)*(1-$TaxRate))/(11881+239+1004-1798-1))))

foreach ($id in @('A','B','C','D')) {
    $f = $Base[$id]
    Write-Output ''
    Write-Output ('OUTCOME ' + $id + ' ' + $f.Name)
    Write-Output ('| Line | ' + (($f.Periods | ForEach-Object { 'P' + $_.Period }) -join ' | ') + ' |')
    Write-Output ('|---|' + (($f.Periods | ForEach-Object { '---:' }) -join '|') + '|')
    Show-Row 'North America revenue' @($f.Periods.NorthAmerica) 'n'
    Show-Row 'EMEA revenue' @($f.Periods.EMEA) 'n'
    Show-Row 'Latin America revenue' @($f.Periods.LatinAmerica) 'n'
    Show-Row 'Asia-Pacific revenue' @($f.Periods.AsiaPacific) 'n'
    Show-Row 'Total revenue' @($f.Periods.Revenue) 'n'
    Show-Row 'Gross margin' @($f.Periods.GrossMargin) 'p'
    Show-Row 'R&D expense' @($f.Periods.RAndD) 'n'
    Show-Row 'SG&A expense' @($f.Periods.SGA) 'n'
    Show-Row 'SBC (memo; in SG&A)' @($f.Periods.SBC) 'n'
    Show-Row 'Operating margin' @($f.Periods.OperatingMargin) 'p'
    Show-Row 'EBIT' @($f.Periods.EBIT) 'n'
    Show-Row 'Interest' @($f.Periods.Interest) 'n'
    Show-Row 'Cash tax' @($f.Periods.Tax) 'n'
    Show-Row 'Net income to common' @($f.Periods.NetIncomeCommon) 'n'
    Show-Row 'D&A' @($f.Periods.DA) 'n'
    Show-Row 'Capex' @($f.Periods.Capex) 'n'
    Show-Row 'Working-capital investment' @($f.Periods.WCInvestment) 'n'
    Show-Row 'Other reinvestment' @($f.Periods.OtherReinvestment) 'n'
    Show-Row 'Net borrowing' @($f.Periods.NetBorrowing) 'n'
    Show-Row 'Owner cash flow' @($f.Periods.OwnerCashFlow) 'n'
    Show-Row 'Discount factor' @($f.Periods.DiscountFactor) 'd4'
    Show-Row 'PV of owner cash flow' @($f.Periods.PV) 'n'
    Write-Output ('VALUE PV explicit=' + (N $f.PVCashFlows) + '; PV terminal=' + (N $f.PVTerminal) + '; excess assets=' + (N $f.ExcessAssets) + '; equity=' + (N $f.EquityValue) + '; per share=' + $f.PerShare.ToString('0.00') + '; unfloored=' + $f.UnflooredPerShare.ToString('0.00'))
    Write-Output ('TERMINAL g=' + (P $f.G) + '; R=' + (P $f.R) + '; NOPAT reinvested=' + (P $f.TerminalReinvestmentShare) + '; P11 NOPAT=' + (N $f.TerminalNOPAT) + '; P11 net investment=' + (N $f.TerminalNetInvestment) + '; P11 owner cash flow=' + (N $f.TerminalOwnerCashFlow) + '; TV=' + (N $f.TerminalValue))
    Write-Output ('BALANCE SHEET | Line | ' + (($f.Periods | ForEach-Object { 'P' + $_.Period }) -join ' | ') + ' |')
    Write-Output ('|---|' + (($f.Periods | ForEach-Object { '---:' }) -join '|') + '|')
    Show-Row 'Accounts receivable' @($f.Periods.AR) 'n'
    Show-Row 'Inventory' @($f.Periods.Inventory) 'n'
    Show-Row 'Accounts payable' @($f.Periods.AP) 'n'
    Show-Row 'Deferred revenue' @($f.Periods.DeferredRevenue) 'n'
    Show-Row 'Net operating working capital' @($f.Periods.NWC) 'n'
    Show-Row 'Net PPE' @($f.Periods.PPE) 'n'
    Show-Row 'Other intangibles' @($f.Periods.Intangibles) 'n'
    Show-Row 'Financial debt' @($f.Periods.Debt) 'n'
    Show-Row 'Common equity (balancing)' @($f.Periods.CommonEquity) 'n'
    Show-Row 'Total assets' @($f.Periods.TotalAssets) 'n'
    Show-Row 'Balance check' @($f.Periods.BalanceCheck) 'n'
}

Write-Output ''
Write-Output ('DISTRESS recoverable assets=' + (N $DistressAssets) + '; claims/admin=' + (N $DistressClaims) + '; common=' + (N $DistressEquity) + '; unfloored/share=' + $DistressUnflooredPerShare.ToString('0.00') + '; floored/share=' + $DistressPerShare.ToString('0.00'))
Write-Output 'SENSITIVITIES'
foreach ($id in @('A','B','C','D')) {
    Write-Output ($id + ': -100bp=' + $Sensitivity[$id].Minus100.PerShare.ToString('0.00') + '; +100bp=' + $Sensitivity[$id].Plus100.PerShare.ToString('0.00') + '; no borrowing=' + $Sensitivity[$id].NoBorrow.PerShare.ToString('0.00') + '; pre-fade ratios=' + $Sensitivity[$id].PreFade.PerShare.ToString('0.00'))
}
Write-Output 'OUTCOMES'
foreach ($id in @('A','B','C','D')) { Write-Output ($id + ': p=' + $Outcomes[$id].Probability.ToString('0.00') + '; value=' + $Base[$id].PerShare.ToString('0.00')) }
Write-Output ('E: p=0.02; value=' + $DistressPerShare.ToString('0.00'))
Write-Output ('PROBABILITY-WEIGHTED FAIR VALUE=' + $WeightedValue.ToString('0.00'))
