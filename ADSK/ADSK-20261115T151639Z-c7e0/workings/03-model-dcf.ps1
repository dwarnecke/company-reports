Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Autodesk model-stage DCF. Monetary inputs and outputs are USD millions except per-share amounts.
# Decimal arithmetic is used throughout; discount factors are built by repeated multiplication.

[decimal]$Treasury10Y = [decimal]5.15 / [decimal]100
[decimal]$ImpliedErp = [decimal]4.41 / [decimal]100
[decimal]$R = $Treasury10Y + $ImpliedErp
[datetime]$ValuationDate = [datetime]'2026-11-15'
[decimal]$Shares = 210
[decimal]$ExcessCash = 327
[decimal]$StrategicInvestments = 392
[decimal]$ExcessAssets = $ExcessCash + $StrategicInvestments

# Pro-forma opening capital at the valuation date. July 31 equity is adjusted for the
# disclosed MaintainX cash purchase and debt financing, but not for unreported Q3 cash flow.
[decimal]$OpeningDebt = 4500
[decimal]$OpeningEquity = 3383
[decimal]$OpeningInvestedCapital = $OpeningDebt + $OpeningEquity - $ExcessAssets
[decimal]$L = $OpeningDebt / $OpeningInvestedCapital

# Analytical operating balance sheet. NWC uses disclosed current operating accounts;
# the balancing long-term operating asset includes PP&E, ROU assets, goodwill,
# intangibles, contract assets and the pro-forma MaintainX operating asset.
[decimal]$OpeningNwc = 684 + 831 - 457 - 354 - 63 - 4036 - 222 - 173
[decimal]$OpeningLongOperatingAssets = $OpeningInvestedCapital - $OpeningNwc

[decimal]$Fy27RevenueMid = 8320
[decimal]$Fy27Q4Implied = $Fy27RevenueMid - 1934 - 2046 - ([decimal](2125 + 2140) / 2)
[decimal]$P1Q4Fy27Fraction = [decimal]77 / [decimal]92
[decimal]$Fy27Q1Weight = 1934 / $Fy27RevenueMid
[decimal]$Fy27Q2Weight = 2046 / $Fy27RevenueMid
[decimal]$Fy27Q3Weight = ([decimal](2125 + 2140) / 2) / $Fy27RevenueMid
[decimal]$Fy27Q4Weight = $Fy27Q4Implied / $Fy27RevenueMid
[decimal]$P1Fy28Weight = $Fy27Q1Weight + $Fy27Q2Weight + $Fy27Q3Weight + ([decimal]15 / [decimal]92) * $Fy27Q4Weight

[decimal]$OpeningWeightedDebtRate = ((500 * [decimal]0.035) + (500 * [decimal]0.0285) + (1000 * [decimal]0.024) + (500 * [decimal]0.053) + (500 * [decimal]0.0505) + (500 * [decimal]0.0565) + (1000 * [decimal]0.0417)) / $OpeningDebt
$InterestRates = @(
    $OpeningWeightedDebtRate, [decimal]0.04400, [decimal]0.04600, [decimal]0.04700, [decimal]0.04800,
    [decimal]0.04900, [decimal]0.05000, [decimal]0.05100, [decimal]0.05200, [decimal]0.05350
)

function D([string]$Text) { return [decimal]$Text }

# Core, Platform and Operations are analytical revenue drivers inside Autodesk's one
# reportable segment. They are not additional GAAP segments.
$Outcomes = @(
    [ordered]@{
        Id='O1'; Name='Platform takeoff'; Probability=(D '0.30'); G=(D '0.035')
        P1Core=(D '7335'); P1Platform=(D '1570'); P1Operations=(D '135')
        CoreGrowth=[decimal[]]@('0','.08','.08','.07','.06','.06','.055','.05','.045','.042')
        PlatformGrowth=[decimal[]]@('0','.32','.30','.28','.25','.10','.08','.06','.05','.04')
        OperationsGrowth=[decimal[]]@('0','.10','.10','.10','.10','.08','.07','.06','.05','.04')
        OpMargin=[decimal[]]@('.260','.275','.290','.300','.310','.315','.320','.322','.323','.323')
        Tax=[decimal[]]@('.180','.185','.190','.190','.190','.190','.190','.190','.190','.190')
        DA=[decimal[]]@('.030','.028','.026','.024','.023','.022','.021','.020','.020','.020')
        Capex=[decimal[]]@('.009','.010','.011','.011','.011','.011','.0105','.010','.010','.010')
        WC=[decimal[]]@('.030','.025','.020','.015','.010','.0105','.011','.0115','.012','.012')
        Other=[decimal[]]@('.008','.0075','.007','.0065','.006','.0058','.0055','.0052','.005','.005')
    },
    [ordered]@{
        Id='O2'; Name='Operations breakout'; Probability=(D '0.17'); G=(D '0.035')
        P1Core=(D '7490'); P1Platform=(D '1255'); P1Operations=(D '230')
        CoreGrowth=[decimal[]]@('0','.07','.06','.05','.04','.045','.04','.04','.035','.032')
        PlatformGrowth=[decimal[]]@('0','.06','.05','.05','.04','.05','.045','.04','.04','.035')
        OperationsGrowth=[decimal[]]@('0','.90','.90','.85','.80','.15','.12','.09','.07','.05')
        OpMargin=[decimal[]]@('.250','.255','.260','.270','.280','.290','.297','.302','.305','.305')
        Tax=[decimal[]]@('.180','.185','.190','.190','.190','.190','.190','.190','.190','.190')
        DA=[decimal[]]@('.034','.034','.033','.032','.032','.030','.028','.027','.026','.025')
        Capex=[decimal[]]@('.009','.0095','.010','.010','.010','.010','.0095','.009','.009','.009')
        WC=[decimal[]]@('.035','.030','.022','.015','.012','.0115','.011','.0105','.010','.010')
        Other=[decimal[]]@('.012','.013','.013','.0125','.012','.0115','.011','.011','.011','.011')
    },
    [ordered]@{
        Id='O3'; Name='Core compounding'; Probability=(D '0.41'); G=(D '0.030')
        P1Core=(D '7400'); P1Platform=(D '1180'); P1Operations=(D '200')
        CoreGrowth=[decimal[]]@('0','.075','.075','.070','.065','.045','.042','.038','.034','.031')
        PlatformGrowth=[decimal[]]@('0','.05','.05','.045','.04','.035','.035','.033','.032','.030')
        OperationsGrowth=[decimal[]]@('0','.20','.18','.15','.12','.08','.07','.06','.05','.04')
        OpMargin=[decimal[]]@('.265','.280','.295','.305','.315','.320','.323','.325','.325','.325')
        Tax=[decimal[]]@('.180','.185','.190','.190','.190','.190','.190','.190','.190','.190')
        DA=[decimal[]]@('.031','.028','.025','.023','.022','.021','.020','.019','.0185','.018')
        Capex=[decimal[]]@('.0085','.0085','.008','.008','.008','.0078','.0075','.0073','.007','.007')
        WC=[decimal[]]@('.030','.020','.015','.010','.007','.006','.0055','.005','.0045','.004')
        Other=[decimal[]]@('.006','.006','.0065','.007','.008','.0085','.009','.0095','.010','.010')
    },
    [ordered]@{
        Id='O4'; Name='Open-stack erosion'; Probability=(D '0.11'); G=(D '-0.010')
        P1Core=(D '7110'); P1Platform=(D '1145'); P1Operations=(D '197')
        CoreGrowth=[decimal[]]@('0','.010','.010','.000','-.010','-.030','-.030','-.025','-.020','-.015')
        PlatformGrowth=[decimal[]]@('0','.08','.07','.06','.05','.00','-.01','-.01','-.01','-.01')
        OperationsGrowth=[decimal[]]@('0','.25','.20','.15','.10','.03','.02','.01','.00','-.01')
        OpMargin=[decimal[]]@('.250','.245','.240','.230','.225','.190','.170','.150','.130','.115')
        Tax=[decimal[]]@('.180','.185','.190','.190','.190','.190','.190','.190','.190','.190')
        DA=[decimal[]]@('.032','.030','.028','.026','.025','.024','.023','.022','.021','.020')
        Capex=[decimal[]]@('.009','.009','.010','.010','.010','.0105','.011','.0115','.012','.012')
        WC=[decimal[]]@('.020','.010','.005','.002','.002','-.002','-.004','-.006','-.008','-.010')
        Other=[decimal[]]@('.008','.008','.008','.008','.008','.008','.008','.008','.008','.008')
    }
)

function Build-Outcome {
    param(
        [hashtable]$O,
        [decimal]$DiscountRate = $R,
        [switch]$NoBorrowing,
        [switch]$HoldPreFadeRatios
    )

    [decimal]$Debt = $OpeningDebt
    [decimal]$Nwc = $OpeningNwc
    [decimal]$LongOps = $OpeningLongOperatingAssets
    [decimal]$Df = 1
    [decimal]$PvExplicit = 0
    [decimal]$Core = 0
    [decimal]$Platform = 0
    [decimal]$Operations = 0
    [decimal]$PreviousRevenue = $Fy27RevenueMid
    $Rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            $Core = $O.P1Core
            $Platform = $O.P1Platform
            $Operations = $O.P1Operations
        } else {
            $Core = $Core * (1 + $O.CoreGrowth[$i])
            $Platform = $Platform * (1 + $O.PlatformGrowth[$i])
            $Operations = $Operations * (1 + $O.OperationsGrowth[$i])
        }
        [decimal]$Revenue = $Core + $Platform + $Operations
        [decimal]$Growth = ($Revenue / $PreviousRevenue) - 1
        $PreviousRevenue = $Revenue

        [int]$RatioIndex = $i
        if ($HoldPreFadeRatios -and $i -ge 5) { $RatioIndex = 4 }
        [decimal]$OpMargin = $O.OpMargin[$RatioIndex]
        [decimal]$TaxRate = $O.Tax[$RatioIndex]
        [decimal]$DaRatio = $O.DA[$RatioIndex]
        [decimal]$CapexRatio = $O.Capex[$RatioIndex]
        [decimal]$WcRatio = $O.WC[$RatioIndex]
        [decimal]$OtherRatio = $O.Other[$RatioIndex]

        [decimal]$Ebit = $Revenue * $OpMargin
        [decimal]$Interest = $Debt * $InterestRates[$i]
        [decimal]$Pretax = $Ebit - $Interest
        [decimal]$Taxes = if ($Pretax -gt 0) { $Pretax * $TaxRate } else { 0 }
        [decimal]$NetIncome = $Pretax - $Taxes
        [decimal]$Da = $Revenue * $DaRatio
        [decimal]$Capex = $Revenue * $CapexRatio
        [decimal]$WcInvestment = $Revenue * $WcRatio
        [decimal]$OtherInvestment = $Revenue * $OtherRatio
        [decimal]$NetInvestment = $Capex - $Da + $WcInvestment + $OtherInvestment
        [decimal]$NetBorrowing = if ($NoBorrowing) { 0 } else { $L * $NetInvestment }
        [decimal]$OwnerCash = $NetIncome + $Da - $Capex - $WcInvestment - $OtherInvestment + $NetBorrowing

        $Df = $Df * (1 + $DiscountRate)
        [decimal]$PvOwnerCash = $OwnerCash / $Df
        $PvExplicit += $PvOwnerCash

        $Nwc += $WcInvestment
        $LongOps += ($Capex - $Da + $OtherInvestment)
        [decimal]$InvestedCapital = $Nwc + $LongOps
        $Debt += $NetBorrowing
        [decimal]$OwnerCapital = $InvestedCapital - $Debt

        $Rows += [pscustomobject]@{
            Period=$i+1; EndDate=$ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Core=$Core; Platform=$Platform; Operations=$Operations; Revenue=$Revenue; Growth=$Growth
            OpMargin=$OpMargin; Ebit=$Ebit; Interest=$Interest; Pretax=$Pretax; TaxRate=$TaxRate; Taxes=$Taxes; NetIncome=$NetIncome
            Da=$Da; Capex=$Capex; WcInvestment=$WcInvestment; OtherInvestment=$OtherInvestment
            NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash; Df=$Df; PvOwnerCash=$PvOwnerCash
            Nwc=$Nwc; LongOps=$LongOps; InvestedCapital=$InvestedCapital; Debt=$Debt; OwnerCapital=$OwnerCapital
        }
    }

    $Last = $Rows[-1]
    [int]$TerminalRatioIndex = if ($HoldPreFadeRatios) { 4 } else { 9 }
    [decimal]$TerminalRevenue = $Last.Revenue * (1 + $O.G)
    [decimal]$TerminalEbit = $TerminalRevenue * $O.OpMargin[$TerminalRatioIndex]
    [decimal]$TerminalInterest = $Last.Debt * $InterestRates[-1]
    if ($NoBorrowing) { $TerminalInterest = $OpeningDebt * $InterestRates[-1] }
    [decimal]$TerminalPretax = $TerminalEbit - $TerminalInterest
    [decimal]$TerminalTaxes = if ($TerminalPretax -gt 0) { $TerminalPretax * $O.Tax[$TerminalRatioIndex] } else { 0 }
    [decimal]$TerminalNetIncome = $TerminalPretax - $TerminalTaxes
    [decimal]$TerminalDa = $TerminalRevenue * $O.DA[$TerminalRatioIndex]
    [decimal]$TerminalCapex = $TerminalRevenue * $O.Capex[$TerminalRatioIndex]
    [decimal]$TerminalWc = $TerminalRevenue * $O.WC[$TerminalRatioIndex]
    [decimal]$TerminalOther = $TerminalRevenue * $O.Other[$TerminalRatioIndex]
    [decimal]$TerminalNetInvestment = $TerminalCapex - $TerminalDa + $TerminalWc + $TerminalOther
    [decimal]$TerminalNetBorrowing = if ($NoBorrowing) { 0 } else { $L * $TerminalNetInvestment }
    [decimal]$TerminalOwnerCash = $TerminalNetIncome + $TerminalDa - $TerminalCapex - $TerminalWc - $TerminalOther + $TerminalNetBorrowing
    [decimal]$TerminalValue = $TerminalOwnerCash / ($DiscountRate - $O.G)
    [decimal]$PvTerminal = $TerminalValue / $Df
    [decimal]$EquityValueUnfloored = $PvExplicit + $PvTerminal + $ExcessAssets
    [decimal]$PerShareUnfloored = $EquityValueUnfloored / $Shares
    [decimal]$PerShare = if ($PerShareUnfloored -lt 0) { 0 } else { $PerShareUnfloored }

    [decimal]$Nopat = $TerminalEbit * (1 - $O.Tax[$TerminalRatioIndex])
    [decimal]$ReinvestmentRate = if ($Nopat -ne 0) { $TerminalNetInvestment / $Nopat } else { 0 }
    [decimal]$ImpliedRonic = if ($ReinvestmentRate -ne 0) { $O.G / $ReinvestmentRate } else { 0 }
    # The balance-sheet cross-check uses the period-10-to-terminal increment, so it
    # measures the same steady-state growth as g / reinvestment rate.
    [decimal]$Period10Nopat = $Rows[-1].Ebit * (1 - $Rows[-1].TaxRate)
    [decimal]$DeltaNopat = $Nopat - $Period10Nopat
    [decimal]$BalanceSheetReturn = if ($TerminalNetInvestment -ne 0) { $DeltaNopat / $TerminalNetInvestment } else { 0 }

    return [pscustomobject]@{
        Id=$O.Id; Name=$O.Name; Probability=$O.Probability; G=$O.G; Rows=$Rows
        Terminal=[pscustomobject]@{
            Revenue=$TerminalRevenue; OpMargin=$O.OpMargin[$TerminalRatioIndex]; Ebit=$TerminalEbit
            NetIncome=$TerminalNetIncome; Da=$TerminalDa; Capex=$TerminalCapex; Wc=$TerminalWc
            Other=$TerminalOther; NetInvestment=$TerminalNetInvestment; NetBorrowing=$TerminalNetBorrowing
            OwnerCash=$TerminalOwnerCash; ReinvestmentRate=$ReinvestmentRate; ImpliedRonic=$ImpliedRonic
            BalanceSheetReturn=$BalanceSheetReturn; Value=$TerminalValue; Pv=$PvTerminal
        }
        PvExplicit=$PvExplicit; EquityValueUnfloored=$EquityValueUnfloored
        PerShareUnfloored=$PerShareUnfloored; PerShare=$PerShare
    }
}

function F([decimal]$x, [int]$n=1) { return $x.ToString("N$n") }
function P([decimal]$x, [int]$n=1) { return ($x * 100).ToString("N$n") + '%' }

$Models = @{}
foreach ($O in $Outcomes) {
    $Base = Build-Outcome -O $O
    $NoBorrow = Build-Outcome -O $O -NoBorrowing
    $LowRate = Build-Outcome -O $O -DiscountRate ($R - (D '.01'))
    $HighRate = Build-Outcome -O $O -DiscountRate ($R + (D '.01'))
    $PreFade = Build-Outcome -O $O -HoldPreFadeRatios
    $Models[$O.Id] = [pscustomobject]@{ Base=$Base; NoBorrow=$NoBorrow; LowRate=$LowRate; HighRate=$HighRate; PreFade=$PreFade }
}

# Funding-break recovery: an optimistic liquidation upper bound excludes deferred-revenue
# claims, ignores administrative costs, and gives strategic investments 50% recovery.
[decimal]$O5Recoverable = 1827 + ($StrategicInvestments * (D '.50')) + (684 * (D '.80')) + (831 * (D '.25')) + (124 * (D '.20'))
[decimal]$O5PriorityClaims = $OpeningDebt + 457 + 354 + (63 + 203) + (52 + 175)
[decimal]$O5UnflooredEquity = $O5Recoverable - $O5PriorityClaims
[decimal]$O5UnflooredPerShare = $O5UnflooredEquity / $Shares
[decimal]$O5PerShare = 0

"CONSTANTS"
"r=$($R.ToString('0.0000000000')); Treasury=$($Treasury10Y.ToString('0.0000000000')); ERP=$($ImpliedErp.ToString('0.0000000000')); L=$($L.ToString('0.0000000000')); IC=$OpeningInvestedCapital; shares=$Shares; excess_assets=$ExcessAssets"
"P1 bridge: implied FY27 Q4=$($Fy27Q4Implied.ToString('0.000')); FY27 Q4 future fraction=$($P1Q4Fy27Fraction.ToString('0.000000')); FY28 future weight=$($P1Fy28Weight.ToString('0.000000'))"

foreach ($O in $Outcomes) {
    $M = $Models[$O.Id]
    ""
    "$($O.Id) $($O.Name.ToUpper())"
    "Period|End|Core|Platform|Operations|Revenue|Growth|Op margin|EBIT|Interest|Pretax|Tax rate|Taxes|Net income"
    foreach ($Row in $M.Base.Rows) {
        "$($Row.Period)|$($Row.EndDate)|$(F $Row.Core)|$(F $Row.Platform)|$(F $Row.Operations)|$(F $Row.Revenue)|$(P $Row.Growth)|$(P $Row.OpMargin)|$(F $Row.Ebit)|$(F $Row.Interest)|$(F $Row.Pretax)|$(P $Row.TaxRate)|$(F $Row.Taxes)|$(F $Row.NetIncome)"
    }
    "Period|D&A|Capex|WC investment|Other reinvestment|Net investment|Net borrowing|Owner cash|Discount factor|PV owner cash"
    foreach ($Row in $M.Base.Rows) {
        "$($Row.Period)|$(F $Row.Da)|$(F $Row.Capex)|$(F $Row.WcInvestment)|$(F $Row.OtherInvestment)|$(F $Row.NetInvestment)|$(F $Row.NetBorrowing)|$(F $Row.OwnerCash)|$(F $Row.Df 4)|$(F $Row.PvOwnerCash)"
    }
    "Period|Operating NWC|Long-term operating assets|Invested capital|Debt|Owner capital"
    foreach ($Row in $M.Base.Rows) {
        "$($Row.Period)|$(F $Row.Nwc)|$(F $Row.LongOps)|$(F $Row.InvestedCapital)|$(F $Row.Debt)|$(F $Row.OwnerCapital)"
    }
    $T = $M.Base.Terminal
    "Terminal: revenue=$(F $T.Revenue); op_margin=$(P $T.OpMargin); NI=$(F $T.NetIncome); DA=$(F $T.Da); capex=$(F $T.Capex); WC=$(F $T.Wc); other=$(F $T.Other); net_investment=$(F $T.NetInvestment); net_borrowing=$(F $T.NetBorrowing); owner_cash=$(F $T.OwnerCash); reinvestment_rate=$(P $T.ReinvestmentRate); implied_RONIC=$(P $T.ImpliedRonic); BS_return=$(P $T.BalanceSheetReturn)"
    "Valuation: explicit_PV=$(F $M.Base.PvExplicit); terminal_PV=$(F $T.Pv); excess_assets=$(F $ExcessAssets); equity=$(F $M.Base.EquityValueUnfloored); per_share=$(F $M.Base.PerShare 2); no_borrow=$(F $M.NoBorrow.PerShare 2); r_minus_100bp=$(F $M.LowRate.PerShare 2); r_plus_100bp=$(F $M.HighRate.PerShare 2); pre_fade_ratios=$(F $M.PreFade.PerShare 2)"
}

""
"O5 FUNDING BREAK"
"recoverable=$(F $O5Recoverable); priority_claims=$(F $O5PriorityClaims); unfloored_equity=$(F $O5UnflooredEquity); unfloored_per_share=$(F $O5UnflooredPerShare 2); floored_per_share=$(F $O5PerShare 2)"

[decimal]$Weighted = 0
foreach ($O in $Outcomes) { $Weighted += $O.Probability * $Models[$O.Id].Base.PerShare }
$Weighted += (D '.01') * $O5PerShare
"weighted_per_share=$(F $Weighted 2)"
