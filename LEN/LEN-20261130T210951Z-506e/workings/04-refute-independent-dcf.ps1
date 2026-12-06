$ErrorActionPreference = 'Stop'

# Report figures in USD millions unless specified. The historical inputs were transcribed
# from Lennar's FY2025 10-K and August 2026 10-Q. The outcome drivers below carry over
# only the model's stated inputs. This script does not run its valuation or read its outputs.
$historical = [ordered]@{
    Revenue=@(34186.934,22605.467,24819.325)
    Costs=@(31519.110,21531.156,22795.426)
    Pretax=@(2813.863,1102.719,2130.822)
    NetIncome=@(2108.300,826.977,1610.344)
    CommonIncome=@(2078.179,818.031,1587.942)
    DA=@(134.310,104.610,99.326)
    Capex=@(188.629,40.829,103.424)
    SBC=@(163.494,117.907,138.363)
    OCF=@(216.812,-822.184,-1542.675)
    ReceivableCF=@(66.764,333.172,-10.286)
    InventoryCF=@(-150.921,-1738.751,-1314.933)
    DepositsCF=@(-1549.664,-794.939,-1248.390)
    OtherAssetsCF=@(-186.071,-103.469,-209.892)
    LoanCF=@(123.733,392.267,240.394)
    PayableCF=@(-690.751,-371.236,-978.048)
    Acquisition=@(254.492,0,254.492)
    Contributions=@(253.713,87.871,203.010)
    Distributions=@(281.536,182.632,235.593)
    Securities=@(3.456,6.218,3.456)
    Writeoffs=@(246.220,223.922,146.893)
    TechnologyMarks=@(130.166,-61.749,7.280)
    HomeRevenue=@(32097.245,21601.549,23242.401)
    HomeCosts=@(26423.605,18246.493,19070.239)
    HomeCount=@(82583,58222,59549)
    OrderCount=@(83978,61143,63960)
}
$wcFields=@('ReceivableCF','InventoryCF','DepositsCF','OtherAssetsCF','LoanCF','PayableCF')
$survey=[decimal]0.0493
$payoutERP=[decimal]0.0441
$shareMillions=([decimal]207876222+[decimal]30024017)/1000000
$b=[ordered]@{
    Assets=[decimal]33378.225; Cash=[decimal]1426.451; Restricted=[decimal]72.439
    Receivables=[decimal]1269.138; HomesLand=[decimal]13149.578; Deposit=[decimal]7331.592
    Ventures=[decimal]2323.271; Loans=[decimal]1776.305; HTM=[decimal]124.407
    Listed=[decimal]58.693; Private=[decimal]72.657; AFS=[decimal]38.804
    Goodwill=[decimal]3632.058; MiscAssets=[decimal]2102.832
    HomeDebt=[decimal]4297.251; Warehouse=[decimal]1584.448; LandFunding=[decimal]1250.439
    Payables=[decimal]4549.667; Equity=[decimal]21558.959; Minority=[decimal]137.461
}
$bound=[ordered]@{
    Cash=[decimal]29.6; WorkInProcess=[decimal]16.4; Land=[decimal]258.9
    NotOwned=[decimal]951.6; Deposit=[decimal]108.5; JV=[decimal]0.3
    Multifamily=[decimal]23.9; AllLiabilities=[decimal]920.8; NonrecourseDebt=[decimal]6.9
}
$q4=[ordered]@{
    Homes=[decimal]22500; ASP=[decimal]375; Gm=[decimal]0.1575; Selling=[decimal]0.0885
    HbOther=[decimal]10; FsProfit=[decimal]92.5; MfProfit=[decimal]-25
    OtherProfit=[decimal]-20; Corp=[decimal]177; NCI=[decimal]3
    FsSalesPerHome=[decimal]11.5; MfSales=[decimal]42; OtherSales=[decimal]15
    InventoryRelease=[decimal]450; DepositRelease=[decimal]150; NetJVSpend=[decimal]30
    DA=[decimal]34; Capex=[decimal]45; NetNotes=[decimal]594.5; NoteFace=[decimal]600
    TermDraw=[decimal]40; DividendPerShare=[decimal]0.50
}
$reserve=[decimal]1200
$vantageR=[decimal]0.12
$modelTax=[decimal]0.255
$federal=[decimal]0.21
$nolLimit=[decimal]0.80
$allowed=[decimal[]]@(5,5,5,5,0,0,0,0,0,0)
$pre=6
$unconsolidatedHomes9m=[decimal]208
$oldRegionalVolume=[decimal[]]@(13928,13729,17294,13260,11)
$oldRegionalPrice=[decimal[]]@(374,361,231,573,642)
$consolidatedRegional=[decimal[]]@(5049.380,4951.404,3995.511,7598.189,7.065)
$resetMix=[decimal[]]@(1.04,1.04,0.96,0.97,1.00)

# Historical peer benchmark and Lennar ROIC inputs, FY2023--FY2025 and Horton FY2025--FY2026.
$lennarCapitalBase=@(
    [decimal[]]@(26701.966,2816.482,6474.497,176.198),
    [decimal[]]@(28021.225,2258.283,4909.664,204.777),
    [decimal[]]@(22140.609,4084.686,3756.305,232.372)
)
$peerData=@(
    [decimal[]]@(24742.2,5965.5,1408.3,2985.4,3620.9),
    [decimal[]]@(23714.2,6053.9,1372,2060.4,2937.4)
)

$firstYear = @{
    A = @{ Homes=[decimal[]]@(17300,20100,20600,23000); Price=[decimal[]]@(366,370,374,376.47) }
    B = @{ Homes=[decimal[]]@(16500,19500,20000,22500); Price=[decimal[]]@(357,361,367,372.56) }
    C = @{ Homes=[decimal[]]@(15800,17700,18400,20600); Price=[decimal[]]@(354,357,361,366.29) }
}

# Array positions correspond to fiscal years 2027 through 2036.
$outcomes = [ordered]@{
    A = @{
        Name='Land Advantage'; Probability=[decimal]0.30; Growth=[decimal]0.03; Interest=[decimal]0.054; Durable=$true
        Homes=@(0,84500,88000,91000,93500,95800,98000,100000,101900,103900)
        Price=@(0,379,388,398,407,416,425,434,443,452)
        GrossPct=@(16.8,18.2,19.6,20.8,21.4,21.6,21.5,21.3,21.1,21.0)
        SgaPct=@(9.1,8.8,8.5,8.3,8.1,8.0,8.0,8.0,8.0,8.0)
        CorporatePct=@(1.92,1.86,1.80,1.76,1.72,1.70,1.70,1.70,1.70,1.70)
        LoanPct=@(67,67.5,68,68,68,68,68,68,68,68)
        FinanceMarginPct=@(36,37,38,39,40,40,40,40,40,40)
        MultiSales=@(185,194,204,214,224,231,237,243,249,255)
        MultiMarginPct=@(-12,-6,0,4,6,7,7,7,7,7)
        OtherSales=@(84,86,88,90,92,94,96,98,100,102)
        OtherProfit=@(-65,-55,-45,-35,-25,-22,-20,-18,-16,-14)
        InventoryPct=@(38,37,36,35,34,33,32.8,32.6,32.3,32.0)
        DepositPct=@(23.5,22.6,21.6,20.5,19.5,18.7,18.2,17.7,17.3,17.0)
        TradePct=@(-10.5,-10.5,-10.5,-10.5,-10.5,-10.5,-10.5,-10.5,-10.5,-10.5)
        CapexPct=@(0.50,0.53,0.54,0.53,0.50,0.48,0.46,0.44,0.43,0.42)
        DAPct=@(0.44,0.44,0.44,0.44,0.44,0.44,0.43,0.43,0.42,0.42)
        OtherInvestment=@(50,55,60,65,70,75,80,85,90,95)
        Transition=@(0,0,0,0,0,0,0,0,0,0)
    }
    B = @{
        Name='Competitive Continuity'; Probability=[decimal]0.55; Growth=[decimal]0.03; Interest=[decimal]0.0565; Durable=$false
        Homes=@(0,79500,81300,83300,85000,86600,88200,89800,91500,93200)
        Price=@(0,371,380,389,398,407,416,425,434,443)
        GrossPct=@(16.0,16.6,17.4,18.1,18.5,18.8,18.9,19.0,19.0,19.0)
        SgaPct=@(9.4,9.3,9.2,9.05,8.95,8.85,8.8,8.8,8.8,8.8)
        CorporatePct=@(1.94,1.92,1.90,1.87,1.85,1.84,1.84,1.84,1.84,1.84)
        LoanPct=@(66.5,66.5,66.5,66.5,66.5,66.5,66.5,66.5,66.5,66.5)
        FinanceMarginPct=@(35,35,36,36,37,37,37,37,37,37)
        MultiSales=@(165,168,172,177,182,187,192,197,202,208)
        MultiMarginPct=@(-18,-12,-6,-2,1,3,4,4,4,4)
        OtherSales=@(80,82,84,86,88,90,92,94,96,98)
        OtherProfit=@(-70,-60,-50,-43,-36,-32,-30,-28,-26,-25)
        InventoryPct=@(39.0,38.7,38.2,37.7,37.2,36.7,36.3,36.0,35.7,35.5)
        DepositPct=@(24.7,24.6,24.4,24.1,23.8,23.5,23.2,22.9,22.7,22.5)
        TradePct=@(-10.5,-10.5,-10.5,-10.5,-10.5,-10.5,-10.5,-10.5,-10.5,-10.5)
        CapexPct=@(0.48,0.50,0.50,0.49,0.48,0.47,0.46,0.45,0.45,0.45)
        DAPct=@(0.44,0.44,0.44,0.44,0.44,0.44,0.44,0.44,0.44,0.44)
        OtherInvestment=@(35,40,45,50,55,60,63,65,67,70)
        Transition=@(0,0,0,0,0,0,0,0,0,0)
    }
    C = @{
        Name='Land Network Reset'; Probability=[decimal]0.10; Growth=[decimal]0.025; Interest=[decimal]0.065; Durable=$false
        Homes=@(0,70000,71800,74500,77000,79000,80600,82200,83800,85400)
        Price=@(0,362,370,379,388,397,406,415,424,433)
        GrossPct=@(14.1,13.7,14.8,16.1,17.0,17.6,18.0,18.2,18.3,18.4)
        SgaPct=@(10.0,10.3,10.0,9.7,9.5,9.4,9.3,9.25,9.2,9.2)
        CorporatePct=@(2.12,2.22,2.14,2.04,1.98,1.94,1.91,1.90,1.90,1.90)
        LoanPct=@(63,63,64,64.5,65,65.5,66,66,66,66)
        FinanceMarginPct=@(31,30,31,32,33,34,35,35,35,35)
        MultiSales=@(150,146,148,152,156,160,165,170,175,180)
        MultiMarginPct=@(-25,-20,-12,-6,0,2,3,3,3,3)
        OtherSales=@(74,73,74,76,78,80,82,84,86,88)
        OtherProfit=@(-78,-72,-64,-55,-48,-42,-36,-33,-30,-28)
        InventoryPct=@(45.5,46.5,46.0,45.3,44.5,43.7,43.0,42.2,41.5,41.0)
        DepositPct=@(27.0,27.4,26.7,26.0,25.4,24.8,24.4,24.0,23.7,23.5)
        TradePct=@(-9.5,-9.3,-9.5,-9.7,-9.8,-10,-10,-10,-10,-10)
        CapexPct=@(0.65,0.68,0.67,0.64,0.61,0.58,0.55,0.52,0.50,0.48)
        DAPct=@(0.44,0.44,0.45,0.46,0.46,0.46,0.46,0.46,0.45,0.45)
        OtherInvestment=@(100,120,110,95,85,80,75,72,70,70)
        Transition=@(120,160,100,55,25,0,0,0,0,0)
    }
}

$distress = @{
    Probability=[decimal]0.05; Period=2; CashLeft=[decimal]850
    Receivable=[decimal]0.80; Inventory=[decimal]0.52; Deposit=[decimal]0.15; JV=[decimal]0.35
    Loan=[decimal]0.93; Listed=[decimal]0.90; Unlisted=[decimal]0.20; AFS=[decimal]0.70
    Other=[decimal]0.35; OldDebtCosts=[decimal]10.1; PriorityCosts=[decimal]850
}

function Sum-Exact($values) {
    $sumValue=[decimal]0
    foreach($value in $values) { $sumValue += [decimal]$value }
    $sumValue
}
function Floor-Zero([decimal]$x) { if($x -gt 0) { $x } else { [decimal]0 } }
function Assert-Tie([decimal]$left,[decimal]$right,[string]$label) {
    if([math]::Abs($left-$right) -gt [decimal]0.000001) { throw "$label $left $right" }
}
Assert-Tie ([decimal]100 / ([decimal]1.1 * [decimal]1.1)) ([decimal]82.64462809917355371900826446) 'Decimal test'
$rate=$survey+$payoutERP
$tt=[ordered]@{}
foreach($series in $historical.GetEnumerator()) {
    $tt[$series.Key]=[decimal]$series.Value[0]+[decimal]$series.Value[1]-[decimal]$series.Value[2]
}
$tt.Operating=$tt.Revenue-$tt.Costs
$tt.WC=-(Sum-Exact ($wcFields | ForEach-Object {$tt[$_]}))
$tt.WcNoLoans=$tt.WC+$tt.LoanCF
$tt.GrossPct=100*($tt.HomeRevenue-$tt.HomeCosts)/$tt.HomeRevenue
$tt.NormPretax=$tt.Pretax+[decimal]156.076-$tt.TechnologyMarks-[decimal]39.2
$tt.Q4PriorWcRelease=Sum-Exact ($wcFields | ForEach-Object {
    if($_ -ne 'LoanCF') {[decimal]$historical[$_][0]-[decimal]$historical[$_][2]}
})
$prob=$distress.Probability+(Sum-Exact ($outcomes.Values | ForEach-Object {$_.Probability}))
Assert-Tie $prob 1 'Probability total'
Assert-Tie ($b.Cash+$b.Restricted+$b.Receivables+$b.HomesLand+$b.Deposit+$b.Ventures+$b.Loans+$b.HTM+$b.Listed+$b.Private+$b.AFS+$b.Goodwill+$b.MiscAssets) $b.Assets 'Original assets'
Assert-Tie ($b.HomeDebt+$b.Warehouse+$b.LandFunding+$b.Payables+$b.Equity+$b.Minority) $b.Assets 'Original liabilities and equity'

function Get-Opening([int]$revision) {
    $factor=[decimal]1
    if($revision -ge 1) {
        $allHomes=[decimal]$historical.HomeCount[1]
        $factor=($allHomes-$unconsolidatedHomes9m)/$allHomes
    }
    $matched=[decimal]0
    if($revision -ge 2) {$matched=$bound.NonrecourseDebt}
    $ringfencedCash=[decimal]0
    if($revision -ge 4) {$ringfencedCash=$bound.Cash}
    $inventory=$b.HomesLand-$b.LandFunding-$q4.InventoryRelease-$matched
    $deposits=$b.Deposit-$q4.DepositRelease
    $trade=$b.Receivables-$b.Payables
    $netLoans=$b.Loans+$b.HTM-$b.Warehouse
    $venture=$b.Ventures+$q4.NetJVSpend
    $misc=$b.MiscAssets+$b.Private+$b.AFS+$q4.Capex-$q4.DA
    $qHome=$q4.Homes*$factor*$q4.ASP/1000
    $qPretax=$qHome*($q4.Gm-$q4.Selling)+$q4.HbOther+$q4.FsProfit+$q4.MfProfit+$q4.OtherProfit-$q4.Corp-$q4.Homes/1000
    $qNI=$qPretax*(1-$modelTax)-$q4.NCI
    $qNetInvest=$q4.Capex-$q4.DA-$q4.InventoryRelease-$q4.DepositRelease+$q4.NetJVSpend
    $qOwner=$qNI-$qNetInvest
    $cashOnDate=$b.Cash+$qOwner+$q4.NetNotes+$q4.TermDraw-$q4.DividendPerShare*$shareMillions
    $cashExcess=$cashOnDate-$reserve-$ringfencedCash+$b.Listed
    $capitalAug=$b.HomeDebt-$matched+$b.Equity+$b.Minority-($b.Cash-$reserve-$ringfencedCash+$b.Listed)
    $debtOnDate=$b.HomeDebt-$matched+$q4.NetNotes+$q4.TermDraw
    $onDateEquity=$b.Equity+$qNI-$q4.DividendPerShare*$shareMillions-$cashExcess
    $wc=$inventory+$deposits+$trade+$netLoans
    $capital=$wc+$venture+$misc+$b.Goodwill+$reserve+$b.Restricted+$ringfencedCash
    Assert-Tie $capital ($debtOnDate+$onDateEquity+$b.Minority) 'Opening capital'
    $qSales=$qHome*[decimal]1.0034+($q4.Homes*$q4.FsSalesPerHome/1000)+$q4.MfSales+$q4.OtherSales
    $fiscal26Revenue=[decimal]$historical.Revenue[1]+$qSales
    $fiscal26ASP=($qHome+[decimal]$historical.HomeRevenue[1])*1000/
        ([decimal]$historical.HomeCount[1]+$q4.Homes-$unconsolidatedHomes9m*([int]($revision -ge 1))-$q4.Homes*(1-$factor))
    [pscustomobject]@{
        Consolidation=$factor; Matched=$matched; RingfencedCash=$ringfencedCash; Debt=$debtOnDate; Common=$onDateEquity
        L=($b.HomeDebt-$matched)/$capitalAug; AugustCapital=$capitalAug; WC=$wc; Venture=$venture; Misc=$misc
        Cash=$cashOnDate; Extra=$cashExcess; Capital=$capital; Q4Home=$qHome; Q4Income=$qNI; Q4Owner=$qOwner
        FY26Sales=$fiscal26Revenue; FY26ASP=$fiscal26ASP
    }
}

function Rebuild([string]$id,[int]$revision,[decimal]$discount,[string]$variant) {
    $p=Get-Opening $revision
    $s=$outcomes[$id]
    $cashFlows=[System.Collections.Generic.List[object]]::new()
    $incomeNol=[decimal]0
    $wcPrior=$p.WC
    $bookCommon=$p.Common
    $grossDebt=$p.Debt
    $ven=$p.Venture
    $misc=$p.Misc
    $priorRevenue=$p.FY26Sales
    $pv=[decimal]0
    $df=[decimal]1
    $annualDiscount=[decimal]1/(1+$discount)
    $lastMargin=[decimal]0
    for($n=1;$n -le 10;$n++) {
        $index=$n-1
        $units=[decimal]$s.Homes[$index]
        $price=[decimal]$s.Price[$index]
        if($n -eq 1) {
            $units=Sum-Exact $firstYear[$id].Homes
            $dollarUnits=for($q=0;$q -lt 4;$q++) {$firstYear[$id].Homes[$q]*$firstYear[$id].Price[$q]}
            $price=(Sum-Exact $dollarUnits)/$units
        }
        $sales=$units*$price/1000*$p.Consolidation
        $loanScale=([decimal]1+$price/750-[decimal]0.5)
        $fs=$units/1000*([decimal]$s.LoanPct[$index]/100)*[decimal]17.3*$loanScale
        $hbRevenue=$sales*[decimal]1.0034
        $revenue=$hbRevenue+$fs+[decimal]$s.MultiSales[$index]+[decimal]$s.OtherSales[$index]
        $regionWeights=for($geo=0;$geo -lt $oldRegionalVolume.Count;$geo++) {
            $w=$oldRegionalVolume[$geo]*$oldRegionalPrice[$geo]
            if($revision -ge 1) {$w=$consolidatedRegional[$geo]}
            if($id -eq 'C' -and $n -le $pre) {
                $w=$w*(1+($resetMix[$geo]-1)*($pre-$index)/$pre)
            }
            $w
        }
        $regionSum=Sum-Exact $regionWeights
        $regionRevs=foreach($w in $regionWeights) {$hbRevenue*$w/$regionSum}
        Assert-Tie (Sum-Exact $regionRevs) $hbRevenue "Regional revenue $id $n"

        $marginRate=([decimal]$s.GrossPct[$index]-[decimal]$s.SgaPct[$index])/100+[decimal]0.0005
        $fundingCost=$p.Matched*$s.Interest
        $contribution=$sales*$marginRate+$fs*([decimal]$s.FinanceMarginPct[$index]/100)+
            [decimal]$s.MultiSales[$index]*[decimal]$s.MultiMarginPct[$index]/100+[decimal]$s.OtherProfit[$index]
        # Gross, selling and corporate lines are on a net-of-SBC basis.
        $sbc=$revenue*[decimal]0.0045
        $ebitBeforeSbc=$contribution-$units/1000-$revenue*[decimal]$s.CorporatePct[$index]/100-
            [decimal]$s.Transition[$index]+$sbc-$fundingCost
        $ebit=$ebitBeforeSbc-$sbc
        if($n -eq $pre) {$lastMargin=$ebit/$revenue}

        $workingIndex=$index
        if($variant -eq 'Hold' -and $n -gt $pre) {
            $workingIndex=$pre-1
            $ebit=$revenue*$lastMargin
        }
        $pretax=$ebit-$grossDebt*$s.Interest
        $deduction=[decimal]0
        if($pretax -lt 0) {$incomeNol-=$pretax}
        else {
            $federalRoom=Floor-Zero ($pretax*$nolLimit-$allowed[$index]/$federal)
            if($incomeNol -lt $federalRoom) {$deduction=$incomeNol} else {$deduction=$federalRoom}
            $incomeNol-=$deduction
        }
        $tax=Floor-Zero ($pretax*$modelTax-$allowed[$index]-$deduction*$federal)
        $minorityIncome=$fs*[decimal]0.009
        $income=$pretax-$tax-$minorityIncome
        $wc=$sales*([decimal]$s.InventoryPct[$workingIndex]+[decimal]$s.DepositPct[$workingIndex]+
            [decimal]$s.TradePct[$workingIndex])/100+$fs*[decimal]0.32-$p.Matched
        $other=[decimal]$s.OtherInvestment[$index]
        $capex=$revenue*[decimal]$s.CapexPct[$workingIndex]/100
        $da=$revenue*[decimal]$s.DAPct[$workingIndex]/100
        $net=$wc-$wcPrior+$capex-$da+$other
        $incDebt=$p.L*$net
        if($variant -eq 'NoBorrow') {$incDebt=[decimal]0}
        $owner=$income+$da-$capex-($wc-$wcPrior)-$other+$incDebt
        $grossDebt+=$incDebt
        $bookCommon+=$income-$owner
        $ven+=$other
        $misc+=$capex-$da
        $capital=$wc+$ven+$misc+$b.Goodwill+$reserve+$b.Restricted+$p.RingfencedCash
        Assert-Tie $capital ($grossDebt+$bookCommon+$b.Minority) "Capital reconciliation $id $n"
        $df*=$annualDiscount
        $pv+=$df*$owner

        $cashFlows.Add([pscustomobject]@{
            Period=$n; Units=$units; Price=$price; Revenue=$revenue; Sales=$sales; EBIT=$ebit
            Margin=$ebit/$revenue; Growth=$revenue/$priorRevenue-1; Earnings=$income
            NWC=$wc; NetInvestment=$net; DebtChange=$incDebt; Owner=$owner; Capital=$capital; Debt=$grossDebt
            Eq=$bookCommon; PVFactor=$df
        })
        $wcPrior=$wc
        $priorRevenue=$revenue
    }
    $last=$cashFlows[9]
    $g=[decimal]$s.Growth
    $ret=$discount
    if($s.Durable) {$ret=$vantageR}
    $grownProfit=$last.EBIT*(1+$g)
    $nopat=$grownProfit*(1-$modelTax)
    $reinvest=$nopat*$g/$ret
    $terminalIncome=($grownProfit-$grossDebt*$s.Interest)*(1-$modelTax)-$minorityIncome*(1+$g)
    $freshDebt=$p.L*$reinvest
    if($variant -eq 'NoBorrow') {$freshDebt=[decimal]0}
    $owner11=$terminalIncome-$reinvest+$freshDebt
    $terminal=$owner11/($discount-$g)
    $raw=($pv+$terminal*$df+$p.Extra)/$shareMillions
    [pscustomobject]@{
        Id=$id; Price=(Floor-Zero $raw); Raw=$raw; P10=$pv; PVTV=$terminal*$df; Terminal=$terminal
        NOPAT11=$nopat; Inv11=$reinvest; NI11=$terminalIncome; Borrow11=$freshDebt; CF11=$owner11; P10Margin=$last.Margin
        Rows=$cashFlows
    }
}

function Rebuild-Recovery([int]$revision,[decimal]$discount) {
    $recovered=$distress.CashLeft+$b.Restricted+
        $b.Receivables*$distress.Receivable+($b.HomesLand-$q4.InventoryRelease)*$distress.Inventory+
        ($b.Deposit-$q4.DepositRelease)*$distress.Deposit+($b.Ventures+$q4.NetJVSpend)*$distress.JV+
        ($b.Loans+$b.HTM)*$distress.Loan+$b.Listed*$distress.Listed+$b.Private*$distress.Unlisted+
        $b.AFS*$distress.AFS+($b.MiscAssets+$q4.Capex-$q4.DA)*$distress.Other
    $claims=$b.HomeDebt+$q4.NoteFace+$q4.TermDraw+$distress.OldDebtCosts+$b.Warehouse+$b.LandFunding+$b.Payables+$distress.PriorityCosts
    $vie=$bound.Cash+($bound.WorkInProcess+$bound.Land+$bound.NotOwned)*$distress.Inventory+
        $bound.Deposit*$distress.Deposit+$bound.JV*$distress.JV+$bound.Multifamily*$distress.Other
    $residual=$recovered-$claims
    $outsideProceeds=$recovered
    $outsideClaims=$claims
    if($revision -ge 3){
        $outsideProceeds=$recovered-$vie
        $outsideClaims=$claims-$bound.AllLiabilities
        $residual=$outsideProceeds-$outsideClaims+(Floor-Zero ($vie-$bound.AllLiabilities))
        if($residual -gt 0) {$residual=$residual*$b.Equity/($b.Equity+$b.Minority)}
    }
    $df=[decimal]1
    $annualDiscount=[decimal]1/(1+$discount)
    for($n=0;$n -lt $distress.Period;$n++){$df*=$annualDiscount}
    $unfloored=$residual*$df/$shareMillions
    [pscustomobject]@{
        Id='D'; Price=(Floor-Zero $unfloored); Raw=$unfloored; Recovery=$recovered; Claims=$claims
        VieRecovery=$vie; VieClaims=$bound.AllLiabilities; OutsideProceeds=$outsideProceeds
        OutsideClaims=$outsideClaims; Residual=$residual
    }
}

'Trailing re-derivation'
[pscustomobject]$tt | Format-List
$histCaps=foreach($year in $lennarCapitalBase) {$year[0]+$year[1]-($year[2]-$reserve)-$year[3]}
$lennar24=([decimal]4769.763+[decimal]161.221)*(1-[decimal]0.2364)/(($histCaps[0]+$histCaps[1])/2)
$lennar25=([decimal]2667.824+[decimal]160.944)*(1-[decimal]0.2535)/(($histCaps[1]+$histCaps[2])/2)
$peerRates=foreach($year in $peerData){$year[4]/($year[0]+$year[1]-$year[2]-($year[3]-$reserve))}
[pscustomobject]@{Lennar24=$lennar24; Lennar25=$lennar25; Horton25=$peerRates[0]; Horton26=$peerRates[1]}|Format-List

'Opening bridge, before and corrected'
Get-Opening 0 | Format-List
Get-Opening 4 | Format-List
$baseline=@{}
$lastWeighted=[decimal]0
for($revision=0;$revision -le 4;$revision++){
    $weighted=[decimal]0
    foreach($id in @('A','B','C','D')){
        $check=if($id -eq 'D'){Rebuild-Recovery $revision $rate}else{Rebuild $id $revision $rate 'Base'}
        $odds=if($id -eq 'D'){$distress.Probability}else{$outcomes[$id].Probability}
        $weighted+=$check.Price*$odds
        'Revision {0} {1} Value {2:F8} Raw {3:F8}' -f $revision,$id,$check.Price,$check.Raw
        if($revision -eq 0){$baseline[$id]=$check}
    }
    'Weighted {0:F8} Delta {1:F8}' -f $weighted,($weighted-$lastWeighted)
    $lastWeighted=$weighted
}
'Original sensitivities'
foreach($id in @('A','B','C')){
    $oldDown=Rebuild $id 0 ($rate-[decimal]0.01) 'Base'
    $oldUp=Rebuild $id 0 ($rate+[decimal]0.01) 'Base'
    $oldNone=Rebuild $id 0 $rate 'NoBorrow'
    $oldFreeze=Rebuild $id 0 $rate 'Hold'
    '{0} Sens {1:F8} {2:F8} {3:F8} {4:F8}' -f $id,$oldDown.Price,$oldUp.Price,$oldNone.Price,$oldFreeze.Price
}
if(($outcomes.A.Probability+$outcomes.B.Probability+$outcomes.C.Probability+$distress.Probability) -ne [decimal]1){
    throw 'Scenario probabilities do not sum to 1.'
}

'Corrected checks'
foreach($id in @('A','B','C','D')){
    if($id -eq 'D'){
        $main=Rebuild-Recovery 4 $rate
        $down=Rebuild-Recovery 4 ($rate-[decimal]0.01)
        $up=Rebuild-Recovery 4 ($rate+[decimal]0.01)
        $none=$main
        $freeze=$main
        $main|Format-List
    } else {
        $main=Rebuild $id 4 $rate 'Base'
        $down=Rebuild $id 4 ($rate-[decimal]0.01) 'Base'
        $up=Rebuild $id 4 ($rate+[decimal]0.01) 'Base'
        $none=Rebuild $id 4 $rate 'NoBorrow'
        $freeze=Rebuild $id 4 $rate 'Hold'
        $baseline[$id] | Select-Object -ExcludeProperty Rows -Property * | Format-List
        $main | Select-Object -ExcludeProperty Rows -Property * | Format-List
        $first=$main.Rows[0]
        $sixth=$main.Rows[5]
        $ninth=$main.Rows[8]
        $tenth=$main.Rows[9]
        '{0} Diagnostics | P1 debt change {1:F4} | P6 operating margin {2:P4} | P10 growth {3:P4} | P1-to-P10 incremental operating margin {4:P4} | P10 incremental operating margin {5:P4} | P11 reinvestment share {6:P4}' -f
            $id,$first.DebtChange,$sixth.Margin,$tenth.Growth,(($tenth.EBIT-$first.EBIT)/($tenth.Revenue-$first.Revenue)),
            (($tenth.EBIT-$ninth.EBIT)/($tenth.Revenue-$ninth.Revenue)),($main.Inv11/$main.NOPAT11)
        $baseRows=$baseline[$id].Rows
        foreach($row in $main.Rows){
            $before=$baseRows[$row.Period-1]
            '{0}|{1}|{2:F2}|{3:F2}|{4:F2}|{5:F2}|{6:F2}|{7:F2}|{8:F2}|{9:F2}|{10:F2}|{11:P2}' -f
                $id,$row.Period,$before.Owner,$row.Owner,$row.Revenue,$row.EBIT,$row.Earnings,
                $row.Capital,$row.Debt,$row.Eq,$row.NetInvestment,$row.Margin
        }
    }
    '{0} Sens {1:F8} {2:F8} {3:F8} {4:F8}' -f $id,$down.Price,$up.Price,$none.Price,$freeze.Price
}

