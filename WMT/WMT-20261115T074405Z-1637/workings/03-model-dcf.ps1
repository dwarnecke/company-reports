# Walmart Inc. (WMT) outcome DCF, valuation date 2026-11-15
# Monetary inputs and outputs are USD millions except per-share amounts.
# Percent assumptions below are entered as decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Common valuation constants
[decimal]$Treasury10Y = 0.0515       # 2026-11-13 Daily Treasury Par Yield Curve Rate
[decimal]$ImpliedERP = 0.0441        # 2026-11-01 Damodaran monthly implied ERP, TTM adjusted payout
[decimal]$Hurdle = $Treasury10Y + $ImpliedERP
[decimal]$LongRunNominalMacro = ((1 + [decimal]0.02) * (1 + [decimal]0.02)) - 1
[decimal]$Shares = 7957.746241       # million diluted shares
[decimal]$ExcessAssets = 4867        # fair-valued investments; cash excess is zero

# 2026-07-31 operating balance sheet
[decimal]$OpeningDebt = 10479 + 3470 + 36462 + 880 + 5952
[decimal]$OpeningOperatingWC = 88703 - 64318 - 30074 - 746
[decimal]$OpeningLongLivedAssets = 142482 + 15650 + 6178 + 28260 + (12641 - 4867)
[decimal]$OpeningOtherOperatingLiabilities = 1714 + 14798 + 16273
[decimal]$OpeningInvestedCapital = $OpeningOperatingWC + $OpeningLongLivedAssets - $OpeningOtherOperatingLiabilities
[decimal]$Leverage = $OpeningDebt / $OpeningInvestedCapital

# TTM segment revenue through 2026-07-31
[decimal]$BaseUS = 485599 + 244034 - 234359
[decimal]$BaseInternational = 131988 + 71159 - 61715
[decimal]$BaseSams = 95540 + 50446 - 46926
[decimal]$BaseCorporateRevenue = 36 + 49 - 11

# Interest is charged on opening debt. Path fades the current annualized cash cost
# toward the coupons on 2026 issuances and a sustainable refinancing rate.
[decimal[]]$InterestRatePath = @(0.0360,0.0385,0.0410,0.0430,0.0445,0.0455,0.0465,0.0470,0.0475,0.0475)

function D([double]$x) { return [decimal]$x }

$Outcomes = @(
    @{
        ID='O1'; Name='Platform Flywheel'; Probability=(D 0.30); TerminalGrowth=(D 0.025); TaxRate=(D 0.24); NCIPctRevenue=(D 0.0008)
        USGrowth=[decimal[]]@(0.044,0.045,0.045,0.043,0.041,0.039,0.037,0.035,0.033,0.031)
        IntlGrowth=[decimal[]]@(0.070,0.065,0.060,0.055,0.050,0.045,0.040,0.037,0.034,0.031)
        SamsGrowth=[decimal[]]@(0.065,0.060,0.055,0.050,0.046,0.042,0.038,0.035,0.032,0.030)
        CorpGrowth=[decimal[]]@(0.050,0.050,0.050,0.045,0.040,0.038,0.035,0.033,0.030,0.028)
        USMargin=[decimal[]]@(0.0555,0.0570,0.0585,0.0600,0.0615,0.0625,0.0635,0.0645,0.0655,0.0660)
        IntlMargin=[decimal[]]@(0.0410,0.0420,0.0430,0.0440,0.0450,0.0460,0.0470,0.0480,0.0490,0.0500)
        SamsMargin=[decimal[]]@(0.0280,0.0290,0.0300,0.0310,0.0320,0.0330,0.0340,0.0345,0.0350,0.0350)
        CorpExpensePct=[decimal[]]@(0.0035,0.0034,0.0033,0.0032,0.0031,0.0030,0.0029,0.0028,0.0027,0.0026)
        CapexPct=[decimal[]]@(0.0385,0.0375,0.0365,0.0355,0.0345,0.0338,0.0332,0.0328,0.0325,0.0325)
        DAPct=[decimal[]]@(0.0205,0.0210,0.0215,0.0218,0.0220,0.0220,0.0218,0.0215,0.0212,0.0210)
        WCPct=[decimal[]]@(0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000)
        OtherReinvestmentPct=[decimal[]]@(0.0005,0.0006,0.0007,0.0008,0.0009,0.0010,0.0010,0.0010,0.0010,0.0010)
    },
    @{
        ID='O2'; Name='Store-Led Compounder'; Probability=(D 0.45); TerminalGrowth=(D 0.025); TaxRate=(D 0.24); NCIPctRevenue=(D 0.0008)
        USGrowth=[decimal[]]@(0.040,0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.030,0.028)
        IntlGrowth=[decimal[]]@(0.060,0.055,0.050,0.045,0.041,0.038,0.035,0.032,0.030,0.028)
        SamsGrowth=[decimal[]]@(0.055,0.050,0.046,0.042,0.039,0.036,0.034,0.032,0.030,0.028)
        CorpGrowth=[decimal[]]@(0.045,0.042,0.040,0.038,0.036,0.034,0.033,0.032,0.030,0.028)
        USMargin=[decimal[]]@(0.0545,0.0550,0.0555,0.0560,0.0565,0.0568,0.0570,0.0570,0.0570,0.0570)
        IntlMargin=[decimal[]]@(0.0400,0.0405,0.0410,0.0415,0.0420,0.0423,0.0425,0.0427,0.0430,0.0430)
        SamsMargin=[decimal[]]@(0.0275,0.0280,0.0285,0.0290,0.0295,0.0298,0.0300,0.0300,0.0300,0.0300)
        CorpExpensePct=[decimal[]]@(0.0037,0.0037,0.0036,0.0036,0.0035,0.0034,0.0034,0.0033,0.0032,0.0032)
        CapexPct=[decimal[]]@(0.0380,0.0375,0.0370,0.0365,0.0360,0.0358,0.0356,0.0355,0.0355,0.0355)
        DAPct=[decimal[]]@(0.0205,0.0208,0.0210,0.0210,0.0210,0.0208,0.0207,0.0206,0.0205,0.0205)
        WCPct=[decimal[]]@(0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000)
        OtherReinvestmentPct=[decimal[]]@(0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005)
    },
    @{
        ID='O3'; Name='Price Defense'; Probability=(D 0.20); TerminalGrowth=(D 0.0225); TaxRate=(D 0.24); NCIPctRevenue=(D 0.0008)
        USGrowth=[decimal[]]@(0.032,0.035,0.036,0.035,0.034,0.032,0.030,0.028,0.026,0.025)
        IntlGrowth=[decimal[]]@(0.045,0.042,0.040,0.038,0.035,0.032,0.030,0.028,0.026,0.025)
        SamsGrowth=[decimal[]]@(0.045,0.042,0.040,0.038,0.035,0.032,0.030,0.028,0.026,0.025)
        CorpGrowth=[decimal[]]@(0.036,0.037,0.038,0.036,0.034,0.032,0.030,0.028,0.026,0.025)
        USMargin=[decimal[]]@(0.0500,0.0505,0.0510,0.0515,0.0520,0.0520,0.0518,0.0517,0.0516,0.0515)
        IntlMargin=[decimal[]]@(0.0370,0.0375,0.0380,0.0385,0.0390,0.0390,0.0388,0.0385,0.0383,0.0380)
        SamsMargin=[decimal[]]@(0.0250,0.0255,0.0260,0.0265,0.0270,0.0270,0.0270,0.0270,0.0270,0.0270)
        CorpExpensePct=[decimal[]]@(0.0040,0.0040,0.0039,0.0038,0.0038,0.0038,0.0038,0.0038,0.0038,0.0038)
        CapexPct=[decimal[]]@(0.0390,0.0385,0.0380,0.0375,0.0370,0.0368,0.0366,0.0365,0.0365,0.0365)
        DAPct=[decimal[]]@(0.0205,0.0208,0.0210,0.0210,0.0210,0.0210,0.0210,0.0210,0.0210,0.0210)
        WCPct=[decimal[]]@(0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005)
        OtherReinvestmentPct=[decimal[]]@(0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005)
    },
    @{
        ID='O4'; Name='Omnichannel Retrenchment'; Probability=(D 0.05); TerminalGrowth=(D 0.015); TaxRate=(D 0.245); NCIPctRevenue=(D 0.0008)
        USGrowth=[decimal[]]@(0.015,0.010,0.005,0.010,0.015,0.018,0.020,0.020,0.018,0.017)
        IntlGrowth=[decimal[]]@(0.025,0.015,0.000,0.010,0.018,0.022,0.023,0.022,0.020,0.018)
        SamsGrowth=[decimal[]]@(0.020,0.010,0.000,0.010,0.015,0.018,0.020,0.020,0.018,0.017)
        CorpGrowth=[decimal[]]@(0.018,0.012,0.003,0.010,0.016,0.019,0.021,0.020,0.018,0.017)
        USMargin=[decimal[]]@(0.0360,0.0330,0.0310,0.0320,0.0330,0.0340,0.0350,0.0360,0.0360,0.0360)
        IntlMargin=[decimal[]]@(0.0250,0.0220,0.0200,0.0210,0.0220,0.0230,0.0240,0.0250,0.0260,0.0270)
        SamsMargin=[decimal[]]@(0.0160,0.0140,0.0130,0.0140,0.0150,0.0160,0.0170,0.0180,0.0180,0.0180)
        CorpExpensePct=[decimal[]]@(0.0055,0.0058,0.0060,0.0059,0.0057,0.0055,0.0053,0.0051,0.0050,0.0050)
        CapexPct=[decimal[]]@(0.0400,0.0405,0.0400,0.0395,0.0390,0.0388,0.0386,0.0385,0.0385,0.0385)
        DAPct=[decimal[]]@(0.0210,0.0215,0.0220,0.0225,0.0225,0.0225,0.0223,0.0222,0.0220,0.0220)
        WCPct=[decimal[]]@(0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010)
        OtherReinvestmentPct=[decimal[]]@(0.0015,0.0015,0.0015,0.0015,0.0012,0.0012,0.0010,0.0010,0.0010,0.0010)
    }
)

function Build-Outcome {
    param(
        [hashtable]$Outcome,
        [decimal]$DiscountRate,
        [switch]$ZeroBorrowing,
        [switch]$HoldPreFadeRatios
    )

    [decimal]$us = $BaseUS
    [decimal]$intl = $BaseInternational
    [decimal]$sams = $BaseSams
    [decimal]$corpRevenue = $BaseCorporateRevenue
    [decimal]$debt = $OpeningDebt
    [decimal]$investedCapital = $OpeningInvestedCapital
    [decimal]$longLived = $OpeningLongLivedAssets
    [decimal]$operatingWC = $OpeningOperatingWC
    [decimal]$discountFactor = 1
    [decimal]$pvOwnerCash = 0
    $schedule = @()

    for ($t=1; $t -le 10; $t++) {
        $i = $t - 1
        $j = if ($HoldPreFadeRatios -and $t -gt 5) { 4 } else { $i }

        $us = $us * (1 + $Outcome.USGrowth[$j])
        $intl = $intl * (1 + $Outcome.IntlGrowth[$j])
        $sams = $sams * (1 + $Outcome.SamsGrowth[$j])
        $corpRevenue = $corpRevenue * (1 + $Outcome.CorpGrowth[$j])
        [decimal]$revenue = $us + $intl + $sams + $corpRevenue

        [decimal]$usOI = $us * $Outcome.USMargin[$j]
        [decimal]$intlOI = $intl * $Outcome.IntlMargin[$j]
        [decimal]$samsOI = $sams * $Outcome.SamsMargin[$j]
        [decimal]$corpOI = -$revenue * $Outcome.CorpExpensePct[$j]
        [decimal]$operatingIncome = $usOI + $intlOI + $samsOI + $corpOI

        [decimal]$openingDebt = $debt
        [decimal]$interest = $openingDebt * $InterestRatePath[$j]
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = $pretax * $Outcome.TaxRate
        [decimal]$consolidatedNI = $pretax - $tax
        [decimal]$nci = $revenue * $Outcome.NCIPctRevenue
        [decimal]$commonNI = $consolidatedNI - $nci

        [decimal]$da = $revenue * $Outcome.DAPct[$j]
        [decimal]$capex = $revenue * $Outcome.CapexPct[$j]
        [decimal]$wcInvestment = $revenue * $Outcome.WCPct[$j]
        [decimal]$otherReinvestment = $revenue * $Outcome.OtherReinvestmentPct[$j]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($ZeroBorrowing) { 0 } else { $Leverage * $netInvestment }
        [decimal]$ownerCash = $commonNI + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        $debt = $debt + $netBorrowing
        $longLived = $longLived + $capex - $da + $otherReinvestment
        $operatingWC = $operatingWC + $wcInvestment
        $investedCapital = $longLived + $operatingWC - $OpeningOtherOperatingLiabilities
        [decimal]$operatingEquity = $investedCapital - $debt

        $discountFactor = $discountFactor * (1 + $DiscountRate)
        [decimal]$pv = $ownerCash / $discountFactor
        $pvOwnerCash = $pvOwnerCash + $pv
        [datetime]$periodEnd = (Get-Date '2026-11-15').AddYears($t)

        $schedule += [pscustomobject]@{
            Period=$t; EndDate=$periodEnd.ToString('yyyy-MM-dd'); USRevenue=$us; IntlRevenue=$intl; SamsRevenue=$sams
            Revenue=$revenue; USOI=$usOI; IntlOI=$intlOI; SamsOI=$samsOI; CorpOI=$corpOI
            OperatingIncome=$operatingIncome; OperatingMargin=$operatingIncome/$revenue
            Interest=$interest; Pretax=$pretax; Tax=$tax; ConsolidatedNI=$consolidatedNI; NCI=$nci; CommonNI=$commonNI
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashMargin=$ownerCash/$revenue
            Debt=$debt; LongLivedAssets=$longLived; OperatingWC=$operatingWC; InvestedCapital=$investedCapital
            OperatingEquity=$operatingEquity; DiscountFactor=$discountFactor; PV=$pv; IndexUsed=$j
        }
    }

    $last = $schedule[-1]
    [decimal]$g = $Outcome.TerminalGrowth
    [decimal]$terminalUS = $last.USRevenue * (1 + $g)
    [decimal]$terminalIntl = $last.IntlRevenue * (1 + $g)
    [decimal]$terminalSams = $last.SamsRevenue * (1 + $g)
    [decimal]$terminalCorpRevenue = $corpRevenue * (1 + $g)
    [decimal]$terminalRevenue = $terminalUS + $terminalIntl + $terminalSams + $terminalCorpRevenue
    $terminalIndex = if ($HoldPreFadeRatios) { 4 } else { 9 }
    [decimal]$terminalOI = ($terminalUS * $Outcome.USMargin[$terminalIndex]) +
        ($terminalIntl * $Outcome.IntlMargin[$terminalIndex]) +
        ($terminalSams * $Outcome.SamsMargin[$terminalIndex]) -
        ($terminalRevenue * $Outcome.CorpExpensePct[$terminalIndex])
    [decimal]$terminalInterest = $last.Debt * $InterestRatePath[$terminalIndex]
    [decimal]$terminalPretax = $terminalOI - $terminalInterest
    [decimal]$terminalTax = $terminalPretax * $Outcome.TaxRate
    [decimal]$terminalConsolidatedNI = $terminalPretax - $terminalTax
    [decimal]$terminalNCI = $terminalRevenue * $Outcome.NCIPctRevenue
    [decimal]$terminalCommonNI = $terminalConsolidatedNI - $terminalNCI
    [decimal]$terminalDA = $terminalRevenue * $Outcome.DAPct[$terminalIndex]
    [decimal]$terminalCapex = $terminalRevenue * $Outcome.CapexPct[$terminalIndex]
    [decimal]$terminalWC = $terminalRevenue * $Outcome.WCPct[$terminalIndex]
    [decimal]$terminalOther = $terminalRevenue * $Outcome.OtherReinvestmentPct[$terminalIndex]
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    [decimal]$terminalNetBorrowing = if ($ZeroBorrowing) { 0 } else { $Leverage * $terminalNetInvestment }
    [decimal]$terminalOwnerCash = $terminalCommonNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($DiscountRate - $g)
    [decimal]$pvTerminal = $terminalValue / $last.DiscountFactor
    [decimal]$unflooredEquityValue = $pvOwnerCash + $pvTerminal + $ExcessAssets
    [decimal]$equityValue = if ($unflooredEquityValue -lt 0) { 0 } else { $unflooredEquityValue }
    [decimal]$perShare = $equityValue / $Shares

    [decimal]$terminalNOPAT = $terminalOI * (1 - $Outcome.TaxRate)
    [decimal]$year10NOPAT = $last.OperatingIncome * (1 - $Outcome.TaxRate)
    [decimal]$reinvestmentRate = $terminalNetInvestment / $terminalNOPAT
    [decimal]$impliedRONIC = $g / $reinvestmentRate
    [decimal]$balanceSheetRONIC = ($terminalNOPAT - $year10NOPAT) / $terminalNetInvestment
    [decimal]$terminalInvestedCapital = $last.InvestedCapital + $terminalNetInvestment
    [decimal]$terminalROIC = $terminalNOPAT / (($last.InvestedCapital + $terminalInvestedCapital) / 2)

    return [pscustomobject]@{
        ID=$Outcome.ID; Name=$Outcome.Name; Probability=$Outcome.Probability; Schedule=$schedule
        TerminalGrowth=$g; TerminalRevenue=$terminalRevenue; TerminalOI=$terminalOI; TerminalCommonNI=$terminalCommonNI
        TerminalDA=$terminalDA; TerminalCapex=$terminalCapex; TerminalWC=$terminalWC; TerminalOther=$terminalOther
        TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        PVExplicit=$pvOwnerCash; UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue; PerShare=$perShare
        ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$impliedRONIC; BalanceSheetRONIC=$balanceSheetRONIC
        TerminalROIC=$terminalROIC; TerminalInvestedCapital=$terminalInvestedCapital
    }
}

function Value-With-Rate {
    param([pscustomobject]$Result,[decimal]$Rate)
    [decimal]$factor = 1
    [decimal]$pvExplicit = 0
    foreach ($row in $Result.Schedule) {
        $factor = $factor * (1 + $Rate)
        $pvExplicit = $pvExplicit + ($row.OwnerCash / $factor)
    }
    [decimal]$pvTV = ($Result.TerminalOwnerCash / ($Rate - $Result.TerminalGrowth)) / $factor
    [decimal]$unfloored = $pvExplicit + $pvTV + $ExcessAssets
    [decimal]$floored = if ($unfloored -lt 0) { 0 } else { $unfloored }
    return $floored / $Shares
}

function N2([decimal]$x) { return $x.ToString('N2') }
function N3([decimal]$x) { return $x.ToString('N3') }
function P2([decimal]$x) { return ($x * 100).ToString('N2') + '%' }

"KNOWN TEST: 1.25 + 2.75 = $([decimal]1.25 + [decimal]2.75); 1.10^2 by repeated decimal multiplication = $([decimal]1.10 * [decimal]1.10)"
"CONSTANTS: Treasury=$(P2 $Treasury10Y); ERP=$(P2 $ImpliedERP); r=$(P2 $Hurdle); Fed-derived long-run nominal macro=$(P2 $LongRunNominalMacro); Shares=$(N3 $Shares)m; ExcessAssets=$(N2 $ExcessAssets); OpeningDebt=$(N2 $OpeningDebt); OpeningIC=$(N2 $OpeningInvestedCapital); L=$(P2 $Leverage)"
"OPENING BS: OperatingWC=$(N2 $OpeningOperatingWC); LongLived=$(N2 $OpeningLongLivedAssets); OtherOperatingLiabilities=$(N2 $OpeningOtherOperatingLiabilities); InvestedCapital=$(N2 $OpeningInvestedCapital)"
"BASE REVENUE: US=$(N2 $BaseUS); International=$(N2 $BaseInternational); Sams=$(N2 $BaseSams); Corporate=$(N2 $BaseCorporateRevenue); Total=$(N2 ($BaseUS+$BaseInternational+$BaseSams+$BaseCorporateRevenue))"

$results = @()
foreach ($outcome in $Outcomes) {
    $result = Build-Outcome -Outcome $outcome -DiscountRate $Hurdle
    $zeroBorrow = Build-Outcome -Outcome $outcome -DiscountRate $Hurdle -ZeroBorrowing
    $preFade = Build-Outcome -Outcome $outcome -DiscountRate $Hurdle -HoldPreFadeRatios
    $downRate = Value-With-Rate -Result $result -Rate ($Hurdle - [decimal]0.01)
    $upRate = Value-With-Rate -Result $result -Rate ($Hurdle + [decimal]0.01)
    $results += $result

    ""
    "OUTCOME $($result.ID) $($result.Name) probability=$(P2 $result.Probability)"
    "SCHEDULE: Period|End|USRev|IntlRev|SamsRev|Revenue|USOI|IntlOI|SamsOI|CorpOI|OpIncome|OpMargin|Interest|Pretax|Tax|ConsolidatedNI|NCI|CommonNI|D&A|Capex|WCInv|OtherReinv|NetBorrow|OwnerCash|OCFMargin|PV"
    foreach ($row in $result.Schedule) {
        "$($row.Period)|$($row.EndDate)|$(N2 $row.USRevenue)|$(N2 $row.IntlRevenue)|$(N2 $row.SamsRevenue)|$(N2 $row.Revenue)|$(N2 $row.USOI)|$(N2 $row.IntlOI)|$(N2 $row.SamsOI)|$(N2 $row.CorpOI)|$(N2 $row.OperatingIncome)|$(P2 $row.OperatingMargin)|$(N2 $row.Interest)|$(N2 $row.Pretax)|$(N2 $row.Tax)|$(N2 $row.ConsolidatedNI)|$(N2 $row.NCI)|$(N2 $row.CommonNI)|$(N2 $row.DA)|$(N2 $row.Capex)|$(N2 $row.WCInvestment)|$(N2 $row.OtherReinvestment)|$(N2 $row.NetBorrowing)|$(N2 $row.OwnerCash)|$(P2 $row.OwnerCashMargin)|$(N2 $row.PV)"
    }
    "OPERATING BS: Period|End|LongLivedAssets|OperatingWC|OtherOpLiabilities|InvestedCapital|Debt|OperatingEquity"
    foreach ($row in $result.Schedule) {
        "$($row.Period)|$($row.EndDate)|$(N2 $row.LongLivedAssets)|$(N2 $row.OperatingWC)|$(N2 $OpeningOtherOperatingLiabilities)|$(N2 $row.InvestedCapital)|$(N2 $row.Debt)|$(N2 $row.OperatingEquity)"
    }
    "TERMINAL: Revenue=$(N2 $result.TerminalRevenue); OI=$(N2 $result.TerminalOI); OIMargin=$(P2 ($result.TerminalOI/$result.TerminalRevenue)); CommonNI=$(N2 $result.TerminalCommonNI); CommonNIMargin=$(P2 ($result.TerminalCommonNI/$result.TerminalRevenue)); D&A=$(N2 $result.TerminalDA); D&APct=$(P2 ($result.TerminalDA/$result.TerminalRevenue)); Capex=$(N2 $result.TerminalCapex); CapexPct=$(P2 ($result.TerminalCapex/$result.TerminalRevenue)); WC=$(N2 $result.TerminalWC); Other=$(N2 $result.TerminalOther); NetInvestment=$(N2 $result.TerminalNetInvestment); NetBorrowing=$(N2 $result.TerminalNetBorrowing); OwnerCash=$(N2 $result.TerminalOwnerCash); OCFMargin=$(P2 ($result.TerminalOwnerCash/$result.TerminalRevenue)); g=$(P2 $result.TerminalGrowth); ReinvestmentRate=$(P2 $result.ReinvestmentRate); ImpliedRONIC=$(P2 $result.ImpliedRONIC); BS_RONIC=$(P2 $result.BalanceSheetRONIC); TerminalROIC=$(P2 $result.TerminalROIC); TerminalIC=$(N2 $result.TerminalInvestedCapital)"
    "VALUATION: PVExplicit=$(N2 $result.PVExplicit); PVTerminal=$(N2 $result.PVTerminal); ExcessAssets=$(N2 $ExcessAssets); UnflooredEquity=$(N2 $result.UnflooredEquityValue); PerShare=$(N2 $result.PerShare); ZeroBorrowUnflooredPerShare=$(N2 ($zeroBorrow.UnflooredEquityValue/$Shares)); ZeroBorrowPerShare=$(N2 $zeroBorrow.PerShare); r-100bp=$(N2 $downRate); r+100bp=$(N2 $upRate); PreFadeRatiosHeld=$(N2 $preFade.PerShare)"
}

[decimal]$probabilityTotal = 0
[decimal]$weightedValue = 0
""
"OUTCOME TABLE: ID|Name|Probability|PerShare|WeightedContribution"
foreach ($result in $results) {
    [decimal]$contribution = $result.Probability * $result.PerShare
    $probabilityTotal += $result.Probability
    $weightedValue += $contribution
    "$($result.ID)|$($result.Name)|$(P2 $result.Probability)|$(N2 $result.PerShare)|$(N2 $contribution)"
}
"TOTAL|Scenario value|$(P2 $probabilityTotal)|$(N2 $weightedValue)|$(N2 $weightedValue)"

""
"PERIOD 1 COMPARISON: ID|Revenue|RevenueGrowthVsTTM|OpMargin|CapexPct|DAPct|TaxRate"
[decimal]$baseRevenue = $BaseUS + $BaseInternational + $BaseSams + $BaseCorporateRevenue
foreach ($result in $results) {
    $row = $result.Schedule[0]
    $outcome = $Outcomes | Where-Object { $_.ID -eq $result.ID }
    "$($result.ID)|$(N2 $row.Revenue)|$(P2 (($row.Revenue/$baseRevenue)-1))|$(P2 $row.OperatingMargin)|$(P2 ($row.Capex/$row.Revenue))|$(P2 ($row.DA/$row.Revenue))|$(P2 $outcome.TaxRate)"
}

[decimal]$fy26Revenue = 713163
[decimal]$fy27GuidedRevenueProxy = $fy26Revenue * (1 + [decimal]0.045)
[decimal]$latestQuarterAnnualizedRevenue = 187937 * 4
[decimal]$underlyingQuarterOperatingIncome = 7876 * (1 + [decimal]0.174 - [decimal]0.075)
[decimal]$underlyingQuarterOperatingMargin = $underlyingQuarterOperatingIncome / 187937
[decimal]$latestQuarterAnnualizedCapex = (14181 - 6684) * 4
[decimal]$latestQuarterAnnualizedDA = (7746 - 3821) * 4
"PERIOD 1 REFERENCES: FY27 guided revenue-growth midpoint=4.50%; FY27 revenue proxy=$(N2 $fy27GuidedRevenueProxy); latest-quarter annualized revenue=$(N2 $latestQuarterAnnualizedRevenue); underlying op margin excluding 750bp tariff effect=$(P2 $underlyingQuarterOperatingMargin); annualized capex=$(N2 $latestQuarterAnnualizedCapex); annualized D&A=$(N2 $latestQuarterAnnualizedDA); adjusted tax rate=24.80%; FY27 capex guidance=4.00%; long-term sales target=4.00%; long-term capex target midpoint=3.25%"
"PERIOD 1 COMPONENT BUILD: ID|2.5-month FY27 guided run-rate|9.5-month implied next-year run-rate|Blended period-1 revenue"
foreach ($result in $results) {
    [decimal]$guidedPiece = $fy27GuidedRevenueProxy * ([decimal]2.5/[decimal]12)
    [decimal]$nextYearRunRate = ($result.Schedule[0].Revenue - $guidedPiece) / ([decimal]9.5/[decimal]12)
    "$($result.ID)|$(N2 $fy27GuidedRevenueProxy)|$(N2 $nextYearRunRate)|$(N2 $result.Schedule[0].Revenue)"
}

# Reconciliation checks used to catch transcription or roll-forward errors.
foreach ($result in $results) {
    foreach ($row in $result.Schedule) {
        [decimal]$bridgeCheck = $row.CommonNI + $row.DA - $row.Capex - $row.WCInvestment - $row.OtherReinvestment + $row.NetBorrowing
        if ([math]::Abs([double]($bridgeCheck - $row.OwnerCash)) -gt 0.000001) { throw "Owner-cash bridge failed for $($result.ID) period $($row.Period)" }
        if ([math]::Abs([double](($row.Debt/$row.InvestedCapital) - $Leverage)) -gt 0.000001) { throw "Leverage roll-forward failed for $($result.ID) period $($row.Period)" }
    }
}
if ([math]::Abs([double]($probabilityTotal - [decimal]1)) -gt 1e-9) { throw "Probabilities do not sum to one" }
"VALIDATION: all 40 owner-cash bridges reconcile; debt/invested-capital remains L in all base schedules; probabilities sum to $probabilityTotal."
