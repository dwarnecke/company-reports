# Apple Inc. (AAPL) scenario DCF, valuation date 2026-11-09.
# All monetary inputs and outputs are USD millions except per-share values.
# Percentages in the input arrays are entered as whole percentages and converted below.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Common constants and sourced opening balances.
[decimal]$Treasury10Y = 0.0486       # U.S. Treasury, 2026-11-06
[decimal]$ImpliedErp = 0.0441        # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$R = $Treasury10Y + $ImpliedErp
[decimal]$Shares = 14590.553
[decimal]$GrossExcessAssets = 106935
[decimal]$OpeningDebt = 80111
[decimal]$NetExcessAssets = $GrossExcessAssets - $OpeningDebt
[decimal]$OpeningInvestedCapital = 85269
[decimal]$L = $OpeningDebt / $OpeningInvestedCapital
[decimal]$OperatingCash = 30000
[decimal]$OpeningNwc = -40877
[decimal]$OpeningFixedAndIntangible = 52084 + 20278
[decimal]$OpeningOtherNetOperatingAssets = $OpeningInvestedCapital - $OperatingCash - $OpeningNwc - $OpeningFixedAndIntangible
[datetime]$ValuationDate = '2026-11-09'

$Segments = @('iPhone','Mac','iPad','Wearables','Services')
$OpeningRevenue = [ordered]@{
    iPhone = [decimal]254098
    Mac = [decimal]37929
    iPad = [decimal]27929
    Wearables = [decimal]35577
    Services = [decimal]123301
}
[decimal]$OpeningRevenueTotal = 478834

# Interest on opening debt. The curve fades from Apple's current fixed/hedged portfolio
# toward a sustainable refinancing rate near the current 10-year Treasury plus 40 bp.
$DebtRatePct = @(3.20,3.35,3.55,3.75,3.95,4.15,4.40,4.65,4.95,5.26)

function D([double]$x) { return [decimal]$x }
function P([double]$x) { return ([decimal]$x / [decimal]100) }
function Arr([string]$s) { return @($s.Split(',') | ForEach-Object { [decimal]::Parse($_,[Globalization.CultureInfo]::InvariantCulture) }) }

# Central representative paths within the ranges set in the Weigh stage.
$Outcomes = @(
    [ordered]@{
        Id='O1'; Name='Ecosystem renewal'; Probability=(D 0.23); TerminalGrowth=(P 3.5); TerminalRoc=(P 60)
        Growth=@{
            iPhone=(Arr '9,8,8,7,7,6,5.5,5,4.5,4'); Mac=(Arr '6,6,5.5,5,5,4.5,4,4,3.5,3')
            iPad=(Arr '5,5,4.5,4,4,3.5,3,3,2.5,2'); Wearables=(Arr '7,7,7,6,6,5.5,5,4.5,4,3.5')
            Services=(Arr '10,10,10,9,9,8,7,6.5,6,5.5')
        }
        ProductGm=(Arr '36.5,37.5,38.5,39.5,40,40.5,40.8,41,41,41'); ServiceGm=(Arr '74,74.5,75,75.5,76,76,76,75.8,75.5,75')
        RandD=(Arr '11.2,12,12.8,13.5,14,14,14,14,14,14'); Sga=(Arr '6.8,6.8,6.7,6.7,6.6,6.6,6.6,6.5,6.5,6.5')
        Tax=(Arr '17,17,17,17,17,17,17,17,17,17'); Capex=(Arr '3.4,3.8,4.2,4.4,4.5,4.6,4.7,4.8,4.9,4.9')
        Da=(Arr '2.9,3,3.2,3.4,3.5,3.5,3.5,3.5,3.4,3.3'); NwcPct=(Arr '-8.5,-8.5,-8.5,-8.5,-8.5,-8.5,-8.5,-8.5,-8.5,-8.5')
        OtherReinv=(Arr '0.6,0.8,1,1,0.8,0.6,0.5,0.4,0.3,0.3'); Sbc=(Arr '3,3,3,2.9,2.9,2.8,2.8,2.8,2.8,2.8')
        BaseIndex=(Arr '102,104,107,110,113,116,119,122,125,128'); AccountIndex=(Arr '104,108,112,117,122,127,132,137,142,147')
        RegBlocs=(Arr '0,0,0,0,0,0,0,0,0,0'); NewShare=(Arr '0.5,1.5,3,5,6,7,8,9,10,11')
        GrowthAttributed=(Arr '2,5,9,14,20,26,31,36,41,46'); InterfaceCause=(Arr '0,0,0,0,0,0,0,0,0,0'); CostCause=(Arr '0,0,0,0,0,0,0,0,0,0')
    },
    [ordered]@{
        Id='O2'; Name='Durable incumbency'; Probability=(D 0.45); TerminalGrowth=(P 3.0); TerminalRoc=(P 45)
        Growth=@{
            iPhone=(Arr '7,5.5,5,4.5,4,3.5,3.5,3,3,2.5'); Mac=(Arr '4,4,3.5,3.5,3,2.5,2.5,2,2,2')
            iPad=(Arr '3,3,2.5,2.5,2,2,2,1.5,1.5,1.5'); Wearables=(Arr '4,4,3.5,3.5,3,2.5,2.5,2.5,2,2')
            Services=(Arr '8.5,7,6.5,6,5.5,5,4.5,4.5,4,4')
        }
        ProductGm=(Arr '36,36.5,37,37.5,37.8,38,37.8,37.5,37.2,37'); ServiceGm=(Arr '73.5,73.5,73.5,73.5,73,72.5,72,71.5,71,70.5')
        RandD=(Arr '12.8,12.8,13,13,13,13,13,13,13,13'); Sga=(Arr '7.4,7.4,7.4,7.4,7.4,7.4,7.4,7.4,7.4,7.4')
        Tax=(Arr '17,17,17,17,17,17,17,17,17,17'); Capex=(Arr '2.8,3,3.1,3.2,3.4,3.6,3.8,4,4.1,4.2')
        Da=(Arr '2.8,2.8,2.8,2.8,2.8,2.8,2.8,2.7,2.7,2.6'); NwcPct=(Arr '-8.5,-8.5,-8.5,-8.5,-8.5,-8.5,-8.5,-8.5,-8.5,-8.5')
        OtherReinv=(Arr '0.3,0.3,0.3,0.3,0.3,0.3,0.25,0.25,0.2,0.2'); Sbc=(Arr '3,3,3,3,3,3,3,3,3,3')
        BaseIndex=(Arr '102,103,104,105,106,107,108,109,110,111'); AccountIndex=(Arr '103,106,109,112,115,118,121,124,127,130')
        RegBlocs=(Arr '0,0,1,1,1,1,1,1,1,1'); NewShare=(Arr '0,0.5,1,1.5,2,2.5,3,3.5,4,4.5')
        GrowthAttributed=(Arr '0,2,4,6,8,10,11,12,13,14'); InterfaceCause=(Arr '0,0,0,0,0,0,0,0,0,0'); CostCause=(Arr '0,0,0,0,0,0,0,0,0,0')
    },
    [ordered]@{
        Id='O3'; Name='Regulated platform'; Probability=(D 0.16); TerminalGrowth=(P 2.5); TerminalRoc=(P 30)
        Growth=@{
            iPhone=(Arr '6,3.5,3,2.5,2,2,1.8,1.5,1.5,1.3'); Mac=(Arr '3,2,2,1.5,1.5,1.5,1.2,1.2,1,1')
            iPad=(Arr '2,1.5,1,1,1,1,1,0.8,0.8,0.8'); Wearables=(Arr '3,2,1.5,1.5,1,1,1,1,0.8,0.8')
            Services=(Arr '8,5,3,2,1,1,1,1,1,1')
        }
        ProductGm=(Arr '37,36.5,36,35.5,35,34.5,34,33.5,33,32.5'); ServiceGm=(Arr '73,70,68,66,65,64,63.5,63,62.5,62')
        RandD=(Arr '11.8,12,12.2,12.2,12.7,12.7,12.7,12.7,12.7,12.7'); Sga=(Arr '7.5,7.6,7.7,7.8,7.8,7.8,7.8,7.8,7.8,7.8')
        Tax=(Arr '17,17,17,17.5,17.5,18,18,18,18,18'); Capex=(Arr '2.8,2.8,2.9,3,3.1,3.2,3.4,3.5,3.7,3.75')
        Da=(Arr '2.8,2.8,2.8,2.8,2.7,2.7,2.7,2.6,2.6,2.5'); NwcPct=(Arr '-8.2,-8,-7.8,-7.6,-7.4,-7.2,-7,-6.8,-6.6,-6.5')
        OtherReinv=(Arr '0.5,0.5,0.5,0.5,0.4,0.4,0.4,0.3,0.3,0.3'); Sbc=(Arr '3,3,3,3,3,3,3,3,3,3')
        BaseIndex=(Arr '101,102,103,104,105,106,107,108,109,110'); AccountIndex=(Arr '102,104,106,108,110,112,114,116,118,120')
        RegBlocs=(Arr '1,1,2,2,2,2,2,2,2,2'); NewShare=(Arr '0,0.5,1,1.5,2,2.5,3,3,3,3')
        GrowthAttributed=(Arr '0,1,2,3,4,5,6,7,8,9'); InterfaceCause=(Arr '0,0,0,0,0,0,0,0,0,0'); CostCause=(Arr '0,0,0,0,0,0,0,0,0,0')
    },
    [ordered]@{
        Id='O4'; Name='Compute squeeze'; Probability=(D 0.09); TerminalGrowth=(P 2.0); TerminalRoc=(P 25)
        Growth=@{
            iPhone=(Arr '7,5,4.5,4,3.5,3,2.5,2.5,2,2'); Mac=(Arr '3.5,3,3,2.5,2.5,2,2,1.8,1.5,1.5')
            iPad=(Arr '2.5,2,2,1.8,1.5,1.5,1.3,1.2,1,1'); Wearables=(Arr '3.5,3,2.5,2.5,2,2,1.8,1.5,1.5,1.2')
            Services=(Arr '8,6.5,6,5.5,5,4,3.5,3,2.5,2')
        }
        ProductGm=(Arr '35.5,34.5,34,33.5,33,32.5,32,31.5,31,30.5'); ServiceGm=(Arr '72,70,68,66,65,64,63,62,61,60')
        RandD=(Arr '12,12.5,13,13.2,14,14,14,13.9,13.9,13.8'); Sga=(Arr '7,7.2,7.4,7.5,7.5,7.5,7.5,7.5,7.5,7.5')
        Tax=(Arr '17,17,17,17,17.5,17.5,18,18,18,18'); Capex=(Arr '4,4.5,4.7,4.8,4.8,4.7,4.6,4.5,4.4,4.35')
        Da=(Arr '2.9,3.1,3.3,3.5,3.6,3.6,3.6,3.6,3.5,3.4'); NwcPct=(Arr '-8.3,-8.1,-8,-7.9,-7.8,-7.7,-7.6,-7.5,-7.4,-7.3')
        OtherReinv=(Arr '1,1.3,1.5,1.5,1.2,1,0.8,0.6,0.5,0.4'); Sbc=(Arr '3.1,3.1,3.1,3.1,3.1,3.1,3.1,3.1,3.1,3.1')
        BaseIndex=(Arr '102,104,106,108,110,112,114,116,118,120'); AccountIndex=(Arr '103,106,109,112,115,118,121,124,127,130')
        RegBlocs=(Arr '0,0,0,0,0,0,0,0,0,0'); NewShare=(Arr '0,0.5,1,1.5,2,2.5,3,3,3,3')
        GrowthAttributed=(Arr '0,1,2,3,4,5,6,7,8,9'); InterfaceCause=(Arr '0,0,0,0,0,0,0,0,0,0'); CostCause=(Arr '1,1,1,1,1,1,1,1,1,1')
    },
    [ordered]@{
        Id='O5'; Name='Interface loss'; Probability=(D 0.065); TerminalGrowth=(P 0.5); TerminalRoc=$R
        Growth=@{
            iPhone=(Arr '6,-1,-2,-3,-4,-4,-3.5,-3,-2,-1'); Mac=(Arr '3,-1,-2,-3,-4,-4,-3.5,-3,-2,-1')
            iPad=(Arr '2,-1,-2,-3,-4,-4,-3.5,-3,-2,-1'); Wearables=(Arr '3,-1,-2,-3,-4,-4,-3.5,-3,-2,-1')
            Services=(Arr '8,0,-2,-4,-5,-5,-4,-3,-2,-1')
        }
        ProductGm=(Arr '35,33.5,32,31,30,29.5,29,28.5,28,27.5'); ServiceGm=(Arr '72,68,64,61,58,56,54,52,50,48')
        RandD=(Arr '11,12,13,13.5,14,14.5,15,15,15,15'); Sga=(Arr '7,8,9,10,10.5,11,11,11,11,11')
        Tax=(Arr '17,17,17,17,18,18,18,18,18,18'); Capex=(Arr '2.5,2.5,2.4,2.3,2.2,2.1,2,1.95,1.92,1.92')
        Da=(Arr '2.8,2.7,2.6,2.5,2.4,2.3,2.2,2.1,2,1.8'); NwcPct=(Arr '-8,-7.5,-7,-6.5,-6,-5.5,-5,-4.5,-4,-3.5')
        OtherReinv=(Arr '0.4,0.4,0.4,0.4,0.3,0.3,0.3,0.2,0.2,0.2'); Sbc=(Arr '3.2,3.3,3.4,3.5,3.6,3.7,3.8,3.9,4,4')
        BaseIndex=(Arr '101,99,96,92,88,84,80,76,72,68'); AccountIndex=(Arr '102,101,99,96,92,88,84,80,76,72')
        RegBlocs=(Arr '0,0,0,0,0,0,0,0,0,0'); NewShare=(Arr '0,0,0,0,0,0,0,0,0,0')
        GrowthAttributed=(Arr '0,0,0,0,0,0,0,0,0,0'); InterfaceCause=(Arr '0,1,1,1,1,1,1,1,1,1'); CostCause=(Arr '0,0,0,0,0,0,0,0,0,0')
    }
)

function Get-DiscountFactors([decimal]$Rate) {
    $f = [decimal]1
    $a = @()
    1..10 | ForEach-Object { $f = $f * ([decimal]1 + $Rate); $a += $f }
    return ,$a
}

function Invoke-Outcome([System.Collections.IDictionary]$o, [decimal]$NetBorrowingShare, [switch]$PreFade) {
    $discountFactors = Get-DiscountFactors $R
    $rows = @()
    $seg = [ordered]@{}
    foreach($s in $Segments) { $seg[$s] = [decimal]$OpeningRevenue[$s] }
    [decimal]$debt = $OpeningDebt
    [decimal]$ic = $OpeningInvestedCapital
    [decimal]$fixed = $OpeningFixedAndIntangible
    [decimal]$otherNet = $OpeningOtherNetOperatingAssets
    [decimal]$nwc = $OpeningNwc
    [decimal]$pvFlows = 0
    [decimal]$prevRevenue = $OpeningRevenueTotal
    [decimal]$prevNopat = 0

    for($i=0; $i -lt 10; $i++) {
        $j = if($PreFade -and $i -ge 5) { 4 } else { $i }
        foreach($s in $Segments) { $seg[$s] = $seg[$s] * ([decimal]1 + (P ([double]$o.Growth[$s][$i]))) }
        [decimal]$productRevenue = $seg.iPhone + $seg.Mac + $seg.iPad + $seg.Wearables
        [decimal]$servicesRevenue = $seg.Services
        [decimal]$revenue = $productRevenue + $servicesRevenue
        [decimal]$productGp = $productRevenue * (P ([double]$o.ProductGm[$j]))
        [decimal]$servicesGp = $servicesRevenue * (P ([double]$o.ServiceGm[$j]))
        [decimal]$grossProfit = $productGp + $servicesGp
        [decimal]$grossMargin = $grossProfit / $revenue
        [decimal]$rnd = $revenue * (P ([double]$o.RandD[$j]))
        [decimal]$sga = $revenue * (P ([double]$o.Sga[$j]))
        [decimal]$operatingIncome = $grossProfit - $rnd - $sga
        [decimal]$interestRate = P ([double]$DebtRatePct[$i])
        [decimal]$interest = $debt * $interestRate
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = if($pretax -gt 0) { $pretax * (P ([double]$o.Tax[$j])) } else { [decimal]0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$nopat = $operatingIncome * ([decimal]1 - (P ([double]$o.Tax[$j])))
        [decimal]$da = $revenue * (P ([double]$o.Da[$j]))
        [decimal]$capex = $revenue * (P ([double]$o.Capex[$j]))
        [decimal]$closingNwc = $revenue * (P ([double]$o.NwcPct[$j]))
        [decimal]$wcInvestment = $closingNwc - $nwc
        [decimal]$otherReinvestment = $revenue * (P ([double]$o.OtherReinv[$j]))
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $NetBorrowingShare * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$ownerMargin = $ownerCash / $revenue
        [decimal]$sbc = $revenue * (P ([double]$o.Sbc[$j]))
        [decimal]$discounted = $ownerCash / $discountFactors[$i]
        $pvFlows += $discounted

        $fixed = $fixed + $capex - $da
        $otherNet = $otherNet + $otherReinvestment
        $nwc = $closingNwc
        $ic = $OperatingCash + $fixed + $otherNet + $nwc
        [decimal]$openingDebtForRow = $debt
        $debt = $debt + $netBorrowing
        [decimal]$operatingEquity = $ic - $debt
        [decimal]$revenueGrowth = ($revenue / $prevRevenue) - [decimal]1
        [decimal]$iphoneServices = $seg.iPhone + $seg.Services

        $rows += [pscustomobject][ordered]@{
            Period=$i+1; EndDate=$ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            iPhone=$seg.iPhone; Mac=$seg.Mac; iPad=$seg.iPad; Wearables=$seg.Wearables; Services=$seg.Services
            Revenue=$revenue; RevenueGrowth=$revenueGrowth; ProductGm=(P ([double]$o.ProductGm[$j])); ServiceGm=(P ([double]$o.ServiceGm[$j])); GrossProfit=$grossProfit; GrossMargin=$grossMargin
            RandD=$rnd; Sga=$sga; OperatingIncome=$operatingIncome; OpeningDebt=$openingDebtForRow; InterestRate=$interestRate; Interest=$interest
            Pretax=$pretax; TaxRate=(P ([double]$o.Tax[$j])); Tax=$tax; NetIncome=$netIncome; Nopat=$nopat; Sbc=$sbc
            Da=$da; Capex=$capex; Nwc=$nwc; WcInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerMargin=$ownerMargin; DiscountFactor=$discountFactors[$i]; DiscountedOwnerCash=$discounted
            FixedAssets=$fixed; OtherNetOperatingAssets=$otherNet; InvestedCapital=$ic; Debt=$debt; OperatingEquity=$operatingEquity
            BaseIndex=$o.BaseIndex[$i]; AccountIndex=$o.AccountIndex[$i]; RegBlocs=$o.RegBlocs[$i]; NewShare=(P ([double]$o.NewShare[$i])); GrowthAttributed=(P ([double]$o.GrowthAttributed[$i]));
            InterfaceCause=$o.InterfaceCause[$i]; CostCause=$o.CostCause[$i]; IphoneServices=$iphoneServices
        }
        $prevRevenue = $revenue
        $prevNopat = $nopat
    }

    $last = $rows[-1]
    # Terminal year keeps P10 operating ratios but grows every segment at g.
    [decimal]$g = $o.TerminalGrowth
    [decimal]$terminalRevenue = $last.Revenue * ([decimal]1 + $g)
    [decimal]$terminalProductRevenue = ($last.iPhone + $last.Mac + $last.iPad + $last.Wearables) * ([decimal]1 + $g)
    [decimal]$terminalServicesRevenue = $last.Services * ([decimal]1 + $g)
    $lastIndex = if($PreFade) { 4 } else { 9 }
    [decimal]$terminalGrossProfit = $terminalProductRevenue*(P ([double]$o.ProductGm[$lastIndex])) + $terminalServicesRevenue*(P ([double]$o.ServiceGm[$lastIndex]))
    [decimal]$terminalOperatingIncome = $terminalGrossProfit - $terminalRevenue*(P ([double]$o.RandD[$lastIndex])) - $terminalRevenue*(P ([double]$o.Sga[$lastIndex]))
    [decimal]$terminalInterest = $last.Debt * (P 5.26)
    [decimal]$terminalPretax = $terminalOperatingIncome - $terminalInterest
    [decimal]$terminalTax = if($terminalPretax -gt 0) { $terminalPretax*(P ([double]$o.Tax[$lastIndex])) } else { [decimal]0 }
    [decimal]$terminalNi = $terminalPretax - $terminalTax
    [decimal]$terminalNopat = $terminalOperatingIncome*([decimal]1-(P ([double]$o.Tax[$lastIndex])))
    [decimal]$terminalDa = $terminalRevenue*(P ([double]$o.Da[$lastIndex]))
    [decimal]$terminalCapex = $terminalRevenue*(P ([double]$o.Capex[$lastIndex]))
    [decimal]$terminalNwc = $terminalRevenue*(P ([double]$o.NwcPct[$lastIndex]))
    [decimal]$terminalWcInvestment = $terminalNwc - $last.Nwc
    # P10 capex has already faded to the stable reinvestment requirement. Terminal
    # capex, D&A, working capital and identified other reinvestment retain P10 ratios.
    [decimal]$terminalOther = $terminalRevenue*(P ([double]$o.OtherReinv[$lastIndex]))
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOther
    [decimal]$terminalBorrowing = $NetBorrowingShare*$terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNi + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOther + $terminalBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($R-$g)
    [decimal]$pvTerminal = $terminalValue / $last.DiscountFactor
    [decimal]$equityValueUnfloored = $pvFlows + $pvTerminal + $NetExcessAssets
    [decimal]$perShareUnfloored = $equityValueUnfloored/$Shares
    [decimal]$perShare = [math]::Max([double]$perShareUnfloored,0)
    [decimal]$reinvestmentRate = if($terminalNopat -ne 0) { $terminalNetInvestment/$terminalNopat } else { [decimal]0 }
    [decimal]$impliedRoc = if($reinvestmentRate -ne 0) { $g/$reinvestmentRate } else { [decimal]0 }
    [decimal]$balanceSheetRoc = if(($terminalNetInvestment -ne 0)) { ($terminalNopat-$last.Nopat)/$terminalNetInvestment } else { [decimal]0 }

    return [pscustomobject]@{
        Outcome=$o; Rows=$rows; PvFlows=$pvFlows; TerminalRevenue=$terminalRevenue; TerminalGrossMargin=$terminalGrossProfit/$terminalRevenue
        TerminalDa=$terminalDa; TerminalCapex=$terminalCapex; TerminalNwc=$terminalNwc; TerminalWcInvestment=$terminalWcInvestment; TerminalOther=$terminalOther
        TerminalNetInvestment=$terminalNetInvestment; TerminalBorrowing=$terminalBorrowing; TerminalNi=$terminalNi; TerminalNopat=$terminalNopat; TerminalOwnerCash=$terminalOwnerCash
        TerminalValue=$terminalValue; PvTerminal=$pvTerminal; EquityValueUnfloored=$equityValueUnfloored; PerShareUnfloored=$perShareUnfloored; PerShare=$perShare
        ReinvestmentRate=$reinvestmentRate; ImpliedRoc=$impliedRoc; BalanceSheetRoc=$balanceSheetRoc
    }
}

function Get-PartitionTests($result) {
    $rows = $result.Rows
    [decimal]$peakIphoneServices = 0
    $tests = @()
    for($i=0; $i -lt $rows.Count; $i++) {
        $x=$rows[$i]
        if($x.IphoneServices -gt $peakIphoneServices) { $peakIphoneServices=$x.IphoneServices }
        [decimal]$isFromPeak=($x.IphoneServices/$peakIphoneServices)-[decimal]1
        $baseDown = if($x.BaseIndex -le 90) {1}else{0}
        $isDown = if($isFromPeak -le (D -0.10)) {1}else{0}
        $accountsDown = if($i -gt 0 -and $x.AccountIndex -lt $rows[$i-1].AccountIndex) {1}else{0}
        $migrationCount=$baseDown+$isDown+$accountsDown
        $o5Condition=if($x.InterfaceCause -eq 1 -and $migrationCount -ge 2){1}else{0}
        $regEconomic=if($x.ServiceGm -lt (P 70) -or $x.OwnerMargin -lt (P 18)){1}else{0}
        $o3Condition=if($x.RegBlocs -ge 2 -and $regEconomic -eq 1){1}else{0}
        $o4Condition=if($x.BaseIndex -ge 100 -and $x.GrossMargin -le (P 43) -and $x.OwnerMargin -le (P 16) -and $x.CostCause -eq 1){1}else{0}
        $renewalMaterial=if($x.NewShare -ge (P 5) -or $x.GrowthAttributed -ge (P 20)){1}else{0}
        $o1Condition=if($renewalMaterial -eq 1 -and $x.BaseIndex -gt 100 -and $x.AccountIndex -gt 100 -and $x.OwnerMargin -ge (P 21)){1}else{0}
        $tests += [pscustomobject]@{Period=$x.Period;EndDate=$x.EndDate;BaseIndex=$x.BaseIndex;AccountIndex=$x.AccountIndex;IphoneServicesFromPeak=$isFromPeak;MigrationCount=$migrationCount;RegBlocs=$x.RegBlocs;ServiceGm=$x.ServiceGm;GrossMargin=$x.GrossMargin;OwnerMargin=$x.OwnerMargin;NewShare=$x.NewShare;GrowthAttributed=$x.GrowthAttributed;O5=$o5Condition;O3=$o3Condition;O4=$o4Condition;O1=$o1Condition}
    }
    return ,$tests
}

$Results = @{}
$ZeroBorrowResults = @{}
$PreFadeResults = @{}
foreach($o in $Outcomes) {
    $Results[$o.Id] = Invoke-Outcome $o $L
    $ZeroBorrowResults[$o.Id] = Invoke-Outcome $o ([decimal]0)
    $PreFadeResults[$o.Id] = Invoke-Outcome $o $L -PreFade
}

# O6 is an event/recovery path rather than a going-concern DCF.
$O6 = [pscustomobject]@{Id='O6';Name='Solvency failure';Probability=(D 0.005);PerShare=(D 0);UnflooredPerShare=(D 0);EventPeriod=3}

Write-Output ('RATE treasury={0:P4} erp={1:P4} r={2:P4}' -f $Treasury10Y,$ImpliedErp,$R)
Write-Output ('CAPITAL opening_debt={0:N3} opening_invested_capital={1:N3} L={2:P6} net_excess_assets={3:N3}' -f $OpeningDebt,$OpeningInvestedCapital,$L,$NetExcessAssets)
Write-Output ('OPENING_BS cash={0:N3} nwc={1:N3} fixed_intangible={2:N3} other_net={3:N3} total_ic={4:N3}' -f $OperatingCash,$OpeningNwc,$OpeningFixedAndIntangible,$OpeningOtherNetOperatingAssets,$OpeningInvestedCapital)

[decimal]$weighted=0
foreach($o in $Outcomes) {
    $r0=$Results[$o.Id]; $z=$ZeroBorrowResults[$o.Id]; $pf=$PreFadeResults[$o.Id]
    $weighted += $o.Probability*$r0.PerShare
    Write-Output ('SUMMARY {0} p={1:P2} ps={2:N4} zero_borrow_ps={3:N4} prefade_ps={4:N4} pv_flows={5:N3} pv_tv={6:N3} term_rr={7:P4} term_roc={8:P4} bs_roc={9:P4}' -f $o.Id,$o.Probability,$r0.PerShare,$z.PerShare,$pf.PerShare,$r0.PvFlows,$r0.PvTerminal,$r0.ReinvestmentRate,$r0.ImpliedRoc,$r0.BalanceSheetRoc)
    $r0.Rows | ForEach-Object {
        Write-Output ('ROW {0} {1} {2} rev={3:N3} growth={4:P3} gm={5:P3} opinc={6:N3} interest={7:N3} ni={8:N3} da={9:N3} capex={10:N3} wc={11:N3} other={12:N3} nb={13:N3} ocf={14:N3} ocm={15:P3} ic={16:N3} debt={17:N3}' -f $o.Id,$_.Period,$_.EndDate,$_.Revenue,$_.RevenueGrowth,$_.GrossMargin,$_.OperatingIncome,$_.Interest,$_.NetIncome,$_.Da,$_.Capex,$_.WcInvestment,$_.OtherReinvestment,$_.NetBorrowing,$_.OwnerCash,$_.OwnerMargin,$_.InvestedCapital,$_.Debt)
        Write-Output ('SEG {0} {1} iphone={2:N3} mac={3:N3} ipad={4:N3} wear={5:N3} services={6:N3} product_gm={7:P3} service_gm={8:P3} rnd={9:N3} sga={10:N3} pretax={11:N3} tax_rate={12:P2} tax={13:N3} sbc={14:N3}' -f $o.Id,$_.Period,$_.iPhone,$_.Mac,$_.iPad,$_.Wearables,$_.Services,$_.ProductGm,$_.ServiceGm,$_.RandD,$_.Sga,$_.Pretax,$_.TaxRate,$_.Tax,$_.Sbc)
        Write-Output ('BS {0} {1} nwc={2:N3} fixed={3:N3} other_net={4:N3} ic={5:N3} opening_debt={6:N3} close_debt={7:N3} op_equity={8:N3} debt_rate={9:P3} df={10:N6} pv_ocf={11:N3}' -f $o.Id,$_.Period,$_.Nwc,$_.FixedAssets,$_.OtherNetOperatingAssets,$_.InvestedCapital,$_.OpeningDebt,$_.Debt,$_.OperatingEquity,$_.InterestRate,$_.DiscountFactor,$_.DiscountedOwnerCash)
    }
    $tests=Get-PartitionTests $r0
    $tests | ForEach-Object {
        Write-Output ('TEST {0} {1} {2} base={3} acct={4} is_peak={5:P2} migration={6} blocs={7} sgm={8:P2} gm={9:P2} ocm={10:P2} new={11:P2} attrib={12:P2} pass_O5={13} pass_O3={14} pass_O4={15} pass_O1={16}' -f $o.Id,$_.Period,$_.EndDate,$_.BaseIndex,$_.AccountIndex,$_.IphoneServicesFromPeak,$_.MigrationCount,$_.RegBlocs,$_.ServiceGm,$_.GrossMargin,$_.OwnerMargin,$_.NewShare,$_.GrowthAttributed,$_.O5,$_.O3,$_.O4,$_.O1)
    }
    Write-Output ('TERMINAL {0} revenue={1:N3} gm={2:P3} ni={3:N3} da={4:N3} capex={5:N3} wc_inv={6:N3} other={7:N3} net_inv={8:N3} borrowing={9:N3} owner_cash={10:N3} tv={11:N3}' -f $o.Id,$r0.TerminalRevenue,$r0.TerminalGrossMargin,$r0.TerminalNi,$r0.TerminalDa,$r0.TerminalCapex,$r0.TerminalWcInvestment,$r0.TerminalOther,$r0.TerminalNetInvestment,$r0.TerminalBorrowing,$r0.TerminalOwnerCash,$r0.TerminalValue)
}
$weighted += $O6.Probability*$O6.PerShare
Write-Output ('SUMMARY O6 p={0:P2} ps={1:N4} event_period={2}' -f $O6.Probability,$O6.PerShare,$O6.EventPeriod)
Write-Output ('WEIGHTED per_share={0:N4} probability_sum={1:N12}' -f $weighted,(($Outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum+$O6.Probability))

# Rate sensitivities recompute only discounting and terminal denominator; forecast cash flows stay fixed.
[decimal]$RateDown=$R-(P 1)
[decimal]$RateUp=$R+(P 1)
foreach($rate in @($RateDown,$R,$RateUp)) {
    [decimal]$w=0
    $rateParts=@()
    foreach($o in $Outcomes) {
        $res=$Results[$o.Id]
        $dfs=Get-DiscountFactors $rate
        [decimal]$pv=0
        for($i=0;$i -lt 10;$i++){$pv += $res.Rows[$i].OwnerCash/$dfs[$i]}
        [decimal]$pvTv=($res.TerminalOwnerCash/($rate-$o.TerminalGrowth))/$dfs[9]
        [decimal]$ps=($pv+$pvTv+$NetExcessAssets)/$Shares
        if($ps -lt 0){$ps=0}
        $w += $o.Probability*$ps
        $rateParts += ('{0}={1:N4}' -f $o.Id,$ps)
    }
    Write-Output ('RATE_SENS rate={0:P3} {1} O6=0.0000 weighted_ps={2:N4}' -f $rate,($rateParts -join ' '),$w)
}
