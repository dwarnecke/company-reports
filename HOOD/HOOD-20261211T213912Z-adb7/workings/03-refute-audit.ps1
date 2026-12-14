param([switch]$Save)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Independent reconstruction. Only reported inputs and stated model drivers are used in valuation.
# Prior schedule and summary files are first opened after the reconstruction for comparison.
$asOf = [datetime]'2026-12-11'
$refinanceDate = [datetime]'2029-10-01'
$r = [decimal]0.0493 + [decimal]0.0462
$g = [decimal]0.0325
$face = [decimal]2.200
$coupon = [decimal]0.056
$taxRate = [decimal]0.245
$minority = [decimal]0.077
$cashCompany = [decimal]5.829
$cashRequired = [decimal]4.500
$cashRunoff = [decimal]0.100
$marketableFundStakes = [decimal]0.361 + [decimal]0.023
$exAtQuarter = $cashCompany-$cashRequired+$marketableFundStakes
$excess = $exAtQuarter-$cashRunoff
$assetsFiled = [decimal]58.271
$liabilitiesFiled = [decimal]48.193
$debtFiled = [decimal]2.172
$initialCapital = $assetsFiled-$liabilitiesFiled+$debtFiled-$exAtQuarter
$leverage = $debtFiled/$initialCapital
$shares = [decimal]0.912225454
$sourceShares = ([decimal]793425151+[decimal]107066126)/1000000000+[decimal]0.013-[decimal]0.100/79
$ttm = [decimal]4.473 + [decimal]3.799 - [decimal]3.190
$ttmOperating = $ttm-([decimal]2.379+[decimal]2.129-[decimal]1.746)
$ttmCommon = [decimal]1.883+[decimal]1.379-[decimal]1.278
$tpaSept = [decimal]395.9
$janPlatform = [decimal]365

# Gross brokerage assets exclude the funded card receivable; fractional securities are matched.
$brokersGross = [decimal]13.443+[decimal]0.537+([decimal]23.598-[decimal]1.510)+[decimal]4.781+[decimal]1.125+[decimal]5.123
$brokersFunding = [decimal]18.473+[decimal]19.480+[decimal]5.123
$cardsGross = [decimal]1.510
$cardsFunding = [decimal]0.839+[decimal]0.488
$longAssets = [decimal]0.187+[decimal]0.515+[decimal]0.231
$matchesInitial = [decimal]0.226+[decimal]0.578
$operatingMiscInitial = $assetsFiled-$exAtQuarter-$cashRequired-$brokersGross-$cardsGross-$longAssets-$matchesInitial-($liabilitiesFiled-$debtFiled-$brokersFunding-$cardsFunding)
$openingWorking = $cashRequired+$brokersGross-$brokersFunding+$cardsGross-$cardsFunding+$matchesInitial+$operatingMiscInitial

# Anchor columns P1, P2, P3, P5, P8, P10. Platform and card in USD bn; equity in USD tn.
$paths = [ordered]@{
    O1 = @{
        Name='Broad Platform'; Probability=[decimal]0.40; Scope=[decimal]0.08; Goal5=11; Goal10=19
        Asset=[decimal[]](438,370,535,835,1375,1600); Option=[decimal[]](3.55,2.65,3.50,4.55,5.04,5.2)
        Stock=[decimal[]](4.4,3.3,4.3,6.8,9.2,10.4); Crypto=[decimal[]](245,119,262,530,770,900)
        Event=[decimal[]](83,58,115,214,395,465); Customer=[decimal[]](31,31.1,34,41,48,53)
        Gold=[decimal[]](6.1,6,7.2,10.2,14.5,17.2); Card=[decimal[]](2.7,2.7,3.7,7,12.6,16); Advice=[decimal[]](3.3,3.1,5.7,13,32,47)
    }
    O2 = @{
        Name='Trading Destination'; Probability=[decimal]0.20; Scope=[decimal]0.15; Goal5=8; Goal10=11.5
        Asset=[decimal[]](425,347,425,560,684,750); Option=[decimal[]](3.50,2.58,3.08,3.34,3.36,3.4)
        Stock=[decimal[]](4.3,3.22,3.85,5.4,6.6,7.3); Crypto=[decimal[]](241,117,245,490,650,740)
        Event=[decimal[]](82,57,103,185,317,372); Customer=[decimal[]](30.8,30.7,32,35,39,41)
        Gold=[decimal[]](6,5.85,6.45,7.6,9.2,10.3); Card=[decimal[]](2.65,2.55,3.25,5.1,7.9,9.2); Advice=[decimal[]](3.2,3,4.1,6.7,10,12)
    }
    O3 = @{
        Name='Wealth Migration'; Probability=[decimal]0.20; Scope=[decimal]0.10; Goal5=9; Goal10=15
        Asset=[decimal[]](435,364,508,775,1235,1450); Option=[decimal[]](3.53,2.63,3.38,4.47,4.85,5.0)
        Stock=[decimal[]](4.4,3.3,4.2,6.5,8.7,9.8); Crypto=[decimal[]](244,119,246,500,700,830)
        Event=[decimal[]](80,36,27,34,44,50); Customer=[decimal[]](30.9,30.8,33,39,46,51)
        Gold=[decimal[]](6.1,5.95,7,9.9,13.7,16); Card=[decimal[]](2.65,2.65,3.55,6.9,11.8,15.2); Advice=[decimal[]](3.3,3.05,5.4,12,28,41)
    }
    O4 = @{
        Name='Secondary Brokerage'; Probability=[decimal]0.14; Scope=[decimal]0.17; Goal5=6.5; Goal10=8.5
        Asset=[decimal[]](421,338,400,490,558,600); Option=[decimal[]](3.48,2.59,2.78,2.85,2.9,2.9)
        Stock=[decimal[]](4.22,3.16,3.6,4.9,5.85,6.45); Crypto=[decimal[]](238,115,228,420,570,650)
        Event=[decimal[]](80,35,24,26,33,38); Customer=[decimal[]](30.7,30.5,31.1,33,35,36.6)
        Gold=[decimal[]](5.95,5.72,5.9,6.6,7.5,8.2); Card=[decimal[]](2.65,2.5,2.9,4.15,6.1,7.0); Advice=[decimal[]](3.15,2.85,3.4,4.4,5.6,6.4)
    }
    O5 = @{
        Name='Routing Reset'; Probability=[decimal]0.05; Scope=[decimal]0.20; Goal5=6; Goal10=8
        Asset=[decimal[]](421,333,396,520,665,740); Option=[decimal[]](3.47,2.55,2.63,2.76,2.8,2.8)
        Stock=[decimal[]](4.2,3.12,3.4,4.55,5.2,5.7); Crypto=[decimal[]](237,114,218,382,545,620)
        Event=[decimal[]](81,53,65,91,126,148); Customer=[decimal[]](30.7,30.1,30.4,32,35,37.0)
        Gold=[decimal[]](5.95,5.65,6,7.1,8.65,9.45); Card=[decimal[]](2.65,2.48,2.91,4.1,6.75,8.0); Advice=[decimal[]](3.15,2.8,3.6,5.8,8.65,11)
    }
}

$q4Option = ([decimal]0.2886+[decimal]0.2712+[decimal]0.2800)*[decimal]0.429
$q4Stock = ([decimal]0.325+[decimal]0.348+[decimal]0.320)*[decimal]0.121
$q4StockRevision = ([decimal]0.3255-[decimal]0.325)*[decimal]0.121
$q4Digital = ([decimal]17.0+[decimal]14.9+[decimal]14.0)*[decimal]0.00235
$q4Event = ([decimal]5.9+[decimal]6.5+[decimal]6.0)*[decimal]0.0095
$q4Run = $q4Option+$q4Stock+$q4Digital+$q4Event+[decimal]0.057+[decimal]0.070+[decimal]0.093+[decimal]0.405
$q4OpCost = [decimal]0.071+[decimal]0.239+[decimal]0.087+[decimal]0.112+[decimal]0.165+[decimal]0.099+[decimal]0.068+[decimal]0.027
$fy26GuideMeasure = [decimal]1.912+$q4OpCost-[decimal]0.068
$stump = [decimal]20/92
$cy27 = [decimal]345/365

function Compound([decimal]$v, [int]$periods) {
    [decimal]$result = 1
    for ($i=0; $i -lt $periods; $i++) { $result *= $v }
    return $result
}
function Check([decimal]$actual,[decimal]$expected,[string]$label) {
    if ([Math]::Abs($actual-$expected) -gt [decimal]0.00000001) { throw "$label $actual versus $expected" }
}
Check (100/(Compound ([decimal]1.25) 2)) 64 'Known discount test'
Check ($openingWorking+$longAssets) $initialCapital 'Opening balance capital'
Check ($ttmOperating) ([decimal]2.320) 'Filed trailing operating profit'
Check ($ttmCommon) ([decimal]1.984) 'Filed trailing common income'

function Anchor([decimal[]]$series, [int]$period) {
    switch ($period) {
        1 { return $series[0] }
        2 { return $series[1] }
        3 { return $series[2] }
        4 { return ($series[2]+$series[3])/2 }
        5 { return $series[3] }
        6 { return $series[3]+($series[4]-$series[3])/3 }
        7 { return $series[3]+2*($series[4]-$series[3])/3 }
        8 { return $series[4] }
        9 { return ($series[4]+$series[5])/2 }
        10 { return (($series[4]+$series[5])/2)*(1+$g+[decimal]0.011) }
        default { throw 'Unsupported forecast period' }
    }
}

# Stage 0 reconstructs model policy. Stage 1 aligns interest with actual modeled cash.
# Stage 2 also applies the available note repayment reserve to the at-maturity refinance.
function DiscountPath([string]$id,[int]$stage,[decimal]$discount,[bool]$borrow,[bool]$hold,[decimal]$capitalFactor=1) {
    $case = $paths[$id]
    $rows = New-Object 'System.Collections.Generic.List[object]'
    [decimal]$lastRevenue = $ttm
    [decimal]$lastAssets = $janPlatform
    [decimal]$lastWorking = $openingWorking
    [decimal]$capitalAssets = $longAssets
    [decimal]$workingCash = $cashRequired
    [decimal]$netFinancing = $face
    [decimal]$equity = $initialCapital+$excess-$face-$minority
    $freeze = @{}
    for ($n=1; $n -le 10; $n++) {
        [decimal]$mature = [decimal]([Math]::Min(8,$n-1))/8
        $d = @{}
        foreach ($field in 'Asset','Option','Stock','Crypto','Event','Customer','Gold','Card','Advice') {
            $d[$field]=Anchor $case[$field] $n
        }
        [decimal]$avgAssets = ($lastAssets+$d.Asset)/2
        [decimal]$capitalMultiplier = 1+($capitalFactor-1)*$mature
        [decimal]$targetCash = [decimal]1.05+[decimal]3.45*$d.Asset/$tpaSept*$capitalMultiplier
        [decimal]$feeOptions = [decimal]0.420-[decimal]0.044*$mature
        [decimal]$feeStock = [decimal]0.124-[decimal]0.018*$mature
        if ($id -eq 'O5' -and $n -gt 1) {
            $feeOptions = [decimal]0.19+[decimal]0.048*$mature
            $feeStock = [decimal]0.046+[decimal]0.020*$mature
        }
        $revOption = $d.Option*$feeOptions
        $revEquity = $d.Stock*$feeStock
        $revCrypto = $d.Crypto*([decimal]0.00225-[decimal]0.00060*$mature)
        $revEvent = $d.Event*([decimal]0.00880-[decimal]0.00135*$mature)*(1-[decimal]0.06*$mature)
        $revOther = [decimal]0.0138*$d.Customer + $d.Gold*([decimal]0.053-[decimal]0.002*$mature)+[decimal]0.00195*$d.Advice+[decimal]0.083*(1-$mature)
        [decimal]$marginRate = [decimal]0.046-[decimal]0.005*$mature
        [decimal]$depositRate = [decimal]0.020-[decimal]0.003*$mature
        [decimal]$sweepRate = [decimal]0.0061-[decimal]0.0010*$mature
        [decimal]$stockLoan = $avgAssets*([decimal]0.00010+[decimal]0.00005*$mature)
        [decimal]$creditLossRate = [decimal]0.111-[decimal]0.024*$mature
        [decimal]$cardFundingPct = [decimal]0.86
        [decimal]$brokerMultiplier = 1
        if ($n -eq 2) {
            $targetCash += [decimal]0.25
            $marginRate -= [decimal]0.003
            $depositRate -= [decimal]0.004
            $sweepRate -= [decimal]0.001
            $stockLoan = -[decimal]0.015
            $creditLossRate += [decimal]0.043
            $cardFundingPct = [decimal]0.74
            $brokerMultiplier = [decimal]1.17
        }
        [decimal]$avgRequiredCash = [decimal]1.05+[decimal]3.45*$avgAssets/$tpaSept
        if ($stage -ge 1) { $avgRequiredCash = ($workingCash+$targetCash)/2 }
        [decimal]$interestCash = $avgRequiredCash*([decimal]0.040-[decimal]0.011*$mature)
        [decimal]$revInterest = $avgAssets*(([decimal]0.056+[decimal]0.002*$mature)*$marginRate+[decimal]0.037*$depositRate+[decimal]0.080*$sweepRate)+$stockLoan+$d.Card*([decimal]0.108-[decimal]0.021*$mature)+$interestCash
        [decimal]$sales = $revOption+$revEquity+$revCrypto+$revEvent+$revOther+$revInterest
        [decimal]$activityScale = 1+[decimal]0.38*($d.Customer/31-1)+[decimal]0.53*($sales/6-1)
        [decimal]$complexity = 1+$case.Scope*$mature
        $brokerExpense = [decimal]0.046+[decimal]0.022*$d.Option+[decimal]0.021*$d.Stock+[decimal]0.00018*$d.Crypto+[decimal]0.00047*$d.Event
        $tech = ([decimal]0.690*$activityScale+[decimal]0.025*$sales)*$complexity
        $service = ([decimal]0.130*$activityScale+[decimal]0.0044*$d.Customer+[decimal]0.020*$d.Card)*$complexity
        $marketing = ([decimal]0.220*$activityScale+[decimal]0.030*$sales)*$complexity
        $general = ([decimal]0.500*$activityScale+[decimal]0.015*$sales)*$complexity
        $compensation = ([decimal]0.330*$activityScale+[decimal]0.008*$sales)*$complexity
        $credit = $d.Card*$creditLossRate+[decimal]0.000085*$avgAssets
        $depreciation = ([decimal]0.0184-[decimal]0.0020*$mature)*$sales
        $capitalPurchases = ([decimal]0.0155+[decimal]0.0020*$mature)*$sales
        $expenses = $brokerExpense+$tech+$service+$marketing+$general+$compensation+$credit+$depreciation
        if ($n -eq 1) {
            [decimal]$octoberStockRevision = 0
            if ($stage -ge 3) { $octoberStockRevision = $q4StockRevision }
            $sales = $cy27*$sales+$stump*($q4Run+$octoberStockRevision)
            $expenses = $cy27*$expenses+$stump*$q4OpCost
            $depreciation = $cy27*$depreciation+$stump*[decimal]0.027
            $capitalPurchases = $cy27*$capitalPurchases+$stump*[decimal]0.023
            $compensation = $cy27*$compensation+$stump*[decimal]0.099
            $revOption = $cy27*$revOption+$stump*$q4Option
            $revEquity = $cy27*$revEquity+$stump*($q4Stock+$octoberStockRevision)
            $revCrypto = $cy27*$revCrypto+$stump*$q4Digital
            $revEvent = $cy27*$revEvent+$stump*$q4Event
            $revInterest = $cy27*$revInterest+$stump*[decimal]0.405
            $revOther = $cy27*$revOther+$stump*([decimal]0.057+[decimal]0.070+[decimal]0.093)
        }
        Check ($revOption+$revEquity+$revCrypto+$revEvent+$revOther+$revInterest) $sales "Stream totals $id/$n"
        [decimal]$deferredMatch = ([decimal]0.133-[decimal]0.058*$mature)*$sales
        if ($id -in 'O2','O4','O5') { $deferredMatch -= [decimal]0.015*$mature*$sales }
        [decimal]$grossBroker = $brokersGross*$d.Asset/$tpaSept
        [decimal]$netBroker = ($brokersGross-$brokersFunding)*$d.Asset/$tpaSept*$capitalMultiplier*$brokerMultiplier
        [decimal]$grossCard = [decimal]0.815*$d.Card
        [decimal]$netCard = (1-$cardFundingPct)*$grossCard
        [decimal]$otherAssets = [decimal]1.714*$sales/$ttm
        [decimal]$otherLiabs = [decimal]1.618*$sales/$ttm
        [decimal]$working = $targetCash+$netBroker+$netCard+$deferredMatch+$otherAssets-$otherLiabs
        [decimal]$margin = ($sales-$expenses)/$sales
        if ($n -eq 8) {
            $freeze = @{ Margin=$margin; Working=$working/$sales; Dep=$depreciation/$sales; Capex=$capitalPurchases/$sales }
        }
        if ($hold -and $n -gt 8) {
            $margin = $freeze.Margin
            $capitalPurchases = $sales*$freeze.Capex
            $depreciation = $sales*$freeze.Dep
            $otherAssets += $sales*$freeze.Working-$working
            $working = $sales*$freeze.Working
        }
        [decimal]$otherInvest = [decimal]0.003*$sales+[decimal]0.012*[Math]::Max([decimal]0,$sales-$lastRevenue)
        [decimal]$deltaWorking = $working-$lastWorking
        [decimal]$investment = $deltaWorking+$capitalPurchases-$depreciation+$otherInvest
        [decimal]$changeFinancing = 0
        if ($borrow) { $changeFinancing = $leverage*$investment }
        [decimal]$financeCharge = [Math]::Max([decimal]0,$netFinancing-$face)*$coupon
        if ($n -eq 3) {
            $length = ($asOf.AddYears(3)-$refinanceDate).Days
            [decimal]$refiBase = $face
            if ($stage -ge 2) { $refiBase = [Math]::Min($face,$netFinancing) }
            $financeCharge += $refiBase*$coupon*$length/365
        }
        if ($n -ge 4) { $financeCharge = $netFinancing*$coupon }
        [decimal]$operatingProfit = $sales*$margin
        [decimal]$beforeTax = $operatingProfit-$financeCharge
        [decimal]$tax = [Math]::Max([decimal]0,$beforeTax*$taxRate)
        if ($n -le 3) { $tax -= [Math]::Min([decimal]0.030,$tax) }
        [decimal]$nciIncome = [decimal]0.0045*[Math]::Max([decimal]0,$beforeTax-$tax)+[decimal]0.010*$revEvent
        [decimal]$common = $beforeTax-$tax-$nciIncome
        [decimal]$cashOwner = $common+$depreciation-$capitalPurchases-$deltaWorking-$otherInvest+$changeFinancing
        $capitalAssets += $capitalPurchases+$otherInvest-$depreciation
        $netFinancing += $changeFinancing
        $equity += $common-$cashOwner
        [decimal]$debtEscrow = 0
        if ($n -le 2) { $debtEscrow = [Math]::Max([decimal]0,$face-$netFinancing) }
        [decimal]$grossFinancing = $netFinancing+$debtEscrow
        [decimal]$totalAssets = $targetCash+$grossBroker+$grossCard+$deferredMatch+$otherAssets+$capitalAssets+$excess+$debtEscrow
        [decimal]$operatingLiabs = $grossBroker-$netBroker+$grossCard-$netCard+$otherLiabs
        Check $totalAssets ($operatingLiabs+$grossFinancing+$equity+$minority) "Balance sheet $id/$n"
        Check $cashOwner ($common-$investment+$changeFinancing) "Distributable cash $id/$n"
        $rows.Add([pscustomobject]@{
            ID=$id; P=$n; Date=$asOf.AddYears($n).ToString('yyyy-MM-dd'); Revenue=$sales
            Securities=$revOption+$revEquity; Crypto=$revCrypto; Events=$revEvent; NII=$revInterest; Other=$revOther
            OpIncome=$operatingProfit; Margin=$margin; Tax=$tax; CommonNI=$common; NCIIncome=$nciIncome; SBC=$compensation
            Interest=$financeCharge; OperatingCash=$targetCash; CashInterest=$interestCash
            DA=$depreciation; Capex=$capitalPurchases; WC=$deltaWorking; OtherInvestment=$otherInvest; NetBorrowing=$changeFinancing
            OwnerCash=$cashOwner; PV=$cashOwner/(Compound (1+$discount) $n)
            Assets=$totalAssets; OperatingLiabilities=$operatingLiabs; Debt=$grossFinancing; Equity=$equity
        })
        $lastRevenue=$sales
        $lastAssets=$d.Asset
        $lastWorking=$working
        $workingCash=$targetCash
    }
    $last=$rows[9]
    [decimal]$terminalOperating = $last.OpIncome*(1+$g)
    [decimal]$nopat = $terminalOperating*(1-$taxRate)
    [decimal]$terminalNI = $nopat-$netFinancing*$coupon*(1-$taxRate)-$last.NCIIncome*(1+$g)
    [decimal]$terminalInvestment = $nopat*$g/$discount
    [decimal]$terminalDebt = 0
    if ($borrow) { $terminalDebt=$leverage*$terminalInvestment }
    [decimal]$terminalOwner=$terminalNI-$terminalInvestment+$terminalDebt
    [decimal]$terminalValue = $terminalOwner/($discount-$g)
    [decimal]$ePV=0
    foreach ($row in $rows) { $ePV+=$row.PV }
    [decimal]$value=($ePV+$terminalValue/(Compound (1+$discount) 10)+$excess)/$shares
    return @{
        Rows=$rows; Value=[Math]::Max([decimal]0,$value); Raw=$value; ExplicitPV=$ePV
        TermNOPAT=$nopat; TermInvestment=$terminalInvestment; TermNI=$terminalNI; TermBorrow=$terminalDebt; TermOwner=$terminalOwner; TV=$terminalValue
    }
}

[decimal]$defaultRaw=([decimal]10.001-[decimal]3.75-[decimal]2.75-[decimal]1.16-[decimal]3.35+[decimal]0.45)/$shares
$all = @(foreach ($id in $paths.Keys) {
    $initial = DiscountPath $id 0 $r $true $false
    $first = DiscountPath $id 1 $r $true $false
    $second = DiscountPath $id 2 $r $true $false
    $final = DiscountPath $id 3 $r $true $false
    $minus = DiscountPath $id 3 ($r-[decimal]0.01) $true $false
    $plus = DiscountPath $id 3 ($r+[decimal]0.01) $true $false
    $none = DiscountPath $id 3 $r $false $false
    $pre = DiscountPath $id 3 $r $true $true
    $p = $paths[$id]
    if ([Math]::Abs($final.Rows[4].Revenue/[decimal]$p.Goal5-1) -gt [decimal]0.25) { throw "P5 size breaks in $id" }
    if ([Math]::Abs($final.Rows[9].Revenue/[decimal]$p.Goal10-1) -gt [decimal]0.25) { throw "P10 size breaks in $id" }
    if ($Save) { $final.Rows | Export-Csv -Path (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv") -NoTypeInformation }
    [pscustomobject]@{
        ID=$id; Name=$p.Name; Probability=$p.Probability; Initial=$initial.Value; AfterCash=$first.Value
        AfterRefinance=$second.Value; Final=$final.Value
        Minus100bp=$minus.Value; Plus100bp=$plus.Value; NoBorrow=$none.Value; PreFade=$pre.Value
        InitialP1=$initial.Rows[0].Revenue; P1Rev=$final.Rows[0].Revenue; P1NI=$final.Rows[0].CommonNI
        P2Rev=$final.Rows[1].Revenue; P2NI=$final.Rows[1].CommonNI; P5=$final.Rows[4].Revenue; P10=$final.Rows[9].Revenue
        TV=$final.TV; TNOPAT=$final.TermNOPAT; TInv=$final.TermInvestment; FinalExplicitPV=$final.ExplicitPV
        WorkingsInitialTV=$initial.TV; WorkingsInitialPV=$initial.ExplicitPV
        WorkingsInitialPreFade=(DiscountPath $id 0 $r $true $true).Value
    }
})
$all += [pscustomobject]@{ ID='O6'; Name='Capital Failure'; Probability=[decimal]0.01; Initial=[decimal]0; AfterCash=[decimal]0; AfterRefinance=[decimal]0; Final=[decimal]0; Minus100bp=[decimal]0; Plus100bp=[decimal]0; NoBorrow=[decimal]0; PreFade=[decimal]0; InitialP1=[decimal]0; P1Rev=[decimal]0; P1NI=[decimal]0; P2Rev=[decimal]0; P2NI=[decimal]0; P5=[decimal]0; P10=[decimal]0; TV=[decimal]0; TNOPAT=[decimal]0; TInv=[decimal]0; FinalExplicitPV=[decimal]0; WorkingsInitialTV=[decimal]0; WorkingsInitialPV=[decimal]0; WorkingsInitialPreFade=[decimal]0 }

# Validation only. Existing outputs have no role in the forecast or DCF.
$prior = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-summary-Final.csv')
foreach ($row in $prior) {
    $recomputed = $all | Where-Object ID -eq $row.ID
    Check $recomputed.Initial ([decimal]$row.PerShare) "Reconstructed base equity $($row.ID)"
    Check $recomputed.WorkingsInitialTV ([decimal]$row.TV) "Reconstructed terminal value $($row.ID)"
    Check $recomputed.WorkingsInitialPV ([decimal]$row.PVExplicit) "Reconstructed PV years 1 to 10 $($row.ID)"
    Check $recomputed.WorkingsInitialPreFade ([decimal]$row.PreFade) "Reconstructed year-8 freeze $($row.ID)"
}
[decimal]$probSum=0
[decimal]$oldWeighted=0
[decimal]$afterCashWeighted=0
[decimal]$afterRefinanceWeighted=0
[decimal]$afterQ4Weighted=0
[decimal]$finalWeighted=0
[decimal]$printedWeighted=0
[decimal]$revenue1=0
[decimal]$revenue2=0
[decimal]$income1=0
[decimal]$income2=0
foreach ($row in $all) {
    [decimal]$originalProbability = $row.Probability
    $row | Add-Member -NotePropertyName OriginalProbability -NotePropertyValue $originalProbability
    # Keep finer probability steps inside the two uncommon outcomes.
    if ($row.ID -eq 'O4') { $row.Probability = [decimal]0.15 }
    if ($row.ID -eq 'O5') { $row.Probability = [decimal]0.04 }
    $probSum+=$row.Probability
    $oldWeighted+=$originalProbability*$row.Initial
    $afterCashWeighted+=$originalProbability*$row.AfterCash
    $afterRefinanceWeighted+=$originalProbability*$row.AfterRefinance
    $afterQ4Weighted+=$originalProbability*$row.Final
    $finalWeighted+=$row.Probability*$row.Final
    $printedWeighted+=$row.Probability*[decimal]::Round($row.Final,2)
    $revenue1+=$row.Probability*$row.P1Rev
    $revenue2+=$row.Probability*$row.P2Rev
    $income1+=$row.Probability*$row.P1NI
    $income2+=$row.Probability*$row.P2NI
}
Check $probSum 1 'Outcome probability sum'
if ($Save) {
    $all | Export-Csv -Path (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
}
[pscustomobject]@{
    Rate=$r; EquityOutsideOperations=$excess; DebtShare=$leverage; IndependentShares=$sourceShares
    TTMRevenue=$ttm; TTMOperatingProfit=$ttmOperating; TTMCommonNI=$ttmCommon
    Q4Sales=$q4Run+$q4StockRevision; AdjustedExpenseBridge=$fy26GuideMeasure; DefaultUnfloored=$defaultRaw
    OriginalWeighted=$oldWeighted; AfterCashWeighted=$afterCashWeighted; AfterRefinanceWeighted=$afterRefinanceWeighted
    AfterQ4Weighted=$afterQ4Weighted; FinalWeighted=$finalWeighted; PrintedWeighted=$printedWeighted
    P1WeightedRevenue=$revenue1; P1WeightedNetIncome=$income1; P1WeightedEps=$income1/$shares
    P2WeightedRevenue=$revenue2; P2WeightedNetIncome=$income2; P2WeightedEps=$income2/$shares
} | Format-List
$all | Select-Object ID,Probability,@{N='Initial';E={'{0:F4}' -f $_.Initial}},@{N='AfterCash';E={'{0:F4}' -f $_.AfterCash}},@{N='Final';E={'{0:F4}' -f $_.Final}},@{N='DownRate';E={'{0:F2}' -f $_.Minus100bp}},@{N='UpRate';E={'{0:F2}' -f $_.Plus100bp}},@{N='NoBorrow';E={'{0:F2}' -f $_.NoBorrow}},@{N='PreFade';E={'{0:F2}' -f $_.PreFade}} | Format-Table -AutoSize
