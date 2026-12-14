param([switch]$WriteSchedules, [ValidateSet('Initial','Final')][string]$Set = 'Final')
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# All monetary amounts USD billions unless labeled. Dates are valuation anniversaries.
$valuationDate = [datetime]'2026-12-11'
$treasury = [decimal]0.0493
$erp = [decimal]0.0462
$r = $treasury + $erp
$g = [decimal]0.0325
$shares = [decimal]0.912225454
$actualAssets = [decimal]58.271
$actualLiabilities = [decimal]48.193
$actualCash = [decimal]5.829
$retainedCash = [decimal]4.500
$fundStakes = [decimal]0.384
$knownBuybacks = [decimal]0.100
$bookParentDebt = [decimal]2.172
$parentDebtFace = [decimal]2.200
$initialMinority = [decimal]0.077
$openingPlatform = [decimal]395.9
$valuationPlatform = [decimal]362.9
$openingRevenue = [decimal]5.082
$actualBrokerAssets = [decimal]47.097
$actualBrokerFunding = [decimal]43.076
$actualCardAssets = [decimal]1.510
$actualCardFunding = [decimal]1.327
$actualFixed = [decimal]0.933
$actualMatches = [decimal]0.804
$q4FloatBridge = [decimal]0.000 # later known gross flow largely offset and cash reconciliations unavailable
$openingExcess = $actualCash - $retainedCash + $fundStakes
$openingCapital = $actualAssets - $actualLiabilities + $bookParentDebt - $openingExcess
$excess = $openingExcess - $knownBuybacks
$L = $bookParentDebt / $openingCapital

# Scenario anchor arrays. Order is annualized calendar FY27, P2, P3, P5, P8, P10.
# Equity volume is USD trillion. Crypto volume is USD billion. Contracts are billions.
# Customer figures are millions. Platform balances are period-end and card balances average.
$cases = @(
    @{ ID='O1'; Name='Broad Platform'; P=[decimal]0.40; A=[decimal[]](438,370,535,835,1375,1600); O=[decimal[]](3.55,2.65,3.50,4.55,5.04,5.2); E=[decimal[]](4.4,3.3,4.3,6.8,9.2,10.4); C=[decimal[]](245,119,262,530,770,900); V=[decimal[]](83,58,115,214,395,465); U=[decimal[]](31,31.1,34,41,48,53); G=[decimal[]](6.1,6,7.2,10.2,14.5,17.2); B=[decimal[]](2.7,2.7,3.7,7,12.6,16); Adv=[decimal[]](3.3,3.1,5.7,13,32,47); OldCap=11; OldEnd=19; Edge=[decimal]0.08 },
    @{ ID='O2'; Name='Trading Destination'; P=[decimal]0.20; A=[decimal[]](425,347,425,560,684,750); O=[decimal[]](3.50,2.58,3.08,3.34,3.36,3.4); E=[decimal[]](4.3,3.22,3.85,5.4,6.6,7.3); C=[decimal[]](241,117,245,490,650,740); V=[decimal[]](82,57,103,185,317,372); U=[decimal[]](30.8,30.7,32,35,39,41); G=[decimal[]](6,5.85,6.45,7.6,9.2,10.3); B=[decimal[]](2.65,2.55,3.25,5.1,7.9,9.2); Adv=[decimal[]](3.2,3,4.1,6.7,10,12); OldCap=8; OldEnd=11.5; Edge=[decimal]0.15 },
    @{ ID='O3'; Name='Wealth Migration'; P=[decimal]0.20; A=[decimal[]](435,364,508,775,1235,1450); O=[decimal[]](3.53,2.63,3.38,4.47,4.85,5.0); E=[decimal[]](4.4,3.3,4.2,6.5,8.7,9.8); C=[decimal[]](244,119,246,500,700,830); V=[decimal[]](80,36,27,34,44,50); U=[decimal[]](30.9,30.8,33,39,46,51); G=[decimal[]](6.1,5.95,7,9.9,13.7,16); B=[decimal[]](2.65,2.65,3.55,6.9,11.8,15.2); Adv=[decimal[]](3.3,3.05,5.4,12,28,41); OldCap=9; OldEnd=15; Edge=[decimal]0.10 },
    @{ ID='O4'; Name='Secondary Brokerage'; P=[decimal]0.14; A=[decimal[]](421,338,400,490,558,600); O=[decimal[]](3.48,2.59,2.78,2.85,2.9,2.9); E=[decimal[]](4.22,3.16,3.6,4.9,5.85,6.45); C=[decimal[]](238,115,228,420,570,650); V=[decimal[]](80,35,24,26,33,38); U=[decimal[]](30.7,30.5,31.1,33,35,36.6); G=[decimal[]](5.95,5.72,5.9,6.6,7.5,8.2); B=[decimal[]](2.65,2.5,2.9,4.15,6.1,7.0); Adv=[decimal[]](3.15,2.85,3.4,4.4,5.6,6.4); OldCap=6.5; OldEnd=8.5; Edge=[decimal]0.17 },
    @{ ID='O5'; Name='Routing Reset'; P=[decimal]0.05; A=[decimal[]](421,333,396,520,665,740); O=[decimal[]](3.47,2.55,2.63,2.76,2.8,2.8); E=[decimal[]](4.2,3.12,3.4,4.55,5.2,5.7); C=[decimal[]](237,114,218,382,545,620); V=[decimal[]](81,53,65,91,126,148); U=[decimal[]](30.7,30.1,30.4,32,35,37.0); G=[decimal[]](5.95,5.65,6,7.1,8.65,9.45); B=[decimal[]](2.65,2.48,2.91,4.1,6.75,8.0); Adv=[decimal[]](3.15,2.8,3.6,5.8,8.65,11); OldCap=6; OldEnd=8; Edge=[decimal]0.20 }
)

# Q4 build uses October and November reported, December judgment in final month of each array.
$q4Options = [decimal]0.2886 + [decimal]0.2712 + [decimal]0.2800
$q4Equity = [decimal]0.325 + [decimal]0.348 + [decimal]0.320
$q4Crypto = [decimal]17.0 + [decimal]14.9 + [decimal]14.0
$q4Events = [decimal]5.9 + [decimal]6.5 + [decimal]6.0
$q4OtherTrading = [decimal]0.057
$q4Gold = [decimal]0.070
$q4AdviceAdmin = [decimal]0.093
$q4NetInterestBeforeParent = [decimal]0.405
$q4AdjustedExpense = [decimal]0.800
$q4BrokerageExpense = [decimal]0.071
$q4TechExpense = [decimal]0.239
$q4ServiceExpense = [decimal]0.087
$q4MarketingExpense = [decimal]0.112
$q4GeneralExpense = [decimal]0.165
$q4Sbc = [decimal]0.099
$q4Provision = [decimal]0.068
$q4Da = [decimal]0.027
$q4Capex = [decimal]0.023
$recentQ4Anchor = [decimal]365

$baseline = @{
    Wallet=[decimal]1; Spreads=[decimal]1; Securities=[decimal]1; Events=[decimal]1; Fixed=[decimal]1
    Crypto=[decimal]1; CreditLoss=[decimal]1; Capital=[decimal]1; Capex=[decimal]1
    Tax=[decimal]0.245; Growth=$g; Excess=$excess; FeeGrowth=[decimal]0.011
    Refinance=[decimal]0.056; Match=[decimal]1; OtherInv=[decimal]1
}
# Evaluation endpoints are bounded by operating evidence, indexed to the initial paths.
$ranges = @(
    @{ Key='Wallet'; Low=[decimal]0.76; High=[decimal]1.23 },
    @{ Key='Spreads'; Low=[decimal]0.81; High=[decimal]1.16 },
    @{ Key='Securities'; Low=[decimal]0.75; High=[decimal]1.16 },
    @{ Key='Events'; Low=[decimal]0.67; High=[decimal]1.25 },
    @{ Key='Fixed'; Low=[decimal]0.91; High=[decimal]1.20 },
    @{ Key='Crypto'; Low=[decimal]0.69; High=[decimal]1.33 },
    @{ Key='CreditLoss'; Low=[decimal]0.67; High=[decimal]1.28 },
    @{ Key='Capital'; Low=[decimal]0.76; High=[decimal]1.27 },
    @{ Key='Capex'; Low=[decimal]0.82; High=[decimal]1.32 },
    @{ Key='Tax'; Low=[decimal]0.22; High=[decimal]0.28 },
    @{ Key='Growth'; Low=[decimal]0.022; High=[decimal]0.040 },
    @{ Key='Excess'; Low=[decimal]0.384; High=[decimal]2.113 },
    @{ Key='FeeGrowth'; Low=[decimal]0.005; High=[decimal]0.018 },
    @{ Key='Refinance'; Low=[decimal]0.051; High=[decimal]0.070 },
    @{ Key='Match'; Low=[decimal]0.75; High=[decimal]1.40 },
    @{ Key='OtherInv'; Low=[decimal]0.40; High=[decimal]2.50 }
)
# Final updates, documented after evidence review.
if ($Set -eq 'Final') { $baseline.Events = [decimal]0.94 }

function Get-Weight([int]$year) {
    return [decimal]([Math]::Min(8, [Math]::Max(0, $year - 1))) / 8
}

function Get-Anchor([decimal[]]$values, [int]$year) {
    $years = @(1,2,3,5,8,10)
    for ($i = 1; $i -lt $years.Count; $i++) {
        if ($year -le $years[$i]) {
            [decimal]$fraction = [decimal]($year - $years[$i - 1]) / ($years[$i] - $years[$i - 1])
            return $values[$i - 1] + ($values[$i] - $values[$i - 1]) * $fraction
        }
    }
    throw 'Year outside scenario anchors'
}

function Get-PvFactor([decimal]$rate, [int]$n) {
    [decimal]$factor = 1
    for ($i=0; $i -lt $n; $i++) { $factor /= (1 + $rate) }
    return $factor
}

if ((Get-PvFactor ([decimal]0.25) 2) -ne [decimal]0.64) { throw 'Known present value calculation failed' }
if (($q4BrokerageExpense + $q4TechExpense + $q4ServiceExpense + $q4MarketingExpense + $q4GeneralExpense + $q4Sbc + $q4Da) -ne $q4AdjustedExpense) { throw 'Q4 guidance bridge failed' }

function Get-StreamInputs([hashtable]$case, [hashtable]$p, [int]$year) {
    $weight = Get-Weight $year
    $wallet = 1 + ($p.Wallet - 1) * $weight
    $yearAssets = (Get-Anchor $case.A $year) * $wallet
    $currOpt = Get-Anchor $case.O $year
    $currEquity = Get-Anchor $case.E $year
    $currCrypto = Get-Anchor $case.C $year
    $currEvents = Get-Anchor $case.V $year
    if ($year -eq 10) {
        # Smooth final-year growth once the product rollout has matured.
        $growthStep = 1 + $g + $p.FeeGrowth
        $currOpt = (Get-Anchor $case.O 9) * $growthStep
        $currEquity = (Get-Anchor $case.E 9) * $growthStep
        $currCrypto = (Get-Anchor $case.C 9) * $growthStep
        $currEvents = (Get-Anchor $case.V 9) * $growthStep
        $yearAssets = (Get-Anchor $case.A 9) * $growthStep * $wallet
    }
    [decimal]$optionRate = [decimal]0.420 - [decimal]0.044 * $weight
    [decimal]$equityRate = [decimal]0.124 - [decimal]0.018 * $weight
    if ($case.ID -eq 'O5' -and $year -ge 2) {
        $optionRate = [decimal]0.19 + [decimal]0.048 * $weight
        $equityRate = [decimal]0.046 + [decimal]0.020 * $weight
    }
    $securitiesScale = 1 + ($p.Securities - 1) * $weight
    $cryptoScale = 1 + ($p.Crypto - 1) * $weight
    $spreadScale = 1 + ($p.Spreads - 1) * $weight
    $eventScale = 1 + ($p.Events - 1) * $weight
    [decimal]$steadyCard = Get-Anchor $case.B $year
    [decimal]$members = (Get-Anchor $case.G $year) * (1 + ($wallet - 1) * [decimal]0.60)
    [decimal]$adv = (Get-Anchor $case.Adv $year) * $wallet
    [decimal]$customers = (Get-Anchor $case.U $year) * (1 + ($wallet - 1) * [decimal]0.30)
    if ($year -eq 10) {
        $steadyCard = (Get-Anchor $case.B 9) * $growthStep
        $members = (Get-Anchor $case.G 9) * $growthStep * (1 + ($wallet - 1) * [decimal]0.60)
        $adv = (Get-Anchor $case.Adv 9) * $growthStep * $wallet
        $customers = (Get-Anchor $case.U 9) * $growthStep * (1 + ($wallet - 1) * [decimal]0.30)
    }
    return @{
        Assets=$yearAssets; Opt=$currOpt; EquityVol=$currEquity; CryptoVol=$currCrypto; EventsVol=$currEvents
        Customers=$customers; Members=$members; Adv=$adv; Card=$steadyCard
        OptionsRevenue=$currOpt * $optionRate * $securitiesScale
        EquityRevenue=$currEquity * $equityRate * $securitiesScale
        CryptoRevenue=$currCrypto * ([decimal]0.00225 - [decimal]0.00060 * $weight) * $cryptoScale
        EventRevenue=$currEvents * ([decimal]0.00880 - [decimal]0.00135 * $weight) * $eventScale
        TransactionOther=$customers * [decimal]0.0071
        Gold=$members * ([decimal]0.053 - [decimal]0.002 * $weight)
        AdviceAdmin=$adv * [decimal]0.00195 + $customers * [decimal]0.0067 + [decimal]0.083 * (1 - $weight)
        Spread=$spreadScale
    }
}

function Get-Balance([decimal]$platform, [decimal]$card, [decimal]$revenue, [decimal]$capitalScale,
                     [decimal]$matchesRatio, [decimal]$fixed, [bool]$stress) {
    $platformScale = $platform / $openingPlatform
    [decimal]$cash = [decimal]1.05 + [decimal]3.45 * $platformScale * $capitalScale
    [decimal]$brokerAssets = $actualBrokerAssets * $platformScale
    [decimal]$brokerNet = $actualBrokerAssets - $actualBrokerFunding
    $brokerNet *= $platformScale * $capitalScale
    [decimal]$cardAssets = [decimal]0.815 * $card
    [decimal]$cardFunding = [decimal]0.86 * $cardAssets
    if ($stress) {
        $cash += [decimal]0.25
        $brokerNet *= [decimal]1.17
        $cardFunding = [decimal]0.74 * $cardAssets
    }
    return @{
        Cash=$cash; GrossBroker=$brokerAssets; BrokerFunding=$brokerAssets-$brokerNet
        GrossCard=$cardAssets; CardFunding=$cardFunding
        Matches=$revenue*$matchesRatio
        OtherAssets=[decimal]1.714 * $revenue / $openingRevenue
        OtherLiabilities=[decimal]1.618 * $revenue / $openingRevenue
        Fixed=$fixed
    }
}

function Get-Capital([hashtable]$b) {
    return $b.Cash + $b.GrossBroker + $b.GrossCard + $b.Matches + $b.OtherAssets + $b.Fixed - $b.BrokerFunding - $b.CardFunding - $b.OtherLiabilities
}

$openBalance = @{
    Cash=$retainedCash; GrossBroker=$actualBrokerAssets; BrokerFunding=$actualBrokerFunding
    GrossCard=$actualCardAssets; CardFunding=$actualCardFunding; Matches=$actualMatches
    Fixed=$actualFixed
    OtherAssets=$actualAssets - $openingExcess - $retainedCash - $actualBrokerAssets - $actualCardAssets - $actualMatches - $actualFixed
    OtherLiabilities=$actualLiabilities - $bookParentDebt - $actualBrokerFunding - $actualCardFunding
}
if ((Get-Capital $openBalance) -ne $openingCapital) { throw 'Filed balance sheet bridge does not balance' }

$q4 = @{
    OptionsRevenue=$q4Options*[decimal]0.429; EquityRevenue=$q4Equity*[decimal]0.121
    CryptoRevenue=$q4Crypto*[decimal]0.00235; EventRevenue=$q4Events*[decimal]0.0095
    TransactionOther=$q4OtherTrading; Gold=$q4Gold; AdviceAdmin=$q4AdviceAdmin
    Nii=$q4NetInterestBeforeParent; Brokerage=$q4BrokerageExpense; Tech=$q4TechExpense; Service=$q4ServiceExpense
    Market=$q4MarketingExpense; General=$q4GeneralExpense; Sbc=$q4Sbc; Provision=$q4Provision; Da=$q4Da; Capex=$q4Capex
}
$q4.Revenue = $q4.OptionsRevenue + $q4.EquityRevenue + $q4.CryptoRevenue + $q4.EventRevenue + $q4.TransactionOther + $q4.Gold + $q4.AdviceAdmin + $q4.Nii
# Approximate as-of-date residual capital, retaining transferred client assets against linked balances.
# Pre-valuation operations remain in opening equity rather than in P1 cash flow.
$asOfBalance = $openBalance.Clone()
$asOfBalance.GrossBroker += $q4FloatBridge
$asOfBalance.BrokerFunding += $q4FloatBridge

function Get-CaseValue([hashtable]$case, [hashtable]$p, [decimal]$rate, [bool]$newDebt, [bool]$holdRatios) {
    $schedule = New-Object 'System.Collections.Generic.List[object]'
    [decimal]$debt = $parentDebtFace
    $b = $asOfBalance.Clone()
    [decimal]$platform = $recentQ4Anchor
    [decimal]$pv = 0
    [decimal]$previousRevenue = $openingRevenue
    [decimal]$taxCredits = [decimal]0.090
    [decimal]$bookEx = $p.Excess
    [decimal]$minority = $initialMinority
    $preFade = @{}
    for ($y=1; $y -le 10; $y++) {
        $x = Get-StreamInputs $case $p $y
        $w = Get-Weight $y
        [decimal]$averageAssets = ($platform + $x.Assets) / 2
        [decimal]$marginLoan = $averageAssets * ([decimal]0.056 + [decimal]0.002 * $w)
        [decimal]$deposit = $averageAssets * [decimal]0.037
        [decimal]$sweep = $averageAssets * [decimal]0.080
        [decimal]$lend = $averageAssets * ([decimal]0.00010 + [decimal]0.00005 * $w)
        [decimal]$marginRate = [decimal]0.046 - [decimal]0.005 * $w
        [decimal]$depositRate = [decimal]0.020 - [decimal]0.003 * $w
        [decimal]$sweepRate = [decimal]0.0061 - [decimal]0.0010 * $w
        [decimal]$cardRate = [decimal]0.108 - [decimal]0.021 * $w
        [decimal]$cardLossRate = [decimal]0.111 - [decimal]0.024 * $w
        if ($y -eq 2) {
            $marginRate -= [decimal]0.003
            $depositRate -= [decimal]0.004
            $sweepRate -= [decimal]0.001
            $lend = -[decimal]0.015
            $cardLossRate += [decimal]0.043
        }
        [decimal]$cashInterest = ([decimal]1.05 + [decimal]3.45 * ($averageAssets/$openingPlatform)) * ([decimal]0.040 - [decimal]0.011 * $w)
        $x.Nii = ($marginLoan*$marginRate + $deposit*$depositRate + $sweep*$sweepRate + $lend + $x.Card*$cardRate + $cashInterest) * $x.Spread
        $x.Revenue = $x.OptionsRevenue + $x.EquityRevenue + $x.CryptoRevenue + $x.EventRevenue + $x.TransactionOther + $x.Gold + $x.AdviceAdmin + $x.Nii
        [decimal]$revenue = $x.Revenue
        [decimal]$scale = [decimal]1 + [decimal]0.38 * ($x.Customers / 31 - 1) + [decimal]0.53 * ($revenue / 6 - 1)
        [decimal]$scopeCost = 1 + $case.Edge * $w
        [decimal]$costScale = (1 + ($p.Fixed - 1) * $w) * $scopeCost
        $x.Brokerage = [decimal]0.046 + [decimal]0.022*$x.Opt + [decimal]0.021*$x.EquityVol + [decimal]0.00018*$x.CryptoVol + [decimal]0.00047*$x.EventsVol
        $x.Tech = ([decimal]0.690*$scale + [decimal]0.025*$revenue) * $costScale
        $x.Service = ([decimal]0.130*$scale + [decimal]0.0044*$x.Customers + [decimal]0.020*$x.Card) * $costScale
        $x.Market = ([decimal]0.220*$scale + [decimal]0.030*$revenue) * $costScale
        $x.General = ([decimal]0.500*$scale + [decimal]0.015*$revenue) * $costScale
        $x.Sbc = ([decimal]0.330*$scale + [decimal]0.008*$revenue) * $costScale
        $x.Provision = $x.Card * $cardLossRate * $p.CreditLoss + [decimal]0.000085 * $averageAssets
        $x.Da = ([decimal]0.0184 - [decimal]0.0020*$w) * $revenue
        $x.Capex = ([decimal]0.0155 + [decimal]0.0020*$w) * $revenue * $p.Capex
        if ($y -eq 1) {
            # Actual calendar days: 20 after December 11 in 2026 and 345 in 2027.
            [decimal]$partQ4 = [decimal]20/92
            [decimal]$part2027 = [decimal]345/365
            foreach ($name in $q4.Keys) { $x[$name] = $x[$name]*$part2027 + $q4[$name]*$partQ4 }
            $revenue = $x.Revenue
        }
        [decimal]$other = ([decimal]0.012 * [Math]::Max([decimal]0, $revenue-$previousRevenue) + [decimal]0.003*$revenue) * $p.OtherInv
        [decimal]$capitalScale = 1 + ($p.Capital - 1) * $w
        [decimal]$matchesRatio = [decimal]0.133 - [decimal]0.058 * $w
        if ($case.ID -eq 'O2' -or $case.ID -eq 'O4' -or $case.ID -eq 'O5') { $matchesRatio -= [decimal]0.015*$w }
        $matchesRatio *= 1 + ($p.Match-1)*$w
        $nextBalance = Get-Balance $x.Assets $x.Card $revenue $capitalScale $matchesRatio ($b.Fixed + $x.Capex - $x.Da + $other) ($y -eq 2)

        [decimal]$opex = $x.Brokerage + $x.Tech + $x.Service + $x.Market + $x.General + $x.Sbc + $x.Provision + $x.Da
        [decimal]$margin = 1 - $opex / $revenue
        if ($y -eq 8) {
            $preFade = @{ Margin=$margin; Capex=$x.Capex/$revenue; Da=$x.Da/$revenue; Working=((Get-Capital $nextBalance)-$nextBalance.Fixed)/$revenue }
        }
        if ($holdRatios -and $y -gt 8) {
            $margin = $preFade.Margin
            $x.Capex = $preFade.Capex * $revenue
            $x.Da = $preFade.Da * $revenue
            $nextBalance.Fixed = $b.Fixed + $x.Capex - $x.Da + $other
            $baseWork = (Get-Capital $nextBalance) - $nextBalance.Fixed
            $nextBalance.OtherAssets += $preFade.Working*$revenue - $baseWork
        }
        [decimal]$capital = Get-Capital $nextBalance
        [decimal]$working = $capital - $nextBalance.Fixed - ((Get-Capital $b) - $b.Fixed)
        [decimal]$netInvestment = $x.Capex - $x.Da + $working + $other
        [decimal]$netBorrowing = 0
        if ($newDebt) { $netBorrowing = $L * $netInvestment }
        [decimal]$refiCoupon = $p.Refinance
        [decimal]$originalCost = 0
        if ($y -ge 4) { $originalCost = $refiCoupon }
        if ($y -eq 3) {
            $refinancedDays = ($valuationDate.AddYears(3) - [datetime]'2029-10-01').Days
            $originalCost = [decimal]$refinancedDays/365*$refiCoupon
        }
        [decimal]$interest = $parentDebtFace*$originalCost + [Math]::Max([decimal]0, $debt-$parentDebtFace)*$refiCoupon
        if ($y -ge 4) { $interest = $debt*$refiCoupon }
        [decimal]$op = $revenue*$margin
        [decimal]$pbt = $op - $interest
        [decimal]$normalTax = [Math]::Max([decimal]0, $pbt * $p.Tax)
        [decimal]$useTaxCredits = 0
        if ($y -le 3) {
            $useTaxCredits = [Math]::Min($taxCredits, [Math]::Min($normalTax, [decimal]0.030))
            $taxCredits -= $useTaxCredits
        }
        [decimal]$tax = $normalTax - $useTaxCredits
        [decimal]$nciEarnings = [decimal]0.0045 * [Math]::Max([decimal]0, $pbt - $tax) + [decimal]0.010* $x.EventRevenue
        [decimal]$ni = $pbt - $tax - $nciEarnings
        [decimal]$fcfe = $ni - $netInvestment + $netBorrowing
        [decimal]$opLiab = $nextBalance.BrokerFunding + $nextBalance.CardFunding + $nextBalance.OtherLiabilities
        [decimal]$endingDebt = $debt + $netBorrowing
        [decimal]$endingReserve = 0
        if ($y -le 2) { $endingReserve = [Math]::Max([decimal]0, $parentDebtFace - $endingDebt) }
        [decimal]$reportedDebt = $endingDebt + $endingReserve
        [decimal]$totalAssets = $nextBalance.Cash + $nextBalance.GrossBroker + $nextBalance.GrossCard + $nextBalance.Matches + $nextBalance.OtherAssets + $nextBalance.Fixed + $bookEx + $endingReserve
        [decimal]$openingEquity = (Get-Capital $b) + $bookEx - $debt - $minority
        [decimal]$endingEquity = $openingEquity + $ni - $fcfe
        $row = [pscustomobject]@{
            ID=$case.ID; P=$y; End=$valuationDate.AddYears($y).ToString('yyyy-MM-dd')
            Revenue=$revenue; Options=$x.OptionsRevenue; Equities=$x.EquityRevenue; Crypto=$x.CryptoRevenue; Events=$x.EventRevenue
            OtherTrade=$x.TransactionOther; NII=$x.Nii; Gold=$x.Gold; AdviceAdmin=$x.AdviceAdmin
            Brokerage=$x.Brokerage; Tech=$x.Tech; Service=$x.Service; Marketing=$x.Market; General=$x.General; SBC=$x.Sbc; CreditLoss=$x.Provision
            OpIncome=$op; OpMargin=$margin; ParentInterest=$interest; Tax=$tax; NCI=$nciEarnings; CommonNI=$ni
            DA=$x.Da; Capex=$x.Capex; WCInvestment=$working; OtherInvestment=$other; NetInvestment=$netInvestment; Borrow=$netBorrowing
            OwnerCF=$fcfe; PV=$fcfe*(Get-PvFactor $rate $y); Platform=$x.Assets; Customers=$x.Customers; OptionsContracts=$x.Opt; EventContracts=$x.EventsVol
            OpCash=$nextBalance.Cash; BrokerageAssets=$nextBalance.GrossBroker; CardAssets=$nextBalance.GrossCard; DeferredMatches=$nextBalance.Matches
            OtherAssets=$nextBalance.OtherAssets; FixedAssets=$nextBalance.Fixed; Excess=$bookEx; DebtRepaymentReserve=$endingReserve; TotalAssets=$totalAssets
            BrokerFunding=$nextBalance.BrokerFunding; CardFunding=$nextBalance.CardFunding; OtherOpLiab=$nextBalance.OtherLiabilities
            OpLiab=$opLiab; Debt=$reportedDebt; CommonBookEquity=$endingEquity; MinorityBook=$minority; Capital=$capital
            Growth=$revenue/$previousRevenue-1
        }
        if ([Math]::Abs($totalAssets - $opLiab - $reportedDebt - $endingEquity - $minority) -gt [decimal]0.00000001) { throw "Balance sheet mismatch $($case.ID) year $y" }
        if ([Math]::Abs($netInvestment - ($capital - (Get-Capital $b))) -gt [decimal]0.00000001) { throw "Investment bridge mismatch $($case.ID) year $y" }
        $schedule.Add($row)
        $pv += $row.PV
        $previousRevenue = $revenue
        $platform = $x.Assets
        $debt = $endingDebt
        $b = $nextBalance
    }
    $last = $schedule[9]
    [decimal]$tRev = $last.Revenue * (1 + $p.Growth)
    [decimal]$tEbit = $tRev * $last.OpMargin
    [decimal]$tNopat = $tEbit * (1 - $p.Tax)
    [decimal]$tInterest = $debt * $p.Refinance
    [decimal]$tPbt = $tEbit - $tInterest
    [decimal]$tNci = $last.NCI * (1 + $p.Growth)
    [decimal]$tNi = $tPbt * (1 - $p.Tax) - $tNci
    [decimal]$returnOnCapital = $rate
    [decimal]$tInv = $p.Growth / $returnOnCapital * $tNopat
    [decimal]$tBorrow = 0
    if ($newDebt) { $tBorrow = $L*$tInv }
    [decimal]$tCf = $tNi - $tInv + $tBorrow
    [decimal]$terminal = $tCf / ($rate - $p.Growth)
    [decimal]$pvTerminal = $terminal*(Get-PvFactor $rate 10)
    [decimal]$equity = $pv+$pvTerminal+$p.Excess
    return [pscustomobject]@{
        ID=$case.ID; Name=$case.Name; P=$case.P; Rows=$schedule
        P5=$schedule[4].Revenue; P10=$last.Revenue; LastGrowth=$last.Growth; LastMargin=$last.OpMargin; R=$returnOnCapital
        TerminalNOPAT=$tNopat; TerminalRevenue=$tRev; TerminalNI=$tNi; TerminalInvestment=$tInv; TerminalBorrow=$tBorrow; TerminalCF=$tCf
        TerminalValue=$terminal; PVExplicit=$pv; PVTerminal=$pvTerminal; Unfloored=$equity/$shares
        PerShare=[Math]::Max([decimal]0,$equity/$shares)
    }
}

# Firm-level failure path. Losses and sale value are severity judgments conditional on failure.
$defaultWaterfall = [ordered]@{
    CommonBook=[decimal]10.001; CustodyClearingAndCloseout=-[decimal]3.75; CreditAndStockLoanHaircuts=-[decimal]2.75
    SoftwareGoodwillAndTaxAssets=-[decimal]1.16; WindDownAndClaims=-[decimal]3.35; PlatformSale=[decimal]0.45
}
[decimal]$defaultUnfloored = 0
foreach ($value in $defaultWaterfall.Values) { $defaultUnfloored += $value }
$defaultValue = [Math]::Max([decimal]0,$defaultUnfloored)/$shares

function Get-Weighted([hashtable]$p) {
    [decimal]$weighted = [decimal]0.01 * $defaultValue
    foreach ($case in $cases) { $value = Get-CaseValue $case $p $r $true $false; $weighted += $case.P*$value.PerShare }
    return $weighted
}

$summary = foreach ($case in $cases) {
    $value = Get-CaseValue $case $baseline $r $true $false
    if ($WriteSchedules) {
        $value.Rows | Export-Csv -Path (Join-Path $PSScriptRoot ("02-model-" + $case.ID + "-schedule.csv")) -NoTypeInformation
    }
    $low = Get-CaseValue $case $baseline ($r-[decimal]0.01) $true $false
    $high = Get-CaseValue $case $baseline ($r+[decimal]0.01) $true $false
    $noDebt = Get-CaseValue $case $baseline $r $false $false
    $pre = Get-CaseValue $case $baseline $r $true $true
    [pscustomobject]@{
        ID=$case.ID; P=$case.P; P5=$value.P5; P10=$value.P10; Growth10=$value.LastGrowth; Margin10=$value.LastMargin
        P5Gap=$value.P5/[decimal]$case.OldCap-1; P10Gap=$value.P10/[decimal]$case.OldEnd-1
        PVExplicit=$value.PVExplicit; TV=$value.TerminalValue; PVTerminal=$value.PVTerminal; TRev=$value.TerminalRevenue; TNOPAT=$value.TerminalNOPAT; TNI=$value.TerminalNI; TInv=$value.TerminalInvestment; TBorrow=$value.TerminalBorrow; TCF=$value.TerminalCF
        Unfloored=$value.Unfloored; PerShare=$value.PerShare; Minus100bp=$low.PerShare; Plus100bp=$high.PerShare; NoNewDebt=$noDebt.PerShare; PreFade=$pre.PerShare
    }
}

$screen = foreach ($range in $ranges) {
    $low = $baseline.Clone()
    $high = $baseline.Clone()
    $low[$range.Key] = $range.Low
    $high[$range.Key] = $range.High
    $lowValue = Get-Weighted $low
    $highValue = Get-Weighted $high
    [pscustomobject]@{
        Assumption=$range.Key; Base=$baseline[$range.Key]; Low=$range.Low; High=$range.High
        WeightedLow=$lowValue; WeightedHigh=$highValue; Span=[Math]::Abs($highValue-$lowValue)
    }
}

if ($WriteSchedules) {
    $summary | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot ('02-model-summary-' + $Set + '.csv'))
    $screen | Sort-Object Span -Descending | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot ('02-model-screen-' + $Set + '.csv'))
}
[decimal]$prob = [decimal]0.01
[decimal]$weighted = [decimal]0.01 * $defaultValue
foreach ($row in $summary) { $weighted += $row.P*$row.PerShare; $prob += $row.P }
if ($prob -ne 1) { throw 'Outcome probability sum not one' }
[pscustomobject]@{ Set=$Set; Rate=$r; Growth=$g; L=$L; Shares=$shares; Excess=$baseline.Excess; OpeningCapital=$openingCapital; Q4Revenue=$q4.Revenue; Q4GAAPOperatingExpenses=$q4AdjustedExpense+$q4Provision; GuidanceComparableFY26=[decimal]1.912+$q4AdjustedExpense; Weighted=$weighted; DefaultUnflooredPerShare=$defaultUnfloored/$shares; DefaultFloored=$defaultValue } | Format-List
$summary | Select-Object ID,
    @{ Name='P5'; Expression={ '{0:F2}' -f $_.P5 } },
    @{ Name='P10'; Expression={ '{0:F2}' -f $_.P10 } },
    @{ Name='P10 growth'; Expression={ '{0:P1}' -f $_.Growth10 } },
    @{ Name='P10 margin'; Expression={ '{0:P1}' -f $_.Margin10 } },
    @{ Name='Per share'; Expression={ '{0:F2}' -f $_.PerShare } },
    @{ Name='Minus 100bp'; Expression={ '{0:F2}' -f $_.Minus100bp } },
    @{ Name='Plus 100bp'; Expression={ '{0:F2}' -f $_.Plus100bp } },
    @{ Name='No new debt'; Expression={ '{0:F2}' -f $_.NoNewDebt } },
    @{ Name='Pre-fade'; Expression={ '{0:F2}' -f $_.PreFade } } | Format-Table -AutoSize
$screen | Sort-Object Span -Descending | Select-Object Assumption,Base,Low,High,
    @{ Name='Weighted low'; Expression={ '{0:F2}' -f $_.WeightedLow } },
    @{ Name='Weighted high'; Expression={ '{0:F2}' -f $_.WeightedHigh } },
    @{ Name='Span'; Expression={ '{0:F2}' -f $_.Span } } | Format-Table -AutoSize
